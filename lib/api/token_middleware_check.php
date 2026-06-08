<?php
// auth_middleware.php
require_once "config.php";

$token = $_POST['token'] ?? null;
$currentUser = null;

if ($token) {
    $stmt = $conn->prepare("SELECT id, name, firstname FROM User_ WHERE token = :t");
    $stmt->execute([':t' => $token]);
    $currentUser = $stmt->fetch(PDO::FETCH_ASSOC);
}

if (!$currentUser) {
    echo json_encode(["success" => false, "message" => "Acces refuse"]);
    exit; // Arrête le script si le token est mauvais
}
// Si on arrive ici, $currentUser contient l'utilisateur et on continue le script