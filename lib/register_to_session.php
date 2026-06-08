<?php
require_once "token_middleware_check.php"; // Vérifie le token et fournit $conn (PDO) et $currentUser

header("Content-Type: application/json");

// Récupération de l'ID de la session envoyé par Flutter
$id_Session = $_POST['id_Session'] ?? null;

if (!$id_Session) {
    echo json_encode([
        "success" => false, 
        "message" => "Identifiant de session (id_Session) manquant."
    ]);
    exit;
}

try {
    // Requête d'inscription
    // On utilise $currentUser['id'] extrait de manière sécurisée par ton middleware
    $sql = "INSERT INTO SessionRegistrations (id_User, id_Session) VALUES (:id_User, :id_Session)";
    $stmt = $conn->prepare($sql);
    
    $stmt->execute([
        ':id_User'    => $currentUser['id'],
        ':id_Session' => $id_Session // Conservé sous forme de chaîne (VARCHAR(50) dans ton SQL)
    ]);

    // L'insertion déclenche automatiquement tes Triggers MariaDB en tâche de fond !
    echo json_encode([
        "success" => true,
        "message" => "Inscription validée avec succès !"
    ]);

} catch (PDOException $e) {
    // Code d'erreur 23000 = Violation de contrainte (ex: clé primaire dupliquée si déjà inscrit)
    if ($e->getCode() == 23000) {
        echo json_encode([
            "success" => false,
            "message" => "Tu es déjà inscrit à cette session."
        ]);
    } else {
        http_response_code(500);
        echo json_encode([
            "success" => false, 
            "message" => "Erreur SQL : " . $e->getMessage()
        ]);
    }
}
?>