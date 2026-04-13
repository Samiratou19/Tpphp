<?php
require_once 'db.php';
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

if (isset($_POST['auteur'], $_POST['contenu']) && !empty($_POST['auteur']) && !empty($_POST['contenu'])) {
    $auteur = strip_tags($_POST['auteur']);
    $contenu = strip_tags($_POST['contenu']);

    // Ici on insère uniquement auteur et contenu
    $sql = "INSERT INTO messages (auteur, contenu) VALUES (:auteur, :contenu)";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        ':auteur' => $auteur,
        ':contenu' => $contenu
    ]);
}

header("Location: index.php");
exit;
?>




