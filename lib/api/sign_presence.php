<?php
// ============================================================
// POST /sign_presence.php
// Body    : token, id_session, note (optionnel)
// ============================================================
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// Ce middleware valide le token et fournit déjà la connexion PDO ($conn) ainsi que $currentUser
require_once "token_middleware_check.php";

$idSession = $_POST['id_session'] ?? '';
$note      = $_POST['note'] ?? 'signed';

if (empty($idSession)) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Identifiant de session manquant.']);
    exit;
}

try {
    $idUser = (int)$currentUser['id'];

    // Dans ton export SQL, le trigger `tg_auto_presence_on_enroll` crée déjà la ligne 
    // en 'pending' lors de l'inscription. On fait donc un UPSERT (INSERT ON DUPLICATE KEY UPDATE)
    // pour passer le statut à 'present' et ajouter la note.
    $sql = "INSERT INTO presence (id_User, id_Session, status, note) 
            VALUES (:u, :s, 'present', :n)
            ON DUPLICATE KEY UPDATE 
                status = 'present',
                note = VALUES(note)";

    $stmt = $conn->prepare($sql);
    $stmt->execute([
        'u' => $idUser,
        's' => $idSession,
        'n' => $note
    ]);

    echo json_encode(['success' => true, 'message' => 'Émargement réussi.']);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Erreur lors de l\'émargement.']);
}
?>