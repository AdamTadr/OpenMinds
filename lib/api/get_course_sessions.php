<?php
require_once "token_middleware_check.php"; // Vérifie le token et fournit $conn (PDO)

header("Content-Type: application/json");

// Récupération de l'ID de la formation envoyé par Flutter
$id_Course = $_POST['id_Course'] ?? null;

if (!$id_Course) {
    echo json_encode([
        "success" => false, 
        "message" => "Identifiant de la formation (id_Course) manquant."
    ]);
    exit;
}

try {
    // On sélectionne uniquement les sessions qui appartiennent à cette formation
    $sql = "
        SELECT 
            id, 
            beginingDate, 
            endDate, 
            startTime, 
            endTime, 
            place, 
            isOnline, 
            isOpen, 
            maxPlaces,
            id_Course
        FROM Session
        WHERE id_Course = :id_Course
        ORDER BY beginingDate ASC
    ";
    
    $stmt = $conn->prepare($sql);
    
    // On utilise l'id_Course reçu dans le POST
    $stmt->execute([
        ':id_Course' => (int)$id_Course
    ]);

    // Récupération des sessions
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