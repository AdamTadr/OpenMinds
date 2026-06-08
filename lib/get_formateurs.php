<?php
require_once "token_middleware_check.php";

// Vérification de la session utilisateur
if (!$currentUser) {
    http_response_code(403); // Optionnel : ajout d'un code HTTP approprié
    echo json_encode(["success" => false, "message" => "Accès refusé."]);
    exit;
}

try {
    // Préparation et exécution de la requête
    $stmt = $conn->prepare("
        SELECT u.id, u.name, u.firstname, u.city, u.id_Group, u.picturePath
        FROM User_ u
        JOIN UserRole r ON u.id_Role = r.id
        WHERE r.name = 'Formateur'
    ");
    $stmt->execute();
    $formateurs = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Correction de la syntaxe de l'array ici
    echo json_encode([
        "success" => true,
        "formateurs" => $formateurs
    ]);

} catch (PDOException $e) {
    // Il est préférable de loguer l'erreur réelle en développement
    // error_log($e->getMessage()); 
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Erreur serveur."]);
}