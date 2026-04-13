<?php 
require_once 'db.php';
require_once 'header.php';
require_once 'functions.php';
?>

<?php 
// Requête SQL : récupérer tous les messages triés du plus récent au plus ancien
$sql = "SELECT * FROM messages ORDER BY date_publication DESC";
$stmt = $pdo->query($sql);
$messages = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<main>
    <?php foreach ($messages as $msg): ?>
        <article>
            <p><strong><?php echo htmlspecialchars($msg['auteur']); ?></strong> 
               <?php echo htmlspecialchars($msg['date_publication']); ?></p>
            <p><?php echo nettoyerTexte($msg['contenu']); ?></p>
        </article>
        <hr>
    <?php endforeach; ?>
</main>

<section>
    <h2>Laissez un message</h2>
    <form action="traitement.php" method="post">
        <label for="auteur">Auteur :</label><br>
        <input type="text" id="auteur" name="auteur" required><br><br>

        <label for="contenu">Message :</label><br>
        <textarea id="contenu" name="contenu" rows="5" cols="40" required></textarea><br><br>

        <button type="submit">Envoyer</button>
    </form>
</section>

<?php 
//require_once 'footer.php'; 
?>
