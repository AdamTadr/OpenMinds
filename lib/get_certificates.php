<?php
// ============================================================
// POST /get_certificates.php
// Body    : token, id (optionnel — défaut = utilisateur connecté)
// Retourne : { success, certificates: [ { id, courseId, name,
//              evaluationDate, grade, outOf, pdfPath, fileType } ] }
// ============================================================
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

require_once "token_middleware_check.php";

$requestedId = isset($_POST['id']) ? (int)$_POST['id'] : (int)$currentUser['id'];

if ((int)$currentUser['id'] !== $requestedId) {
    http_response_code(403);
    echo json_encode(["success" => false, "message" => "Accès interdit."]);
    exit;
}

try {
    $stmt = $conn->prepare("
        SELECT
            tc.id   AS courseId,
            tc.name AS name,
            e.evaluationDate,
            e.grade,
            e.outOf,
            e.isCounted
        FROM Evaluation     e
        JOIN TrainingCourse tc ON tc.id = e.id_Course
        WHERE e.id_User = :userId
        ORDER BY e.evaluationDate DESC
    ");
    $stmt->execute([':userId' => $requestedId]);
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $certificates = array_map(function ($row) {
        return [
            "courseId"       => (int)$row['courseId'],
            "name"           => $row['name'],
            "evaluationDate" => $row['evaluationDate'],
            "grade"          => (float)$row['grade'],
            "outOf"          => (float)$row['outOf'],
            "isCounted"      => (bool)$row['isCounted'],
        ];
    }, $rows);

    echo json_encode([
        "success"      => true,
        "certificates" => $certificates,
    ]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Erreur serveur."]);
}