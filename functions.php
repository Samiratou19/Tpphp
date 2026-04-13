<?php
function nettoyerTexte($chaine) {
    // Retourne les 50 premiers caractères suivis de "..." si trop long
    if (mb_strlen($chaine) > 50) {
        return mb_substr($chaine, 0, 50) . "...";
    }
    return $chaine;
}
?>