<?php
// ============================================================
// POST /get_profile.php
// Body    : id, token
// ============================================================
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// Ce middleware gère la connexion PDO ($conn), valide le token et fournit $currentUser
require_once "token_middleware_check.php";

try {
    $userId = (int)$currentUser['id'];

    $stmt = $conn->prepare("
        SELECT
            u.id, u.name, u.firstname, u.email, u.tel, u.city,
            u.picturePath, u.id_Group, u.id_Role,
            COALESCE(r.name, '') AS roleName,
            (
                SELECT COUNT(*) 
                FROM (
                    SELECT s.id_Course 
                    FROM sessionregistrations sr
                    JOIN session s ON sr.id_Session = s.id
                    JOIN trainingcourse tc ON s.id_Course = tc.id
                    WHERE sr.id_User = :current_user_id1
                    GROUP BY s.id_Course
                ) AS temp_courses
            ) AS followedCoursesCount,
            (
                SELECT COUNT(*)
                FROM evaluation e
                WHERE e.id_User = u.id AND e.isCounted = 1
            ) AS completedTrainingsCount,
            (
                SELECT COUNT(*)
                FROM evaluation e
                WHERE e.id_User = u.id AND e.isCounted = 1
            ) AS certificatesCount,
            COALESCE((
                SELECT ROUND(AVG((e.grade / NULLIF(e.outOf, 0)) * 100))
                FROM evaluation e
                WHERE e.id_User = u.id AND e.outOf > 0
            ), 0) AS averageScore
        FROM user_ u
        LEFT JOIN userrole r ON r.id = u.id_Role
        WHERE u.id = :current_user_id2
    ");
    
    $stmt->execute([
        ':current_user_id1' => $userId,
        ':current_user_id2' => $userId
    ]);
    
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$user) {
        http_response_code(404);
        echo json_encode(["success" => false, "message" => "Utilisateur introuvable."]);
        exit;
    }

    echo json_encode([
        "success" => true,
        "user" => [
            "id"                      => (int)$user['id'],
            "name"                    => $user['name'],
            "firstname"               => $user['firstname'],
            "email"                   => $user['email'],
            "tel"                     => $user['tel']        ?? '',
            "city"                    => $user['city']       ?? '',
            "picturePath"             => $user['picturePath'] ?? null,
            "id_Group"                => $user['id_Group'] !== null ? (int)$user['id_Group'] : null,
            "id_Role"                 => $user['id_Role']  !== null ? (int)$user['id_Role']  : null,
            "roleName"                => $user['roleName'],
            "followedCoursesCount"    => (int)$user['followedCoursesCount'],
            "completedTrainingsCount" => (int)$user['completedTrainingsCount'],
            "certificatesCount"       => (int)$user['certificatesCount'],
            "averageScore"            => (int)$user['averageScore'],
        ]
    ]);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "Erreur serveur."]);
}
?>