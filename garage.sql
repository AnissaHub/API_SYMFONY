-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 10 déc. 2026 à 11:42
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `garage`
--

-- --------------------------------------------------------

--
-- Structure de la table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `immatriculation` varchar(255) NOT NULL,
  `marque` varchar(255) NOT NULL,
  `modele` varchar(255) NOT NULL,
  `annee` int(11) DEFAULT NULL,
  `couleur` varchar(255) DEFAULT NULL,
  `etat` varchar(50) NOT NULL,
  `description` longtext DEFAULT NULL,
  `kilometrage` int(11) DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cars`
--

INSERT INTO `cars` (`id`, `utilisateur_id`, `immatriculation`, `marque`, `modele`, `annee`, `couleur`, `etat`, `description`, `kilometrage`, `prix`) VALUES
(17, 26, 'AB-123-CD', 'Peugeot', '208', 2021, 'Blanc', 'reservee', 'Voiture en excellent état', 45000, 12500.00),
(18, 26, 'AB-202-CD', 'Peugeot', '208', 2021, 'Blanc', 'en_stock', 'Voiture en excellent état', 45000, 12500.00),
(20, 26, 'XY-789-ZA', 'Renault', 'Clio', 2022, 'Rouge', 'en_stock', 'Voiture en parfait état', 25000, 14500.00),
(21, 26, 'XY-444-ZF', 'Renault', 'Clio', 2022, 'bleu', 'en_stock', 'Voiture en parfait état', 30000, 14000.00),
(22, 26, 'LM-456-NP', 'Toyota', 'Yaris', 2022, 'rouge', 'en_stock', 'Voiture récente très économique', 18000, 16000.00);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `total` double NOT NULL,
  `statut` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`id`, `utilisateur_id`, `total`, `statut`, `created_at`) VALUES
(1, 36, 14500, 'en_attente', '2026-06-15 07:45:02'),
(2, 36, 14500, 'en_attente', '2026-06-15 08:12:50'),
(3, 26, 16000, 'en_attente', '2026-06-15 08:44:39'),
(4, 26, 12500, 'en_attente', '2026-06-15 08:46:32'),
(5, 26, 32000, 'en_attente', '2026-06-15 08:50:48'),
(6, 26, 25000, 'en_attente', '2026-06-15 09:15:11'),
(7, 26, 14500, 'en_attente', '2026-06-15 12:21:05'),
(8, 26, 14500, 'en_attente', '2026-06-15 12:47:56'),
(9, 31, 29000, 'en_attente', '2026-06-16 07:44:45'),
(10, 31, 29000, 'en_attente', '2026-06-16 07:44:46'),
(11, 31, 29000, 'en_attente', '2026-06-16 07:44:47'),
(12, 31, 29000, 'en_attente', '2026-06-16 07:44:48'),
(13, 31, 29000, 'en_attente', '2026-06-16 07:44:48'),
(14, 31, 27000, 'en_attente', '2026-06-16 07:56:43'),
(15, 31, 14500, 'en_attente', '2026-06-16 08:40:25'),
(16, 31, 14000, 'en_attente', '2026-06-23 07:06:39');

-- --------------------------------------------------------

--
-- Structure de la table `commande_item`
--

CREATE TABLE `commande_item` (
  `id` int(11) NOT NULL,
  `commande_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commande_item`
--

INSERT INTO `commande_item` (`id`, `commande_id`, `car_id`, `quantite`, `prix`) VALUES
(1, 2, 17, 1, 14500),
(2, 3, 22, 1, 16000),
(3, 4, 18, 1, 12500),
(4, 5, 22, 2, 16000),
(5, 6, 17, 2, 12500),
(6, 7, 20, 1, 14500),
(7, 8, 20, 1, 14500),
(8, 9, 20, 2, 14500),
(9, 10, 20, 2, 14500),
(10, 11, 20, 2, 14500),
(11, 12, 20, 2, 14500),
(12, 13, 20, 2, 14500),
(13, 14, 17, 1, 12500),
(14, 14, 20, 1, 14500),
(15, 15, 20, 1, 14500),
(16, 16, 21, 1, 14000);

-- --------------------------------------------------------

--
-- Structure de la table `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20260129081145', '2026-01-29 08:12:23', 129),
('DoctrineMigrations\\Version20260612123047', '2026-06-12 12:31:30', 184),
('DoctrineMigrations\\Version20260615065727', '2026-06-15 06:57:43', 295);

-- --------------------------------------------------------

--
-- Structure de la table `messenger_messages`
--

