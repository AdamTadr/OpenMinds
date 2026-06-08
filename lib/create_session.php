<?php
// 1. Inclusion du middleware d'authentification
require_once "token_middleware_check.php";
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$token = $_POST['token'] ?? null;

if (!$token) {
    echo json_encode(["success" => false, "message" => "Token manquant."]);
    exit;
}

$stmt = $conn->prepare("SELECT id FROM User_ WHERE token = :t");
$stmt->execute([':t' => $token]);
$currentUser = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$currentUser) {
    echo json_encode(["success" => false, "message" => "Accès refusé."]);
    exit;
}

// 2. Récupération des données envoyées par Flutter via POST
$id           = $_POST['id']           ?? null;
$beginingDate = $_POST['beginingDate'] ?? null;
$endDate      = $_POST['endDate']      ?? null; // Récupéré ici depuis le $_POST
$startTime    = $_POST['startTime']    ?? '09:00:00';
$endTime      = $_POST['endTime']      ?? '17:00:00';
$place        = $_POST['place']        ?? '';
$isOnline     = $_POST['isOnline']     ?? 0;
$isOpen       = $_POST['isOpen']       ?? 0;
$maxPlaces    = $_POST['maxPlaces']    ?? 20;
$id_Course    = $_POST['id_Course']    ?? null;

// 3. Validation des champs obligatoires
if (!$id || !$beginingDate || !$endDate || !$id_Course) {
    echo json_encode(["success" => false, "message" => "Champs obligatoires manquants."]);
    exit;
}

try {
    // 4. Insertion dans la table Session de la base de données
    // Le paramètre :edate reçoit maintenant de manière dynamique la valeur de $endDate
    $stmt = $conn->prepare("
        INSERT INTO Session (id, beginingDate, endDate, startTime, endTime, place, isOnline, isOpen, maxPlaces, id_Course)
        VALUES (:id, :bdate, :edate, :stime, :etime, :place, :online, :open, :max, :course)
    ");
    
    $stmt->execute([
        ':id'     => $id,
        ':bdate'  => $beginingDate,
        ':edate'  => $endDate, // Inclus correctement dans l'exécution de la requête
        ':stime'  => $startTime,
        ':etime'  => $endTime,
        ':place'  => $place,
        ':online' => (int)$isOnline,
        ':open'   => (int)$isOpen,
        ':max'    => (int)$maxPlaces,
        ':course' => (int)$id_Course,
    ]);

    echo json_encode(["success" => true, "id" => $id]);

} catch (PDOException $e) {
    // Affichage précis du message en cas d'erreur de développement ou de contrainte SQL
    echo json_encode(["success" => false, "message" => "Erreur serveur : " . $e->getMessage()]);
}
?>