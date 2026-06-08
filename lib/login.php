<?php
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$email = $_POST['email'] ?? null;
$password = $_POST['password'] ?? null;

if ($email && $password) {
    try {
        // 1. On récupère l'utilisateur par son email
        $stmt = $conn->prepare("SELECT id, name, firstname, email, passwordHash, id_Group, picturePath FROM User_ WHERE email = ?");
        $stmt->execute([$email]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        // 2. Vérification du mot de passe
        if ($user && password_verify($password, $user['passwordHash'])) {
            
            // 3. Génération d'un NOUVEAU token unique pour cette session
            $rawToken = bin2hex(random_bytes(32));
            $newToken = hash('sha256', $rawToken);

            // 4. Mise à jour du token dans la base de données
            $updateStmt = $conn->prepare("UPDATE User_ SET token = ? WHERE id = ?");
            $updateStmt->execute([$newToken, $user['id']]);

            // 5. Réponse avec le nouveau token
            echo json_encode([
                "success" => true,
                "token" => $newToken, // On renvoie le token pour Flutter
                "user" => [
                    "id" => $user['id'],
                    "nom" => $user['name'],
                    "prenom" => $user['firstname'],
                    "email" => $user['email'],
					"id_group" => $user['id_Group']
                ]
            ]);
        } else {
            echo json_encode(["success" => false, "message" => "Identifiants incorrects."]);
        }
    } catch (PDOException $e) {
        echo json_encode(["success" => false, "message" => "Erreur serveur."]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Champs manquants."]);
}