CREATE TABLE `messenger_messages` (
  `id` bigint(20) NOT NULL,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `available_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `delivered_at` datetime DEFAULT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '(DC2Type:json)' CHECK (json_valid(`roles`)),
  `created_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `email`, `password`, `roles`, `created_at`) VALUES
(26, 'admin@test.com', '$2y$13$ObXN6fCA056b4tzFqk6bL.rhftQxSGlB4Eq4HiyNatm.I2ILkIEx6', '[\"ROLE_ADMIN\", \"ROLE_USER\"]', '2026-06-03 15:01:25'),
(27, 'anissa@test.com', '$2y$13$qk1Y3H6uNqjowHsHXwxynu5FEHJ7BXglPEwT5OD4B6/BP.J6c.38C', '[\"ROLE_USER\"]', '2026-06-04 14:18:53'),
(28, 'vde@test.com', '$2y$13$T9okifWJNUtS0zE6ZeHz/.odFxalzF6ICOzGQKzMIl5KadX4pqZX6', '[\"ROLE_USER\"]', '2026-06-04 14:29:59'),
(29, 'lili@test.com', '$2y$13$eGRVAeJ9BGcAraiw1S/iq.lNf8mzUXo.cOSgcbeyseDu9fWMabbCG', '[\"ROLE_USER\"]', '2026-06-04 14:44:46'),
(30, 'dj@test.com', '$2y$13$4N/Yh/b0nAvJ22MgDtX7zuj/oyNgTcndPMNtwt0J6r/7wdFxopqJO', '[\"ROLE_USER\"]', '2026-06-04 14:48:37'),
(31, 'test@.com', '$2y$13$WzOViOkoiMcL3TQgZpkBBe0bi8zpkU8Ok5gkic2Yy9zUicQXbnK/W', '[\"ROLE_ADMIN\"]', '2026-06-05 06:46:13'),
(32, 'anissa@gmail.com', '$2y$13$xA6uaSZF.EZnWhaXBiedweLenlLhEDSasHXQdcpuWVWVe.EOQFmWe', '[\"ROLE_USER\"]', '2026-06-05 12:48:34'),
(33, 'anissa@hotmail.com', '$2y$13$.iz2J/JsBfnswls2rmwCj.F.fLfqN.PobrlJADOB2CrOny/vznlNa', '[\"ROLE_USER\"]', '2026-06-05 12:52:18'),
(34, 'anissa@.com', '$2y$13$7G99tOlzeywmsXeheTWLqeH7WCWv1CnnlNkZar33QMjA5y2Ukc9qS', '[\"ROLE_USER\"]', '2026-06-10 08:27:08'),
(35, 'axel@vde.com', '$2y$13$XVkgsqzIhwca50xCgYSDZecCjTouQXRKb.1c6GJir7kasNF1/7T.W', '[\"ROLE_USER\"]', '2026-06-10 08:44:38'),
(36, 'admin@vde.com', '$2y$13$H8cPd55vUBBWp8MBYgjwUujv4Nxe4MM4gM1Ob3kYOZyshBEKlyl5q', '[\"ROLE_USER\"]', '2026-06-10 09:04:46'),
(37, 'jiji@gmail.com', '$2y$13$wRVf6c3QQo6xzTdZgM5AV.drYpbRFU4O3AM3a0/9lTCxOeGadTNU.', '[\"ROLE_USER\"]', '2026-06-16 07:15:47');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_95C71D14BE73422E` (`immatriculation`),
  ADD KEY `IDX_95C71D14FB88E14F` (`utilisateur_id`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_6EEAA67DFB88E14F` (`utilisateur_id`);

--
-- Index pour la table `commande_item`
--
ALTER TABLE `commande_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_747724FD82EA2E54` (`commande_id`),
  ADD KEY `IDX_747724FDC3C6F69F` (`car_id`);

--
-- Index pour la table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Index pour la table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75EA56E0FB7336F0E3BD61CE16BA31DBBF396750` (`queue_name`,`available_at`,`delivered_at`,`id`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_497B315EE7927C74` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `commande_item`
--
ALTER TABLE `commande_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `FK_95C71D14FB88E14F` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `FK_6EEAA67DFB88E14F` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`);

--
-- Contraintes pour la table `commande_item`
--
ALTER TABLE `commande_item`
  ADD CONSTRAINT `FK_747724FD82EA2E54` FOREIGN KEY (`commande_id`) REFERENCES `commande` (`id`),
  ADD CONSTRAINT `FK_747724FDC3C6F69F` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
