<?php
require_once "token_middleware_check.php"; // Utilisation du middleware pour l'authentification

header("Content-Type: application/json");

// 1. RÉCUPÉRATION DU FICHIER
if (!isset($_FILES['image'])) {
    echo json_encode(["success" => false, "message" => "Aucun fichier reçu"]);
    exit;
}

$file = $_FILES['image'];
$fileName = $file['name'];
$fileTmp  = $file['tmp_name'];

// Création d'un nom unique
$extension = pathinfo($fileName, PATHINFO_EXTENSION);
$newFileName = "profile_" . $currentUser['id'] . "_" . time() . "." . $extension;
$uploadPath = "uploads/" . $newFileName;

// Vérifier si le dossier uploads existe, sinon le créer
if (!is_dir('uploads')) {
    mkdir('uploads', 0777, true);
}

// 2. TRANSFERT DU FICHIER
if (move_uploaded_file($fileTmp, $uploadPath)) {
    
    try {
        // 3. MISE À JOUR SÉCURISÉE AVEC PDO
        // On utilise $currentUser['id'] récupéré directement depuis le middleware
        $sql = "UPDATE User_ SET picturePath = :path WHERE id = :id";
        $stmt = $conn->prepare($sql);
        
        $stmt->execute([
            ':path' => $uploadPath,
            ':id'   => $currentUser['id']
        ]);

        echo json_encode([
            "success" => true, 
            "message" => "Upload et mise à jour BD réussis",
            "picturePath" => $uploadPath
        ]);

    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(["success" => false, "message" => "Erreur SQL : " . $e->getMessage()]);
    }
} else {
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Échec du déplacement du fichier"]);
}
?>