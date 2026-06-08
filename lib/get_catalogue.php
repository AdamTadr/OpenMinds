<?php
// 1. Inclusion du middleware (Vérifie le token et fournit $conn et $currentUser)
require_once "token_middleware_check.php"; 

header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

// 2. Récupération optionnelle du groupe envoyé par Flutter
$id_group = isset($_POST['id_group']) ? intval($_POST['id_group']) : null;

try {
    // 3. Construction dynamique de la requête SQL
    $sql = "
        SELECT 
            TC.id, 
            TC.name, 
            TC.description, 
            TC.beginingDate, 
            TC.endDate, 
            G.name AS groupName,
            P.ressourceLink AS imagePath
        FROM TrainingCourse TC
        JOIN Group_ G ON TC.id_group = G.id
        LEFT JOIN TrainingCoursePicture TCP ON TC.id = TCP.id_Course
        LEFT JOIN Picture P ON TCP.idContent = P.idContent
    ";

    $params = [];

    // Logique de filtrage :
    // Si un id_group est fourni par Flutter (cas de l'étudiant), on filtre.
    // S'il n'est pas fourni (cas de l'admin), on ne filtre pas et il voit tout.
    if ($id_group !== null) {
        $sql .= " WHERE TC.id_group = :id_group";
        $params[':id_group'] = $id_group;
    }

    // Ajout du groupement et du tri
    $sql .= " GROUP BY TC.id ORDER BY TC.beginingDate ASC";
    
    $stmt = $conn->prepare($sql);
    $stmt->execute($params);
    
    $formations = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // 4. Envoi de la réponse JSON attendue par Flutter
    echo json_encode([
        "success" => true,
        "formations" => $formations
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false, 
        "message" => "Erreur lors de la récupération du catalogue : " . $e->getMessage()
    ]);
}
?>