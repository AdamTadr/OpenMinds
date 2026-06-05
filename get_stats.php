<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

// --- CONFIGURATION BDD ---
$host = "localhost";
$dbname = "open_minds"; // Vérifie que c'est bien le nom de ta base
$username = "root";
$password = "";

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // 1. Total inscrits (Nombre total d'utilisateurs dans l'app)
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM User_");
    $totalInscrits = $stmt->fetch(PDO::FETCH_ASSOC)['total'];

    // 2. Formations validées (Inscriptions marquées comme validées)
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM CourseRegistrations WHERE validated = 1");
    $formationsValidees = $stmt->fetch(PDO::FETCH_ASSOC)['total'];

    // 3. Apprentissage en cours (Inscriptions non validées)
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM CourseRegistrations WHERE validated = 0");
    $apprentissageEnCours = $stmt->fetch(PDO::FETCH_ASSOC)['total'];

    // Calcul du pourcentage pour la carte orange
    $pourcentage = 0;
    if ($totalInscrits > 0) {
        $pourcentage = round(($apprentissageEnCours / $totalInscrits) * 100);
    }

    // 4. Formations les plus suivies (Top 3 basé sur le nombre d'inscrits par cours)
    $stmt = $pdo->query("
        SELECT tc.name, COUNT(cr.id_User) as count
        FROM TrainingCourse tc
        LEFT JOIN CourseRegistrations cr ON tc.id = cr.id_Course
        GROUP BY tc.id
        ORDER BY count DESC
        LIMIT 3
    ");
    $topFormations = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // RÉPONSE JSON
    echo json_encode([
        "success" => true,
        "stats" => [
            "total_inscrits" => (int)$totalInscrits,
            "formations_validees" => (int)$formationsValidees,
            "apprentissage_en_cours" => (int)$apprentissageEnCours,
            "pourcentage_en_cours" => "~$pourcentage% du total"
        ],
        "top_formations" => $topFormations
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Erreur de base de données : " . $e->getMessage()
    ]);
}
?>
