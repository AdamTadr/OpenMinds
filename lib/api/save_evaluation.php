<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

require_once "token_middleware_check.php";

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "message" => "Méthode non autorisée."]);
    exit();
}

$id_course = isset($_POST['id_course']) ? intval($_POST['id_course']) : null;
$grade     = isset($_POST['grade']) ? floatval($_POST['grade']) : null;
$outOf     = isset($_POST['outOf']) ? intval($_POST['outOf']) : null;

if (empty($id_course) || $grade === null || $outOf === null || $outOf == 0) {
    echo json_encode(["success" => false, "message" => "Données incomplètes ou invalides."]);
    exit();
}

// Logique corrigée : >= 70% (0.70) déclenche isCounted à true (1)
$pourcentage = $grade / $outOf;
$isCounted = ($pourcentage >= 0.70) ? 1 : 0;

try {
    $query = "INSERT INTO evaluation (id_User, id_Course, outOf, grade, isCounted, evaluationDate) 
              VALUES (:id_user, :id_course, :outOf, :grade, :isCounted, NOW())";
              
    $stmt = $conn->prepare($query);
    
    $stmt->execute([
        ':id_user'   => $currentUser['id'],
        ':id_course' => $id_course,
        ':outOf'     => $outOf,
        ':grade'     => $grade,
        ':isCounted' => $isCounted
    ]);

    echo json_encode([
        "success" => true, 
        "message" => "Évaluation enregistrée (Note : " . ($pourcentage * 100) . "%, Comptabilisée : " . ($isCounted ? "Oui" : "Non") . ")."
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false, 
        "message" => "Erreur SQL : " . $e->getMessage()
    ]);
}
?>