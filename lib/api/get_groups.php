<?php
require_once "config.php";
header("Content-Type: application/json");

try {
    // Récupère uniquement les groupes avec l'alias label
    $groups = $conn->query("SELECT id, name AS label FROM Group_")->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($groups);

} catch (Exception $e) {
    echo json_encode(["error" => $e->getMessage()]);
}