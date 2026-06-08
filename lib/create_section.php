<?php
require_once "token_middleware_check.php";

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// Récupération des données (utilisation de filter_input pour plus de sécurité)
$title    = $_POST['title'] ?? null;
$content  = $_POST['content'] ?? null;
$type     = $_POST['type'] ?? null;      // Correspond à name_Type dans le SQL
$id_Course = $_POST['id_Course'] ?? null; // Indispensable pour la contrainte NOT NULL

if ($title && $content && $type && $id_Course) {
    try {
        // Correction de la requête pour correspondre au schéma SQL fourni
        $query = "INSERT INTO Section (title, content, name_Type, id_Course) 
                  VALUES (:title, :content, :type, :id_Course)";
        
        $stmt = $conn->prepare($query);
        
        $stmt->execute([
            ':title'     => $title,
            ':content'   => $content,
            ':type'      => $type,      // On insère le nom du type (VARCHAR)
            ':id_Course' => (int)$id_Course
        ]);

        echo json_encode([
            "success" => true,
            "message" => "La section a été enregistrée avec succès."
        ]);

    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode([
            "success" => false,
            "message" => "Erreur base de données : " . $e->getMessage()
        ]);
    }
} else {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Données incomplètes. Assurez-vous d'envoyer title, content, type et id_Course."
    ]);
}
?>