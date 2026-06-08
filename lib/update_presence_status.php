<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// 1. Inclusion du middleware (vérifie le token et fournit la connexion $conn)
require_once "token_middleware_check.php";

// 2. Vérification de la méthode de requête
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "message" => "Méthode non autorisée. POST requis."]);
    exit();
}

// 3. Récupération des données envoyées par l'application Flutter
$idSession = isset($_POST['id_session']) ? trim($_POST['id_session']) : null;
$idUser    = isset($_POST['id_user'])    ? intval($_POST['id_user'])    : null;
$status    = isset($_POST['status'])     ? trim($_POST['status'])     : null;
$note      = isset($_POST['note'])       ? trim($_POST['note'])       : '';

// 4. Validation des données indispensables
if (empty($idSession) || empty($idUser) || empty($status)) {
    echo json_encode(["success" => false, "message" => "Données de présence incomplètes."]);
    exit();
}

try {
    // 5. Requête SQL d'insertion ou de mise à jour (Upsert)
    // Si le couple (id_User, id_Session) existe déjà en clé primaire / unique, 
    // MySQL basculera automatiquement sur le UPDATE pour mettre à jour le statut et la note.
    $sql = "INSERT INTO presence (id_User, id_Session, status, note) 
            VALUES (:id_user, :id_session, :status, :note)
            ON DUPLICATE KEY UPDATE 
                status = VALUES(status), 
                note = VALUES(note)";
                
    $stmt = $conn->prepare($sql);
    
    $stmt->execute([
        ':id_user'    => $idUser,
        ':id_session' => $idSession,
        ':status'     => $status,
        ':note'       => $note
    ]);

    // 6. Envoi de la réponse de succès attendue par Flutter
    echo json_encode([
        "success" => true,
        "message" => "Statut de présence mis à jour avec succès."
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Erreur SQL lors de la mise à jour de la présence : " . $e->getMessage()
    ]);
}
?>