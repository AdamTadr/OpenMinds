<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// 1. Inclusion du middleware d'authentification
require_once "token_middleware_check.php";

// 2. Vérification de la méthode de requête
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "message" => "Méthode non autorisée. POST requis."]);
    exit();
}

// 3. Récupération des données envoyées par Flutter
$id_course    = isset($_POST['id_course']) ? intval($_POST['id_course']) : null;
$name         = isset($_POST['name']) ? trim($_POST['name']) : null;
$description  = isset($_POST['description']) ? trim($_POST['description']) : null;
$beginingDate = isset($_POST['beginingDate']) ? trim($_POST['beginingDate']) : null;
$endDate      = isset($_POST['endDate']) ? trim($_POST['endDate']) : null;

// 4. Validation des données indispensables
if (empty($id_course) || empty($name) || empty($description) || empty($beginingDate) || empty($endDate)) {
    echo json_encode(["success" => false, "message" => "Données de modification incomplètes."]);
    exit();
}

try {
    // Début d'une transaction pour sécuriser les opérations
    $conn->beginTransaction();

    // 5. Mise à jour de la table 'trainingcourse'
    $queryUpdate = "UPDATE trainingcourse 
                    SET name = :name, 
                        description = :description, 
                        beginingDate = :beginingDate, 
                        endDate = :endDate 
                    WHERE id = :id_course";
                    
    $stmtUpdate = $conn->prepare($queryUpdate);
    $stmtUpdate->execute([
        ':name'         => $name,
        ':description'  => $description,
        ':beginingDate' => $beginingDate,
        ':endDate'      => $endDate,
        ':id_course'    => $id_course
    ]);

    // 6. Nettoyage CHRONOLOGIQUE des anciennes dépendances
    
    // A. Supprimer d'abord les sections du cours (Aucune contrainte bloquante)
    $queryDelSections = "DELETE FROM section WHERE id_Course = :id_course";
    $stmtDelSections = $conn->prepare($queryDelSections);
    $stmtDelSections->execute([':id_course' => $id_course]);

    // B. Supprimer les présences liées aux sessions de ce cours (C'est ce qui bloquait !)
    $queryDelPresence = "DELETE FROM presence WHERE id_Session IN (SELECT id FROM session WHERE id_Course = :id_course)";
    $stmtDelPresence = $conn->prepare($queryDelPresence);
    $stmtDelPresence->execute([':id_course' => $id_course]);

    // C. Supprimer les inscriptions aux sessions de ce cours (Table sessionregistrations)
    $queryDelRegistrations = "DELETE FROM sessionregistrations WHERE id_Session IN (SELECT id FROM session WHERE id_Course = :id_course)";
    $stmtDelRegistrations = $conn->prepare($queryDelRegistrations);
    $stmtDelRegistrations->execute([':id_course' => $id_course]);

    // D. Supprimer les assignations des formateurs (Table isresponsibleof)
    $queryDelAssign = "DELETE FROM isresponsibleof WHERE id_Session IN (SELECT id FROM session WHERE id_Course = :id_course)";
    $stmtDelAssign = $conn->prepare($queryDelAssign);
    $stmtDelAssign->execute([':id_course' => $id_course]);

    // E. Maintenant que TOUTES les tables enfants sont vides, on peut supprimer les sessions safely !
    $queryDelSessions = "DELETE FROM session WHERE id_Course = :id_course";
    $stmtDelSessions = $conn->prepare($queryDelSessions);
    $stmtDelSessions->execute([':id_course' => $id_course]);

    // Validation définitive des changements en base de données
    $conn->commit();

    echo json_encode([
        "success" => true,
        "message" => "Formation mise à jour et dépendances nettoyées avec succès."
    ]);

} catch (PDOException $e) {
    // En cas de problème, on annule tout : aucune ligne n'est supprimée indûment
    if ($conn->inTransaction()) {
        $conn->rollBack();
    }
    echo json_encode(["success" => false, "message" => "Erreur SQL lors de l'update : " . $e->getMessage()]);
}
?>