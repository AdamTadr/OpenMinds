<?php
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// On récupère uniquement via POST
$token = $_POST['token'] ?? null;

if ($token) {
    try {
        $query = "SELECT id, name, firstname, email, id_Group FROM User_ WHERE token = :t";
        $stmt = $conn->prepare($query);
        $stmt->execute([':t' => $token]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user) {
            // Token trouvé -> On renvoie true + les données
            echo json_encode([
                "success" => true,
                "user" => [
                    "id" => $user['id'],
                    "nom" => $user['name'],
                    "prenom" => $user['firstname'],
                    "email" => $user['email'],
					"id_group" => $user['id_Group']
                ],
                "token" => $token
            ]);
        } else {
            // Token inexistant
            echo json_encode(["success" => false]);
			die();
        }
    } catch (PDOException $e) {
        echo json_encode(["success" => false]);
		die();
    }
} else {
    echo json_encode(["success" => false]);
}