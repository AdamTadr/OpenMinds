<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");

// 1. Inclusion du middleware (récupère $conn et $currentUser)
require_once "token_middleware_check.php";

// 2. Vérification de la méthode
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "message" => "Méthode non autorisée."]);
    exit();
}

// 3. Récupération de l'ID cours
$id_course = isset($_POST['id_course']) ? intval($_POST['id_course']) : null;

if (empty($id_course)) {
    echo json_encode(["success" => false, "message" => "ID du cours manquant."]);
    exit();
}

try {
    // 4. Vérification en base de données
    // On cherche une ligne existante pour cet utilisateur et ce cours
    $query = "SELECT COUNT(*) FROM evaluation WHERE id_User = :id_user AND id_Course = :id_course";
    $stmt = $conn->prepare($query);
    $stmt->execute([
        ':id_user'   => $currentUser['id'],
        ':id_course' => $id_course
    ]);
    
    $count = $stmt->fetchColumn();

    // 5. Réponse JSON
    // Si count > 0, l'évaluation a déjà été faite
    echo json_encode([
        "success"      => true,
        "already_done" => ($count > 0)
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false, 
        "message" => "Erreur SQL : " . $e->getMessage()
    ]);
}
?>