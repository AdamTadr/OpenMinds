<?php
require_once "token_middleware_check.php";
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

$all = isset($_POST['all']) ? trim($_POST['all']) : null;

// On récupère l'ID du groupe de l'utilisateur soit depuis le middleware, soit depuis le POST
$postGroupId = $_POST['id_group'] ?? $_POST['id_Group'] ?? null;
$groupId = $currentUser['id_Group'] ?? $postGroupId;

// Sécurité : On bloque immédiatement si aucun groupe n'est trouvé
if (empty($groupId)) {
    echo json_encode(["success" => false, "message" => "ID Groupe introuvable pour cet utilisateur."]);
    exit;
}

try {
    // 1. Structure de base de la requête SQL (Toujours filtrée par le groupe)
    $sql = "
        SELECT
            s.id AS id,
            s.id_Course AS id_Course,
            tc.name AS title,
            s.beginingDate,
            s.endDate,
            s.startTime,
            s.endTime,
            s.place,
            s.isOnline,
            s.maxPlaces,
            (SELECT COUNT(*) FROM SessionRegistrations sr2 WHERE sr2.id_Session = s.id) AS inscrits
        FROM Session s
        JOIN TrainingCourse tc ON tc.id = s.id_Course
    ";

    // 2. Si l'utilisateur n'est PAS admin, on check s'il est affecté à la session
    if ($all !== '1') {
        $sql .= " JOIN isresponsibleof iro ON s.id = iro.id_Session ";
    }

    // 3. Application de la restriction de groupe obligatoire
    $sql .= " WHERE tc.id_group = :id_group";

    // Initialisation des paramètres avec le groupe
    $params = [
        ':id_group' => $groupId
    ];

    // 4. Si non-admin, on applique le filtre sur l'ID de l'utilisateur connecté
    if ($all !== '1') {
        $sql .= " AND iro.id_User = :id_user";
        $params[':id_user'] = $currentUser['id'];
    }

    $sql .= " ORDER BY s.beginingDate ASC";

    $stmt = $conn->prepare($sql);
    $stmt->execute($params);
    $sessions = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode([
        "success"     => true,
        "debug_group" => $groupId,
        "sessions"    => $sessions
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Erreur : " . $e->getMessage()
    ]);
}
?>