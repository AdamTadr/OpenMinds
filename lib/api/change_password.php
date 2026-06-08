<?php
// ============================================================
// POST /change_password.php
// Body    : token, currentPassword, newPassword
// Retourne : { success, message }
// ============================================================
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

require_once "token_middleware_check.php";

$currentPassword = $_POST['currentPassword'] ?? '';
$newPassword     = $_POST['newPassword']     ?? '';

if (empty($currentPassword) || empty($newPassword)) {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "Champs obligatoires manquants."]);
    exit;
}

try {
    // Récupère le hash du mot de passe actuel
    $stmt = $conn->prepare("SELECT passwordHash FROM User_ WHERE id = :id");
    $stmt->execute([':id' => $currentUser['id']]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$user || !password_verify($currentPassword, $user['passwordHash'])) {
        http_response_code(401);
        echo json_encode(["success" => false, "message" => "wrong_password"]);
        exit;
    }

    // Met à jour le hash avec le nouveau mot de passe
    $newHash = password_hash($newPassword, PASSWORD_DEFAULT);
    $stmtUpdate = $conn->prepare("UPDATE User_ SET passwordHash = :hash WHERE id = :id");
    $stmtUpdate->execute([':hash' => $newHash, ':id' => $currentUser['id']]);

    echo json_encode(["success" => true, "message" => "Mot de passe modifié avec succès."]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Erreur serveur."]);
}