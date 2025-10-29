-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               5.5.27 - MySQL Community Server (GPL)
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for profile_matching
CREATE DATABASE IF NOT EXISTS `profile_matching` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `profile_matching`;

-- Dumping structure for table profile_matching.registration
CREATE TABLE IF NOT EXISTS `registration` (
  `username` varchar(30) NOT NULL,
  `email_id` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  `mobile_no` bigint(10) NOT NULL,
  `gender` text,
  `date_of_birth` date DEFAULT NULL,
  `occupation` varchar(50) DEFAULT NULL,
  `languages_known` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `technical_skills` varchar(150) DEFAULT NULL,
  `sports` varchar(150) DEFAULT NULL,
  `movies` varchar(150) DEFAULT NULL,
  `travel` varchar(150) DEFAULT NULL,
  `reading` varchar(150) DEFAULT NULL,
  `photography` varchar(150) DEFAULT NULL,
  `drawing` varchar(150) DEFAULT NULL,
  `dance` varchar(150) DEFAULT NULL,
  `collecting` varchar(150) DEFAULT NULL,
  `foodie` varchar(150) DEFAULT NULL,
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email_id` (`email_id`),
  UNIQUE KEY `mobile_no` (`mobile_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table profile_matching.registration: ~4 rows (approximately)
INSERT INTO `registration` (`username`, `email_id`, `password`, `mobile_no`, `gender`, `date_of_birth`, `occupation`, `languages_known`, `location`, `technical_skills`, `sports`, `movies`, `travel`, `reading`, `photography`, `drawing`, `dance`, `collecting`, `foodie`) VALUES
	('charan', 'charan@gmail.com', 'charan', 7980152437, 'male', '2004-09-02', 'Electrition', 'English  Telugu  Hindi  ', 'Eluru', 'c  python  ', 'gym  videogames  ', 'webseries  action  ', 'Waterfalls  Beach  ', 'blogs  ', 'monuments  ', 'paintings  ', 'mass  ', '', 'fastfood  '),
	('Prem', 'prem@gmail.com', 'prem', 9912954982, 'male', '2002-08-12', 'student', 'English  Telugu  Hindi  ', 'Eluru', 'c  python  java  ', 'cricket  gym  ', 'webseries  thriller  romance  adventure  ', 'Waterfalls  Hilly Regions  Beach  ', '', 'wildlife  fashion  ', 'pencilArts  lineArts  ', 'classical  mass  ', 'coins  ', 'Cooking  '),
	('Raja', 'Raja@gmail.com', 'Raja', 9912965234, 'male', '2002-03-22', 'student', 'English  Telugu  Hindi  ', 'Eluru', 'c  python  java  ', 'cricket  gym  ', 'webseries  thriller  romance  adventure  ', 'Waterfalls  Hilly Regions  Beach  ', '', 'wildlife  fashion  ', 'pencilArts  lineArts  ', 'classical  mass  ', 'coins  ', 'Cooking  '),
	('sai', 'sai@gmail.com', 'sai', 9907812345, 'male', '1990-10-10', 'Electrition', 'English  Telugu  Hindi  ', 'Eluru', 'c  python  java  ', 'football  gym  ', 'webseries  horror  ', 'Waterfalls  Hilly Regions  ', 'comics  ', 'wildlife  ', 'pencilArts  ', 'classical  ', 'coins  ', 'Cooking  ');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
