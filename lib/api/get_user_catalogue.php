<?php
// On garde le middleware pour la connexion PDO, mais on va utiliser le token manuellement
require_once "token_middleware_check.php"; 

header("Content-Type: application/json");

// Récupération du token envoyé dans le body par Flutter
$token = $_POST['token'] ?? null;

if (!$token) {
    echo json_encode([
        "success" => false, 
        "message" => "Token manquant."
    ]);
    exit;
}

try {
    // Requête modifiée : on lie Session -> SessionRegistrations -> User_
    // et on filtre directement avec le token
    $sql = "
        SELECT 
            S.id, 
            S.beginingDate, 
            S.endDate, 
            S.startTime, 
            S.endTime, 
            S.place, 
            S.isOnline, 
            S.isOpen, 
            S.maxPlaces,
            S.id_Course
        FROM Session S
        JOIN SessionRegistrations SR ON S.id = SR.id_Session
        JOIN User_ U ON SR.id_User = U.id
        WHERE U.token = :token
        ORDER BY S.beginingDate ASC
    ";
    
    $stmt = $conn->prepare($sql);
    
    // On passe directement le token reçu de Flutter
    $stmt->execute([
        ':token' => $token
    ]);

    // Récupération de la liste des sessions
    $sessions = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Envoi de la liste au format JSON pour Flutter
    echo json_encode([
        "success" => true,
        "sessions" => $sessions
    ]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false, 
        "message" => "Erreur lors de la récupération des sessions : " . $e->getMessage()
    ]);
}
?>