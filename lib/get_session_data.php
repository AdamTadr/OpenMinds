<?php
require_once "token_middleware_check.php";
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

// Récupération du paramètre envoyé par Flutter
$all = isset($_POST['all']) ? trim($_POST['all']) : null;

try {
    // --- 1. RÉCUPÉRATION DES FORMATIONS ---
    if ($all === '1') {
        // Mode Admin : On récupère toutes les formations existantes
        $stmtFormations = $conn->prepare("
            SELECT
                tc.id AS id,
                tc.name AS title,
                tc.beginingDate,
                tc.endDate,
                1 AS validated -- Utile si l'interface admin attend une valeur par défaut
            FROM TrainingCourse tc
            ORDER BY tc.beginingDate ASC
        ");
        $stmtFormations->execute();
    } else {
        // Mode Utilisateur standard : Uniquement ses propres formations suivies
        $stmtFormations = $conn->prepare("
            SELECT
                tc.id AS id,
                tc.name AS title,
                tc.beginingDate,
                tc.endDate,
                cr.validated
            FROM CourseRegistrations cr
            JOIN TrainingCourse tc ON tc.id = cr.id_Course
            WHERE cr.id_User = :id_user
            ORDER BY tc.beginingDate ASC
        ");
        $stmtFormations->execute([':id_user' => $currentUser['id']]);
    }
    $formations = $stmtFormations->fetchAll(PDO::FETCH_ASSOC);


    // --- 2. RÉCUPÉRATION DES SESSIONS ---
    if ($all === '1') {
        // Mode Admin : On sélectionne toutes les sessions de l'application
        $stmtSessions = $conn->prepare("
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
                (
                    SELECT COUNT(*)
                    FROM SessionRegistrations sr2
                    WHERE sr2.id_Session = s.id
                ) AS inscrits
            FROM Session s
            JOIN TrainingCourse tc ON tc.id = s.id_Course
            ORDER BY s.beginingDate ASC
        ");
        $stmtSessions->execute();
    } else {
        // Mode Utilisateur standard : Uniquement les sessions où il est inscrit
        $stmtSessions = $conn->prepare("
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
                (
                    SELECT COUNT(*)
                    FROM SessionRegistrations sr2
                    WHERE sr2.id_Session = s.id
                ) AS inscrits
            FROM SessionRegistrations sr
            JOIN Session s         ON s.id  = sr.id_Session
            JOIN TrainingCourse tc ON tc.id = s.id_Course
            WHERE sr.id_User = :id_user
            ORDER BY s.beginingDate ASC
        ");
        $stmtSessions->execute([':id_user' => $currentUser['id']]);
    }
    $sessions = $stmtSessions->fetchAll(PDO::FETCH_ASSOC);

    // 3. Envoi du JSON
    echo json_encode([
        "success"    => true,
        "formations" => $formations,
        "sessions"   => $sessions
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Erreur base de données : " . $e->getMessage()
    ]);
}
?>