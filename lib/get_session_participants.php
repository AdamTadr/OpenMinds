<?php
header('Content-Type: application/json');
header("Access-Control-Allow-Origin: *");

// 1. Inclusion du middleware (vérifie le token et fournit la connexion $conn)
require_once 'token_middleware_check.php';

// 2. Récupération des paramètres envoyés par Flutter
// Note : Le token est déjà vérifié et validé par le middleware ci-dessus
$idSession = $_POST['id_session'] ?? '';

if (empty($idSession)) {
    echo json_encode(['success' => false, 'message' => 'Identifiant de session manquant.']);
    exit;
}

try {
    // 3. Récupérer les participants inscrits et leur état de présence
    // Utilisation de la table user_ et des jointures appropriées
    $sql = "SELECT 
                u.id, 
                u.name, 
                u.firstname, 
                u.picturePath, 
                ur.name as roleName, 
                p.status, 
                p.note
            FROM sessionregistrations sr
            JOIN user_ u ON sr.id_User = u.id
            JOIN userrole ur ON u.id_Role = ur.id
            LEFT JOIN presence p ON (sr.id_User = p.id_User AND sr.id_Session = p.id_Session)
            WHERE sr.id_Session = :idSession";

    // Utilisation de $conn à la place de $pdo pour correspondre à ton architecture
    $stmt = $conn->prepare($sql);
    $stmt->execute([':idSession' => $idSession]);
    $participants = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // 4. Envoi de la réponse structurée en JSON
    echo json_encode([
        'success' => true, 
        'participants' => $participants
    ]);

} catch (PDOException $e) {
    echo json_encode([
        'success' => false, 
        'message' => 'Erreur base de données : ' . $e->getMessage()
    ]);
}
?>