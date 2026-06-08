<?php
require_once "token_middleware_check.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$token = $_POST['token'] ?? null;

if (!$token) {
    echo json_encode(["success" => false, "message" => "Token manquant."]);
    exit;
}

$stmt = $conn->prepare("SELECT id FROM User_ WHERE token = :t");
$stmt->execute([':t' => $token]);
$currentUser = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$currentUser) {
    echo json_encode(["success" => false, "message" => "Accès refusé."]);
    exit;
}

$id_User    = $_POST['id_User']    ?? null;
$id_Session = $_POST['id_Session'] ?? null;

if (!$id_User || !$id_Session) {
    echo json_encode(["success" => false, "message" => "Champs obligatoires manquants."]);
    exit;
}

try {
    // Vérifie que l'utilisateur est bien Formateur (trigger côté BD aussi, double sécurité)
    $stmt = $conn->prepare("
        SELECT u.id FROM User_ u
        JOIN UserRole r ON u.id_Role = r.id
        WHERE u.id = :uid AND r.name = 'Formateur'
    ");
    $stmt->execute([':uid' => (int)$id_User]);
    if (!$stmt->fetch()) {
        echo json_encode(["success" => false, "message" => "L'utilisateur n'est pas formateur."]);
        exit;
    }

    $stmt = $conn->prepare("
        INSERT IGNORE INTO isResponsibleOf (id_User, id_Session)
        VALUES (:uid, :sid)
    ");
    $stmt->execute([
        ':uid' => (int)$id_User,
        ':sid' => $id_Session,
    ]);

    echo json_encode(["success" => true]);

} catch (PDOException $e) {
    echo json_encode(["success" => false, "message" => "Erreur serveur."]);
}
