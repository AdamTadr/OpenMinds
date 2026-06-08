<?php
require_once "config.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$name = $_POST['nom'] ?? null;
$firstname = $_POST['prenom'] ?? null;
$city = $_POST['city'] ?? null;
$email = $_POST['email'] ?? null;
$password = $_POST['password'] ?? null;
$id_role = $_POST['type_id'] ?? null;
$tel = $_POST['tel'] ?? null;

if ($name && $firstname && $city && $email && $password && $id_role) {
    try {
        $passwordHash = password_hash($password, PASSWORD_DEFAULT);
        
        $rawToken = bin2hex(random_bytes(32));
        $finalToken = hash('sha256', $rawToken); 

        $query = "INSERT INTO User_ (name, firstname, email, passwordHash, token, city, tel, id_Role) 
                  VALUES (:n, :f, :e, :p, :t, :c, :tel, :r)";
        
        $stmt = $conn->prepare($query);
        $stmt->execute([
            ':n'   => $name,
            ':f'   => $firstname,
            ':e'   => $email,
            ':p'   => $passwordHash,
            ':t'   => $finalToken, // Le token hashé envoyé en DB
            ':c'   => $city,
            ':tel' => $tel,
            ':r'   => (int)$id_role
        ]);

        $newUserId = $conn->lastInsertId();

        echo json_encode([
            "success" => true,
            "token"   => $finalToken, // Renvoi du token hashé à l'utilisateur
            "user"    => [
                "id" => $newUserId,
                "email" => $email,
                "prenom" => $firstname
            ]
        ]);

    } catch (PDOException $e) {
        // Gestion de l'erreur d'email ou token unique
        if ($e->getCode() == 23000) {
            echo json_encode(["success" => false, "message" => "Email ou Token déjà existant."]);
        } else {
            echo json_encode(["success" => false, "message" => "Erreur : " . $e->getMessage()]);
        }
    }
} else {
    echo json_encode(["success" => false, "message" => "Champs obligatoires manquants."]);
}