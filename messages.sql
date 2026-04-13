-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : ven. 10 avr. 2026 à 15:59
-- Version du serveur : 8.0.45-0ubuntu0.24.04.1
-- Version de PHP : 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `livre_or_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `messages`
--

CREATE TABLE `messages` (
  `id` int NOT NULL,
  `auteur` varchar(50) NOT NULL,
  `contenu` text NOT NULL,
  `date_publication` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `messages`
--

INSERT INTO `messages` (`id`, `auteur`, `contenu`, `date_publication`) VALUES
(1, 'Samira', 'Ceci est mon contenu de test', '2026-04-10 10:44:25'),
(2, 'Ali', 'je suis ingénieur et je travail dans une entreprise reputé', '2026-04-10 10:45:54'),
(3, 'Jessica', 'J’aime beaucoup ce projet de livre d’or en PHP/MySQL.', '2026-04-10 13:36:48'),
(4, 'Nadia', 'Ce projet m,a permis de comprendre comment connecter les pages avec la base de donnée, à la manipuler, sécuriser les entrées, afficher dynamiquement du contenu', '2026-04-10 13:43:09'),
(5, 'Le monde s\'effondre', 'azertyuiopazertyuiopazertyuiop', '2026-04-10 13:56:18'),
(6, 'exemple', 'azertyuiqsdfghjkl', '2026-04-10 13:57:25'),
(7, 'exemple', 'azertyuiqsdfghjkl', '2026-04-10 13:57:35'),
(8, 'exemple', 'azertyuiqsdfghjkl', '2026-04-10 14:01:08'),
(9, 'Samira', 'je suis ingénieur et je travail dans une entrepris...', '2026-04-10 14:07:35'),
(10, 'Sali', 'azertyuiopmlkjhgfdsqwwxcvbnmlkjhgfdsqazertyuiop', '2026-04-10 14:15:24');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
