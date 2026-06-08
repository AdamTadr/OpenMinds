<?php
// 1. Inclusion du middleware (Vérifie le token et fournit $conn et $currentUser)
require_once "token_middleware_check.php"; 

header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

$all = isset($_POST['all']) ? trim($_POST['all']) : null;

// On récupère l'ID du groupe de l'utilisateur (middleware ou POST)
$postGroupId = $_POST['id_group'] ?? $_POST['id_Group'] ?? null;
$groupId = $currentUser['id_Group'] ?? $postGroupId;

// Sécurité : blocage immédiat si aucun ID de groupe n'est trouvé
if (empty($groupId)) {
    echo json_encode(["success" => false, "message" => "ID Groupe introuvable pour cet utilisateur."]);
    exit;
}

try {
    // 3. Structure de base de la requête SQL avec restriction stricte du groupe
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
    ";

    // 4. Logique de filtrage additionnelle si ce n'est pas un admin total du groupe
    if ($all !== '1') {
        // Si ce n'est pas un admin, on passe par les sessions 
        // pour savoir de quelles formations il est responsable.
        $sql .= "
        JOIN Session S ON TC.id = S.id_Course
        JOIN isresponsibleof IRO ON S.id = IRO.id_Session
        ";
    }

    // Jointures pour les images (à la suite des JOIN principaux)
    $sql .= "
        LEFT JOIN TrainingCoursePicture TCP ON TC.id = TCP.id_Course
        LEFT JOIN Picture P ON TCP.idContent = P.idContent
    ";

    // Préparation des paramètres avec le groupe obligatoire
    $params = [
        ':id_group' => $groupId
    ];

    // 5. Application des clauses WHERE
    // Le filtre de groupe est TOUJOURS actif
    $sql .= " WHERE TC.id_group = :id_group";

    // Si ce n'est pas un admin, on restreint AUSSI à son ID utilisateur
    if ($all !== '1') {
        $sql .= " AND IRO.id_User = :id_user";
        $params[':id_user'] = $currentUser['id'];
    }

    // Ajout du groupement et du tri
    $sql .= " GROUP BY TC.id ORDER BY TC.beginingDate ASC";
    
    $stmt = $conn->prepare($sql);
    $stmt->execute($params);
    
    $formations = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // 6. Réponse JSON structurée pour l'application Flutter
    echo json_encode([
        "success" => true,
        "debug_group" => $groupId, // Permet de valider la restriction côté Flutter
        "formations" => $formations
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "success" => false, 
        "message" => "Erreur lors de la récupération des formations : " . $e->getMessage()
    ]);
}
?>