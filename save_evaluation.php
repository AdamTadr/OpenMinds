<?php
require_once "token_middleware_check.php";
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "message" => "Méthode non autorisée"]);
    exit;
}

$id_course = $_POST['id_course'] ?? null;
$grade = $_POST['grade'] ?? null;
$outOf = $_POST['outOf'] ?? 10;

if (!$id_course || $grade === null) {
    echo json_encode(["success" => false, "message" => "Données manquantes"]);
    exit;
}

try {
    // On vérifie si une évaluation existe déjà pour éviter les doublons si nécessaire
    // Mais ici on insère simplement
    $stmt = $conn->prepare("INSERT INTO evaluation (id_User, id_Course, grade, outOf) VALUES (:id_user, :id_course, :grade, :outOf)");
    $stmt->execute([
        ':id_user' => $currentUser['id'],
        ':id_course' => $id_course,
        ':grade' => $grade,
        ':outOf' => $outOf
    ]);

    echo json_encode(["success" => true, "message" => "Évaluation enregistrée"]);
} catch (PDOException $e) {
    echo json_encode(["success" => false, "message" => "Erreur DB: " . $e->getMessage()]);
}
?>
