<?php
// ============================================================
// POST /update_profile.php
// Header : Authorization: Bearer <token>
// Body   : id, name, firstname, email, tel, city
// Retourne : { success, user: { ... } }
// ============================================================
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// ===== MIDDLEWARE : vérifie le token =====
require_once "token_middleware_check.php";

// Récupération des champs envoyés par Flutter
$requestedId = isset($_POST['id']) ? (int)$_POST['id'] : 0;
$name        = trim($_POST['name']      ?? '');
$firstname   = trim($_POST['firstname'] ?? '');
$email       = trim($_POST['email']     ?? '');
$tel         = trim($_POST['tel']       ?? '');
$city        = trim($_POST['city']      ?? '');

// Validation des champs obligatoires
if ($requestedId <= 0 || empty($name) || empty($firstname) || empty($email) || empty($city)) {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Champs obligatoires manquants."
    ]);
    exit;
}

// Sécurité : un utilisateur ne peut modifier que son propre profil
if ((int)$currentUser['id'] !== $requestedId) {
    http_response_code(403);
    echo json_encode([
        "success" => false,
        "message" => "Accès interdit."
    ]);
    exit;
}

// Validation format email
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "Format d'email invalide."
    ]);
    exit;
}

try {
    // Vérification que l'email n'est pas déjà utilisé par un autre utilisateur
    $stmtCheck = $conn->prepare("
        SELECT id FROM User_
        WHERE email = :email AND id != :id
    ");
    $stmtCheck->execute([':email' => $email, ':id' => $requestedId]);

    if ($stmtCheck->fetch()) {
        http_response_code(409);
        echo json_encode([
            "success" => false,
            "message" => "Cet email est déjà utilisé par un autre compte."
        ]);
        exit;
    }

    // ===== API CALL : UPDATE USER PROFILE =====
    $stmt = $conn->prepare("
        UPDATE User_
        SET name      = :name,
            firstname = :firstname,
            email     = :email,
            tel       = :tel,
            city      = :city
        WHERE id = :id
    ");
    $stmt->execute([
        ':name'      => $name,
        ':firstname' => $firstname,
        ':email'     => $email,
        ':tel'       => $tel,
        ':city'      => $city,
        ':id'        => $requestedId
    ]);

    // Retourne le profil mis à jour
    echo json_encode([
        "success" => true,
        "message" => "Profil mis à jour avec succès.",
        "user" => [
            "id"        => $requestedId,
            "name"      => $name,
            "firstname" => $firstname,
            "email"     => $email,
            "tel"       => $tel,
            "city"      => $city
        ]
    ]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Erreur serveur."
    ]);
}