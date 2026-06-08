<?php
require_once "token_middleware_check.php";
header("Content-Type: application/json");

$userId = $_POST['user_id'] ?? null;
$groupId = $_POST['group_id'] ?? null;

if ($userId && $groupId) {
    try {
        // Met à jour le groupe de l'utilisateur spécifié par son ID
        // J'ai utilisé 'id_group' comme nom de colonne, à adapter selon ton SQL
        $query = "UPDATE User_ SET id_Group = :g WHERE id = :u";
        $stmt = $conn->prepare($query);
        
        $success = $stmt->execute([
            ':g' => (int)$groupId,
            ':u' => (int)$userId
        ]);

        echo json_encode(["success" => $success]);

    } catch (PDOException $e) {
        echo json_encode([
            "success" => false, 
            "message" => "Erreur : " . $e->getMessage()
        ]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Données manquantes"]);
}