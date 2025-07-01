-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mar. 01 juil. 2025 à 17:37
-- Version du serveur : 5.7.36
-- Version de PHP : 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `sanja`
--

-- --------------------------------------------------------

--
-- Structure de la table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
CREATE TABLE IF NOT EXISTS `accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `number` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'user',
  `status` enum('active','blocked') NOT NULL DEFAULT 'active',
  `registration_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `accounts`
--

INSERT INTO `accounts` (`id`, `name`, `number`, `email`, `username`, `password`, `role`, `status`, `registration_date`) VALUES
(1, 'admin', '+237697799333', 'admin@gmail.com', 'admin', 'Hello World', 'admin', 'active', '2024-05-14 10:17:25'),
(2, 'seller', '+237997796333', 'seller@gmail.com', 'seller', 'Hello World', 'seller', 'active', '2024-05-14 10:17:25'),
(3, 'user', '+237697799333', 'user@gmail.com', 'user', 'Hello World', 'user', 'active', '2024-05-14 10:17:25'),
(4, 'userAKA', '+237997339333', 'userAKA@gmail.com', 'userAKA', 'Hello World', 'user', 'active', '2024-05-14 10:17:25');

-- --------------------------------------------------------

--
-- Structure de la table `cart`
--

DROP TABLE IF EXISTS `cart`;
CREATE TABLE IF NOT EXISTS `cart` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `number_of_products` int(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `product_id`, `number_of_products`) VALUES
(1, 3, 3, 1);

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `category_name`) VALUES
(1, 'WAX'),
(2, 'BATIK'),
(3, 'KENTE'),
(4, 'FASSO DAN FANI'),
(5, 'BOGOLAN'),
(6, 'KITA');

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `price_old` int(11) DEFAULT NULL,
  `price_current` int(11) DEFAULT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `added_to_site` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  KEY `seller_id` (`seller_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `seller_id`, `price_old`, `price_current`, `description`, `rating`, `quantity`, `added_to_site`) VALUES
(1, 'PANGE', 1, 2, 7000, 5000, 'Le wax est un tissu 100 % coton imprimé à la cire, originaire des techniques indonésiennes du batik mais popularisé en Afrique de l’Ouest. Il est très coloré, avec des motifs souvent symboliques.\r\nUtilisation : robes, jupes, chemises, boubous, sacs, accessoires\r\nCaractéristique : recto et verso identiques, couleurs vives, motifs variés\r\n\r\n', '5.0', 5, '2025-07-01 15:06:02'),
(2, 'PAGNE', 1, 2, 8000, 7500, 'Le wax est un tissu 100 % coton imprimÃ© Ã  la cire, originaire des techniques indonÃ©siennes du batik mais popularisÃ© en Afrique de lâ€™Ouest. Il est trÃ¨s colorÃ©, avec des motifs souvent symboliques.\r\nUtilisation : robes, jupes, chemises, boubous, sacs, accessoires\r\nCaractÃ©ristique : recto et verso identiques, couleurs vives, motifs variÃ©s', '5.0', 30, '2025-07-01 16:12:49'),
(3, 'PAGNE', 1, 2, 9000, 8500, 'Le wax est un tissu 100 % coton imprimÃ© Ã  la cire, originaire des techniques indonÃ©siennes du batik mais popularisÃ© en Afrique de lâ€™Ouest. Il est trÃ¨s colorÃ©, avec des motifs souvent symboliques.\r\nUtilisation : robes, jupes, chemises, boubous, sacs, accessoires\r\nCaractÃ©ristique : recto et verso identiques, couleurs vives, motifs variÃ©s', '5.0', 30, '2025-07-01 16:13:42'),
(4, 'PAGNE', 1, 2, 9000, 7500, 'Le wax est un tissu 100 % coton imprimÃ© Ã  la cire, originaire des techniques indonÃ©siennes du batik mais popularisÃ© en Afrique de lâ€™Ouest. Il est trÃ¨s colorÃ©, avec des motifs souvent symboliques.\r\nUtilisation : robes, jupes, chemises, boubous, sacs, accessoires\r\nCaractÃ©ristique : recto et verso identiques, couleurs vives, motifs variÃ©s', '5.0', 30, '2025-07-01 16:14:28'),
(5, 'PAGNE', 3, 2, 9000, 7500, 'Originaire du Ghana et de la CÃ´te dâ€™Ivoire, le pagne Kita est tissÃ© Ã  la main avec des motifs gÃ©omÃ©triques trÃ¨s colorÃ©s.\r\nUtilisation : cÃ©rÃ©monies traditionnelles, Ã©vÃ©nements culturels\r\nCaractÃ©ristique : tissu Ã©pais, motifs symboliques, statut social Ã©levÃ©', '5.0', 30, '2025-07-01 16:17:05'),
(6, 'PAGNE', 3, 2, 8000, 7000, 'Originaire du Ghana et de la CÃ´te dâ€™Ivoire, le pagne Kita est tissÃ© Ã  la main avec des motifs gÃ©omÃ©triques trÃ¨s colorÃ©s.\r\nUtilisation : cÃ©rÃ©monies traditionnelles, Ã©vÃ©nements culturels\r\nCaractÃ©ristique : tissu Ã©pais, motifs symboliques, statut social Ã©levÃ©', '5.0', 40, '2025-07-01 16:18:39'),
(7, 'PAGNE', 3, 2, 8000, 6000, 'Originaire du Ghana et de la CÃ´te dâ€™Ivoire, le pagne Kita est tissÃ© Ã  la main avec des motifs gÃ©omÃ©triques trÃ¨s colorÃ©s.\r\nUtilisation : cÃ©rÃ©monies traditionnelles, Ã©vÃ©nements culturels\r\nCaractÃ©ristique : tissu Ã©pais, motifs symboliques, statut social Ã©levÃ©', '5.0', 40, '2025-07-01 16:19:30'),
(8, 'PAGNE', 2, 2, 7000, 6000, 'Tissu de coton damassÃ©, teint Ã  la main, souvent rigide et brillant, utilisÃ© surtout en Afrique de lâ€™Ouest (Mali, SÃ©nÃ©gal, GuinÃ©e...).\r\nUtilisation : boubous, tenues de fÃªtes\r\nCaractÃ©ristique : brillant, teinture artisanale, souvent amidonnÃ©', '5.0', 40, '2025-07-01 16:24:05'),
(9, 'PAGNE', 2, 2, 7000, 6500, 'Tissu de coton damassÃ©, teint Ã  la main, souvent rigide et brillant, utilisÃ© surtout en Afrique de lâ€™Ouest (Mali, SÃ©nÃ©gal, GuinÃ©e...).\r\nUtilisation : boubous, tenues de fÃªtes\r\nCaractÃ©ristique : brillant, teinture artisanale, souvent amidonnÃ©', '5.0', 40, '2025-07-01 16:26:28'),
(10, 'PAGNE', 4, 2, 7000, 6500, 'Originaire du Mali, ce pagne est teint avec de la boue fermentÃ©e sur du coton tissÃ© Ã  la main.\r\nUtilisation : vÃªtements traditionnels, dÃ©coration\r\nCaractÃ©ristique : motifs ethniques, couleurs terreuses (noir, ocre, blanc)', '5.0', 40, '2025-07-01 16:28:27'),
(11, 'PAGNE', 4, 2, 7000, 6000, 'Originaire du Mali, ce pagne est teint avec de la boue fermentÃ©e sur du coton tissÃ© Ã  la main.\r\nUtilisation : vÃªtements traditionnels, dÃ©coration\r\nCaractÃ©ristique : motifs ethniques, couleurs terreuses (noir, ocre, blanc)', '5.0', 40, '2025-07-01 16:29:12'),
(12, 'PAGNE', 5, 2, 7000, 6000, 'Tissu teint Ã  lâ€™indigo, souvent associÃ© aux Peuls, Bambaras ou Dogons. Il est gÃ©nÃ©ralement teint Ã  la main.\r\nUtilisation : tenues traditionnelles\r\nCaractÃ©ristique : bleu profond, souvent brodÃ© ou ornÃ©', '5.0', 40, '2025-07-01 16:31:10'),
(13, 'PAGNE', 6, 2, 7000, 6000, 'Tissu teint Ã  lâ€™indigo, souvent associÃ© aux Peuls, Bambaras ou Dogons. Il est gÃ©nÃ©ralement teint Ã  la main.\r\nUtilisation : tenues traditionnelles\r\nCaractÃ©ristique : bleu profond, souvent brodÃ© ou ornÃ©', '5.0', 40, '2025-07-01 16:32:20');

-- --------------------------------------------------------

--
-- Structure de la table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
CREATE TABLE IF NOT EXISTS `product_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`) VALUES
(1, 1, '82b9260f7f267064ae77f659d64b243f.jpg'),
(2, 1, '7ebf0a5413e3646098e7a89dfc8cf680.jpg'),
(3, 1, '04fd0af56c9d8a2115fd1378b7702bad.jpg'),
(4, 1, '7a53d483672d574695530a33f076109c.jpg'),
(5, 2, '09129c77522e1a8397584449322fb90f.webp'),
(6, 3, '187605f6dd17011fd14422834d7faa93.jpg'),
(7, 4, '280b0d0e6b4aba8d321410600b8efd4c.webp'),
(8, 5, '5e2afaca2f3aaf876e8ddc4eb8c9eb73.webp'),
(9, 6, 'e23903b33978a2a9b27f51e974889480.webp'),
(10, 7, '63b03e9a1972f25b58bd8184b993523f.webp'),
(11, 8, 'c3cd07ef0821457934941e9b2f3c71c3.webp'),
(12, 9, '210b3ca050da8137a5d1f5ed855ad596.jpg'),
(13, 10, '55e7ef1c0bb783363b15a4142efb2bbd.jpg'),
(14, 11, '0f87e7d3e8c5a2a169b3bbd2330a8de9.jpg'),
(15, 12, '4b970fa13ccfcd51cfe8034cf46c30a7.jpg'),
(16, 13, 'a9f0399cf210d0554832f5a1e18b0e4d.webp');

-- --------------------------------------------------------

--
-- Structure de la table `wishes`
--

DROP TABLE IF EXISTS `wishes`;
CREATE TABLE IF NOT EXISTS `wishes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`seller_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `wishes`
--
ALTER TABLE `wishes`
  ADD CONSTRAINT `wishes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishes_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
