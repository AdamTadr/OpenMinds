<?php
require_once "token_middleware_check.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$token = $_POST['token'] ?? null;
if (!$token) {
    echo json_encode(["success" => false, "message" => "Token manquant."]);
    exit;
}

// Récupération des données (modification de id_1 vers id_group)
$name         = $_POST['name']         ?? null;
$description  = $_POST['description']  ?? '';
$beginingDate = $_POST['beginingDate'] ?? null;
$endDate      = $_POST['endDate']      ?? null;
$id_group     = $_POST['id_group']     ?? null; // <--- Changement ici !
$idContent    = $_POST['idContent']    ?? null; // Toujours facultatif

// Vérification SANS l'idContent
if (!$name || !$beginingDate || !$endDate || !$id_group) {
    echo json_encode(["success" => false, "message" => "Champs obligatoires manquants (Nom, Dates ou Groupe)."]);
    exit;
}

try {
    // 1. INSERTION DE LA FORMATION (modification de id_1 vers id_group)
    $stmt = $conn->prepare("
        INSERT INTO TrainingCourse (name, description, beginingDate, endDate, id_group)
        VALUES (:name, :desc, :bdate, :edate, :group)
    ");
    $stmt->execute([
        ':name'  => $name,
        ':desc'  => $description,
        ':bdate' => $beginingDate,
        ':edate' => $endDate,
        ':group' => (int)$id_group,
    ]);

    $newId = $conn->lastInsertId();

    // 2. LIAISON CONDITIONNELLE DE L'IMAGE (Seulement si envoyée)
    if (!empty($idContent)) {
        $checkImg = $conn->prepare("SELECT COUNT(*) FROM TrainingCoursePicture WHERE idContent = :idContent");
        $checkImg->execute([':idContent' => (int)$idContent]);
        
        if ($checkImg->fetchColumn() == 0) {
            $stmtLink = $conn->prepare("
                INSERT INTO TrainingCoursePicture (id_Course, idContent) 
                VALUES (:id_course, :id_content)
            ");
            $stmtLink->execute([
                ':id_course' => (int)$newId,
                ':id_content' => (int)$idContent
            ]);
        }
    }

    echo json_encode(["success" => true, "id" => (int)$newId]);

} catch (PDOException $e) {
    if ($e->getCode() == 23000) {
        echo json_encode(["success" => false, "message" => "Une formation avec ce nom existe déjà."]);
    } else {
        echo json_encode(["success" => false, "message" => "Erreur serveur : " . $e->getMessage()]);
    }
}
?>