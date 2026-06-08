<?php
require_once "token_middleware_check.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// Récupération des données envoyées par Flutter
$token     = $_POST['token'] ?? null;
$id_course = $_POST['id_course'] ?? null;

// Vérification des champs obligatoires
if (!$token || !$id_course) {
    echo json_encode([
        "success" => false, 
        "message" => "Token ou ID de la formation manquant."
    ]);
    exit;
}

try {
    // Requête simplifiée : on pioche directement dans la table Section
    // Les colonnes correspondent exactement à ce qu'attend Flutter
    $sql = "
        SELECT 
            title, 
            content, 
            name_Type 
        FROM Section
        WHERE id_Course = :id_course
        ORDER BY idSection ASC
    ";
    
    $stmt = $conn->prepare($sql);
    
    $stmt->execute([
        ':id_course' => (int)$id_course
    ]);
    
    $sections = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        "success" => true,
        "sections" => $sections
    ]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false, 
        "message" => "Erreur lors de la récupération des sections : " . $e->getMessage()
    ]);
}
?>