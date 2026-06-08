<?php
require_once "token_middleware_check.php"; // Fournit $conn
header("Content-Type: application/json");

// 1. RÉCUPÉRATION ET SÉCURISATION DES DONNÉES
$id_Course = $_POST['id_Course'] ?? null;
$contentHash = $_POST['contentHash'] ?? '';

if (!isset($_FILES['image']) || empty($_FILES['image']['tmp_name'])) {
    echo json_encode(["success" => false, "message" => "Aucun fichier reçu."]);
    exit;
}

// Génération d'un nom unique avec le timestamp pour créer un nouveau fichier à chaque fois
$originalName = $_FILES['image']['name'];
$extension = pathinfo($originalName, PATHINFO_EXTENSION);
$pureName = pathinfo($originalName, PATHINFO_FILENAME);

// Exemple de résultat : exercice_1717142400.png
$name = $pureName . "_" . time() . "." . $extension; 
$uploadPath = "uploads/" . $name;

try {
    $conn->beginTransaction();

    // Vérification du dossier uploads
    if (!is_dir('uploads')) {
        mkdir('uploads', 0777, true);
    }

    // Transfert physique du fichier sur le serveur
    if (!move_uploaded_file($_FILES['image']['tmp_name'], $uploadPath)) {
        echo json_encode(["success" => false, "message" => "Échec du déplacement du fichier sur le serveur."]);
        exit;
    }

    // --- ÉTAPE 1 : ENREGISTREMENT DANS LA TABLE PICTURE ---
    // Avec le time(), c'est forcément une nouvelle ligne
    $stmt = $conn->prepare("INSERT INTO Picture (name, ressourceLink, contentHash) VALUES (?, ?, ?)");
    $stmt->execute([$name, $uploadPath, $contentHash]);
    $idContent = $conn->lastInsertId();

    // --- ÉTAPE 2 : LIAISON AVEC LA FORMATION (TrainingCoursePicture) ---
    if ($id_Course && $idContent) {
        // Sécurité pour vérifier si la liaison existe (au cas où, même si le time() rend le tout unique)
        $stmtCheckLink = $conn->prepare("SELECT COUNT(*) FROM TrainingCoursePicture WHERE id_Course = ? AND idContent = ?");
        $stmtCheckLink->execute([$id_Course, $idContent]);

        if ($stmtCheckLink->fetchColumn() == 0) {
            $stmt2 = $conn->prepare("INSERT INTO TrainingCoursePicture (id_Course, idContent) VALUES (?, ?)");
            $stmt2->execute([$id_Course, $idContent]);
        }
    }

    $conn->commit();

    // Réponse de succès standardisée pour Flutter
    echo json_encode([
        "success" => true,
        "message" => "Image de formation enregistrée avec succès.",
        "idContent" => $idContent,
        "picturePath" => $uploadPath
    ]);

} catch (Exception $e) {
    $conn->rollBack();
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Erreur SQL : " . $e->getMessage()]);
}
?>