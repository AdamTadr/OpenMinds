<?php
// Configuration des accès
$host = "localhost";
$db_name = "openminds";
$username = "root";
$password = "";

try {
    // Ajout de charset=utf8 pour la compatibilité des caractères
    $conn = new PDO("mysql:host=$host;dbname=$db_name;charset=utf8", $username, $password);
    
    // Configuration pour lancer des erreurs en cas de problème SQL
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // On définit le mode de récupération par défaut en tableau associatif
    $conn->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

} catch(PDOException $e) {
    header('Content-Type: application/json');
    echo json_encode([
        "success" => false, 
        "message" => "Erreur de connexion à la base de données."
    ]);
    exit;
}
