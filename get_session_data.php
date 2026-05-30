<?php
require_once "token_middleware_check.php";
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

try {

    $stmtFormations = $conn->prepare("
        SELECT
            tc.id,
            tc.name         AS title,
            tc.beginingDate,
            tc.endDate,
            cr.validated
        FROM CourseRegistrations cr
        JOIN TrainingCourse tc ON tc.id = cr.id_Course
        WHERE cr.id_User = :id_user
        ORDER BY tc.beginingDate ASC
    ");
    $stmtFormations->execute([':id_user' => $currentUser['id']]);
    $formations = $stmtFormations->fetchAll();

    $stmtSessions = $conn->prepare("
        SELECT
            s.id,
            tc.name         AS title,
            s.beginingDate,
            s.endDate,
            s.startTime,
            s.endTime,
            s.place,
            s.isOnline,
            s.maxPlaces,
            s.id_Course,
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
    $sessions = $stmtSessions->fetchAll();

    echo json_encode([
        "success"    => true,
        "formations" => $formations,
        "sessions"   => $sessions,
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Erreur base de données."
    ]);
}