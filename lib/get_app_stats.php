<?php
header('Content-Type: application/json');
header("Access-Control-Allow-Origin: *");

// 1. Inclusion du middleware (Vérifie le token et fournit $conn et $currentUser)
require_once 'token_middleware_check.php';

// Récupération de l'option 'all' envoyée par Flutter si c'est un admin
$all = isset($_POST['all']) ? trim($_POST['all']) : null;

try {
    $groupId = $currentUser['id_Group'] ?? null;

    // Si on ne demande pas TOUTES les stats, on vérifie que l'utilisateur a bien un groupe
    if ($all !== '1' && empty($groupId)) {
        echo json_encode(['success' => false, 'message' => "L'utilisateur n'appartient à aucun groupe."]);
        exit;
    }

    if ($all === '1') {
        // --- MODE ADMIN : STATISTIQUES GLOBALES DE L'APPLICATION ---

        // 2. Nombre total de membres dans toute l'app
        $stmtCountUsers = $conn->query("SELECT COUNT(*) FROM user_");
        $totalUsers = (int)$stmtCountUsers->fetchColumn();

        // 3. Nombre total de formations validées (isCounted = 1) dans toute l'app
        $stmtValidated = $conn->query("SELECT COUNT(*) FROM evaluation WHERE isCounted = 1");
        $totalValidated = (int)$stmtValidated->fetchColumn();

        // 4. Nombre de formations en cours (validated = 0) dans toute l'app
        $stmtInProgress = $conn->query("SELECT COUNT(*) FROM courseregistrations WHERE validated = 0");
        $totalInProgress = (int)$stmtInProgress->fetchColumn();

        // 5. Top 5 des formations les plus suivies au global
        $sqlTop = "
            SELECT tc.name as title, COUNT(cr.id_User) as count 
            FROM trainingcourse tc
            LEFT JOIN courseregistrations cr ON tc.id = cr.id_Course
            GROUP BY tc.id
            ORDER BY count DESC
            LIMIT 5
        ";
        $stmtTop = $conn->query($sqlTop);
        $topFormations = $stmtTop->fetchAll(PDO::FETCH_ASSOC);

    } else {
        // --- MODE STANDARD : STATISTIQUES FILTRÉES PAR GROUPE ---

        // 2. Nombre total de membres dans ce groupe
        $stmtCountUsers = $conn->prepare("SELECT COUNT(*) FROM user_ WHERE id_Group = ?");
        $stmtCountUsers->execute([$groupId]);
        $totalUsers = (int)$stmtCountUsers->fetchColumn();

        // 3. Nombre total de formations validées (isCounted = 1) par les membres du groupe
        $stmtValidated = $conn->prepare("
            SELECT COUNT(*) 
            FROM evaluation ev 
            JOIN user_ u ON ev.id_User = u.id 
            WHERE u.id_Group = ? AND ev.isCounted = 1
        ");
        $stmtValidated->execute([$groupId]);
        $totalValidated = (int)$stmtValidated->fetchColumn();

        // 4. Nombre de formations en cours (validated = 0) pour le groupe
        $stmtInProgress = $conn->prepare("
            SELECT COUNT(*) 
            FROM courseregistrations cr 
            JOIN user_ u ON cr.id_User = u.id 
            WHERE u.id_Group = ? AND cr.validated = 0
        ");
        $stmtInProgress->execute([$groupId]);
        $totalInProgress = (int)$stmtInProgress->fetchColumn();

        // 5. Top 5 des formations les plus suivies au sein du groupe
        $sqlTop = "
            SELECT tc.name as title, COUNT(cr.id_User) as count 
            FROM trainingcourse tc
            JOIN courseregistrations cr ON tc.id = cr.id_Course
            JOIN user_ u ON cr.id_User = u.id
            WHERE u.id_Group = :groupId
            GROUP BY tc.id
            ORDER BY count DESC
            LIMIT 5
        ";
        $stmtTop = $conn->prepare($sqlTop);
        $stmtTop->execute([':groupId' => $groupId]);
        $topFormations = $stmtTop->fetchAll(PDO::FETCH_ASSOC);
    }

    // Calcul du pourcentage d'apprentissage en cours commun aux deux modes
    $percentageInProgress = $totalUsers > 0 ? round(($totalInProgress / $totalUsers) * 100) : 0;

    echo json_encode([
        'success' => true,
        'totalUsers' => $totalUsers,
        'totalValidated' => $totalValidated,
        'totalInProgress' => $totalInProgress,
        'percentageInProgress' => $percentageInProgress,
        'topFormations' => $topFormations
    ]);

} catch (PDOException $e) {
    echo json_encode(['success' => false, 'message' => 'Erreur base de données : ' . $e->getMessage()]);
}
?>