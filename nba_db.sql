-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2025 at 12:51 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nba_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(255) DEFAULT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `user_id`, `action`, `meta`, `created_at`) VALUES
(1, 3, 'login', NULL, '2025-12-05 22:33:00'),
(2, 3, 'login', NULL, '2025-12-05 22:34:29'),
(3, 1, 'login', NULL, '2025-12-05 22:42:38'),
(4, 1, 'login', NULL, '2025-12-12 19:27:18'),
(5, 1, 'login', NULL, '2025-12-12 19:31:43'),
(6, 1, 'login', NULL, '2025-12-12 19:34:37'),
(7, 2, 'login', NULL, '2025-12-12 19:36:45'),
(8, 1, 'login', NULL, '2025-12-12 19:38:16'),
(9, 3, 'login', NULL, '2025-12-12 19:38:37'),
(10, 1, 'login', NULL, '2025-12-12 19:38:47'),
(11, 1, 'login', NULL, '2025-12-12 19:39:06'),
(12, 1, 'login', NULL, '2025-12-12 19:40:39'),
(13, 1, 'login', NULL, '2025-12-12 19:44:33'),
(14, 1, 'login', NULL, '2025-12-12 19:50:35'),
(15, 1, 'login', NULL, '2025-12-12 20:40:52'),
(16, 1, 'login', NULL, '2025-12-15 23:36:03');

-- --------------------------------------------------------

--
-- Table structure for table `players`
--

CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `team` varchar(100) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `height_cm` int(11) DEFAULT NULL,
  `weight_kg` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `players`
--

INSERT INTO `players` (`id`, `name`, `team`, `position`, `height_cm`, `weight_kg`, `description`, `created_at`) VALUES
(1, 'Luka Dončić', 'Los Angeles Lakers', 'Point Guard', 204, 103, 'GOAT', '2025-12-12 19:50:51'),
(2, 'LeBron James', 'Los Angeles Lakers', 'SF', 206, 113, 'Veteran i kapetan tima, poznat po svestranosti i liderstvu.', '2025-12-12 19:56:35'),
(3, 'Deandre Ayton', 'Los Angeles Lakers', 'C', 213, 109, 'Snažan centar, poznat po obrani i skokovima.', '2025-12-12 19:56:35'),
(4, 'Austin Reaves', 'Los Angeles Lakers', 'SG/SF', 196, 93, 'Mlad i talentiran šuter, vrlo pouzdan u napadu.', '2025-12-12 19:56:35'),
(5, 'Rui Hachimura', 'Los Angeles Lakers', 'PF', 203, 104, 'Atletski napadač, sposoban za šut i drive.', '2025-12-12 19:56:35'),
(6, 'Jacob Toppin', 'Atlanta Hawks', 'F', 206, 91, 'Jacob Toppin je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(7, 'Jalen Johnson', 'Atlanta Hawks', 'F', 203, 99, 'Jalen Johnson je izvrsni F s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(8, 'Keaton Wallace', 'Atlanta Hawks', 'G', 190, 84, 'Keaton Wallace je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(9, 'Luke Kennard', 'Atlanta Hawks', 'G', 196, 93, 'Luke Kennard je G poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(10, 'Dyson Daniels', 'Atlanta Hawks', 'G', 201, 90, 'Dyson Daniels briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(11, 'Jayson Tatum', 'Boston Celtics', 'F-G', 203, 95, 'Jayson Tatum je snažan F-G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(12, 'Anfernee Simons', 'Boston Celtics', 'G', 190, 91, 'Anfernee Simons je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(13, 'Jaylen Brown', 'Boston Celtics', 'G-F', 198, 101, 'Jaylen Brown je G-F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(14, 'Josh Minott', 'Boston Celtics', 'F', 203, 93, 'Josh Minott briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(15, 'Derrick White', 'Boston Celtics', 'G', 193, 86, 'Derrick White briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(16, 'Max Strus', 'Cleveland Cavaliers', 'G-F', 196, 98, 'Max Strus briljira kao G-F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(17, 'Lonzo Ball', 'Cleveland Cavaliers', 'G', 196, 86, 'Lonzo Ball je G poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(18, 'Thomas Bryant', 'Cleveland Cavaliers', 'C-F', 206, 112, 'Thomas Bryant je izvrsni C-F s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(19, 'Evan Mobley', 'Cleveland Cavaliers', 'C', 211, 98, 'Evan Mobley je snažan C poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(20, 'Sam Merrill', 'Cleveland Cavaliers', 'G', 193, 93, 'Sam Merrill je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(21, 'Jeremiah Fears', 'New Orleans Pelicans', 'G', 190, 86, 'Jeremiah Fears briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(22, 'Zion Williamson', 'New Orleans Pelicans', 'F', 198, 129, 'Zion Williamson je talentirani F poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(23, 'Herbert Jones', 'New Orleans Pelicans', 'F', 201, 93, 'Herbert Jones briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(24, 'Jordan Poole', 'New Orleans Pelicans', 'G', 193, 88, 'Jordan Poole briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(25, 'Hunter Dickinson', 'New Orleans Pelicans', 'C', 216, 116, 'Hunter Dickinson je C koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(26, 'Coby White', 'Chicago Bulls', 'G', 193, 88, 'Coby White je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(27, 'Trentyn Flowers', 'Chicago Bulls', 'F', 206, 84, 'Trentyn Flowers briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(28, 'Emanuel Miller', 'Chicago Bulls', 'F', 196, 98, 'Emanuel Miller je brz i okretan F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(29, 'Josh Giddey', 'Chicago Bulls', 'G', 201, 98, 'Josh Giddey je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(30, 'Jevon Carter', 'Chicago Bulls', 'G', 183, 91, 'Jevon Carter je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(31, 'Danté Exum', 'Dallas Mavericks', 'G', 196, 97, 'Danté Exum je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(32, 'Max Christie', 'Dallas Mavericks', 'G', 196, 86, 'Max Christie je G poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(33, 'Jaden Hardy', 'Dallas Mavericks', 'G', 190, 90, 'Jaden Hardy je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(34, 'Dereck Lively II', 'Dallas Mavericks', 'C', 216, 104, 'Dereck Lively II je C poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(35, 'Anthony Davis', 'Dallas Mavericks', 'F-C', 208, 115, 'Anthony Davis je brz i okretan F-C koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(36, 'Christian Braun', 'Denver Nuggets', 'G', 198, 100, 'Christian Braun je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(37, 'Curtis Jones', 'Denver Nuggets', 'G', 190, 88, 'Curtis Jones je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(38, 'Julian Strawther', 'Denver Nuggets', 'G', 198, 93, 'Julian Strawther je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(39, 'Hunter Tyson', 'Denver Nuggets', 'F', 203, 98, 'Hunter Tyson briljira kao F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(40, 'Tamar Bates', 'Denver Nuggets', 'G', 193, 88, 'Tamar Bates je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(41, 'Gary Payton II', 'Golden State Warriors', 'G', 188, 88, 'Gary Payton II je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(42, 'Jonathan Kuminga', 'Golden State Warriors', 'F', 201, 102, 'Jonathan Kuminga briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(43, 'Brandin Podziemski', 'Golden State Warriors', 'G', 193, 93, 'Brandin Podziemski je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(44, 'Will Richard', 'Golden State Warriors', 'G', 190, 93, 'Will Richard briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(45, 'Moses Moody', 'Golden State Warriors', 'G', 196, 96, 'Moses Moody je G poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(46, 'Aaron Holiday', 'Houston Rockets', 'G', 183, 84, 'Aaron Holiday je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(47, 'Amen Thompson', 'Houston Rockets', 'G-F', 201, 91, 'Amen Thompson briljira kao G-F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(48, 'Dorian Finney-Smith', 'Houston Rockets', 'F', 201, 100, 'Dorian Finney-Smith je F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(49, 'JD Davison', 'Houston Rockets', 'G', 185, 88, 'JD Davison je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(50, 'Fred VanVleet', 'Houston Rockets', 'G', 183, 89, 'Fred VanVleet je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(51, 'Bradley Beal', 'Los Angeles Clippers', 'G', 193, 94, 'Bradley Beal je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(52, 'James Harden', 'Los Angeles Clippers', 'G', 196, 100, 'James Harden je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(53, 'Kawhi Leonard', 'Los Angeles Clippers', 'F', 198, 102, 'Kawhi Leonard je snažan F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(54, 'Chris Paul', 'Los Angeles Clippers', 'G', 183, 79, 'Chris Paul briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(55, 'Kobe Sanders', 'Los Angeles Clippers', 'G', 203, 94, 'Kobe Sanders je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(56, 'Simone Fontecchio', 'Miami Heat', 'F', 201, 95, 'Simone Fontecchio briljira kao F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(57, 'Terry Rozier', 'Miami Heat', 'G', 185, 86, 'Terry Rozier je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(58, 'Nikola Jović', 'Miami Heat', 'F', 208, 93, 'Nikola Jović je talentirani F poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(59, 'Kel\'el Ware', 'Miami Heat', 'C', 213, 104, 'Kel\'el Ware je C poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(60, 'Pelle Larsson', 'Miami Heat', 'G', 196, 98, 'Pelle Larsson je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(61, 'Jericho Sims', 'Milwaukee Bucks', 'C', 208, 113, 'Jericho Sims je C koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(62, 'Myles Turner', 'Milwaukee Bucks', 'C-F', 211, 113, 'Myles Turner je C-F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(63, 'Gary Trent Jr.', 'Milwaukee Bucks', 'G', 196, 93, 'Gary Trent Jr. je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(64, 'Kevin Porter Jr.', 'Milwaukee Bucks', 'G-F', 196, 92, 'Kevin Porter Jr. je brz i okretan G-F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(65, 'Bobby Portis', 'Milwaukee Bucks', 'F', 206, 113, 'Bobby Portis je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(66, 'Donte DiVincenzo', 'Minnesota Timberwolves', 'G', 193, 92, 'Donte DiVincenzo je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(67, 'Terrence Shannon Jr.', 'Minnesota Timberwolves', 'G-F', 198, 98, 'Terrence Shannon Jr. je G-F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(68, 'Jaden McDaniels', 'Minnesota Timberwolves', 'F', 206, 84, 'Jaden McDaniels briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(69, 'Rob Dillingham', 'Minnesota Timberwolves', 'G', 188, 79, 'Rob Dillingham je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(70, 'Anthony Edwards', 'Minnesota Timberwolves', 'G', 193, 102, 'Anthony Edwards je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(71, 'Ziaire Williams', 'Brooklyn Nets', 'F', 206, 84, 'Ziaire Williams je F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(72, 'Danny Wolf', 'Brooklyn Nets', 'F', 211, 113, 'Danny Wolf je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(73, 'Drake Powell', 'Brooklyn Nets', 'G-F', 196, 88, 'Drake Powell je brz i okretan G-F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(74, 'Haywood Highsmith', 'Brooklyn Nets', 'F', 196, 100, 'Haywood Highsmith je F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(75, 'Egor Dëmin', 'Brooklyn Nets', 'G', 203, 91, 'Egor Dëmin je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(76, 'Jordan Clarkson', 'New York Knicks', 'G', 196, 88, 'Jordan Clarkson je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(77, 'Miles McBride', 'New York Knicks', 'G', 188, 88, 'Miles McBride je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(78, 'Josh Hart', 'New York Knicks', 'G', 196, 98, 'Josh Hart briljira kao G svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(79, 'Pacôme Dadiet', 'New York Knicks', 'F', 206, 95, 'Pacôme Dadiet briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(80, 'OG Anunoby', 'New York Knicks', 'F-G', 201, 109, 'OG Anunoby je snažan F-G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(81, 'Anthony Black', 'Orlando Magic', 'G', 201, 91, 'Anthony Black briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(82, 'Jonathan Isaac', 'Orlando Magic', 'F', 208, 104, 'Jonathan Isaac je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(83, 'Tyus Jones', 'Orlando Magic', 'G', 183, 89, 'Tyus Jones je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(84, 'Desmond Bane', 'Orlando Magic', 'G', 198, 98, 'Desmond Bane je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(85, 'Jalen Suggs', 'Orlando Magic', 'G', 196, 93, 'Jalen Suggs je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(86, 'Tyrese Haliburton', 'Indiana Pacers', 'G', 196, 84, 'Tyrese Haliburton je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(87, 'Bennedict Mathurin', 'Indiana Pacers', 'G-F', 196, 95, 'Bennedict Mathurin je brz i okretan G-F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(88, 'Obi Toppin', 'Indiana Pacers', 'F', 206, 100, 'Obi Toppin briljira kao F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(89, 'Andrew Nembhard', 'Indiana Pacers', 'G-F', 193, 87, 'Andrew Nembhard je G-F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(90, 'Taelon Peter', 'Indiana Pacers', 'G', 190, 84, 'Taelon Peter je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(91, 'Tyrese Maxey', 'Philadelphia 76ers', 'G', 188, 91, 'Tyrese Maxey je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(92, 'Andre Drummond', 'Philadelphia 76ers', 'C', 211, 127, 'Andre Drummond je C poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(93, 'Quentin Grimes', 'Philadelphia 76ers', 'G', 193, 95, 'Quentin Grimes je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(94, 'Kyle Lowry', 'Philadelphia 76ers', 'G', 183, 89, 'Kyle Lowry briljira kao G svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(95, 'Paul George', 'Philadelphia 76ers', 'F', 203, 100, 'Paul George je F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(96, 'Royce O\'Neale', 'Phoenix Suns', 'F', 198, 103, 'Royce O\'Neale je izvrsni F s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(97, 'Ryan Dunn', 'Phoenix Suns', 'F', 201, 98, 'Ryan Dunn je snažan F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(98, 'Devin Booker', 'Phoenix Suns', 'G', 196, 93, 'Devin Booker je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(99, 'Nick Richards', 'Phoenix Suns', 'C', 211, 111, 'Nick Richards je C poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(100, 'Dillon Brooks', 'Phoenix Suns', 'G-F', 201, 102, 'Dillon Brooks je brz i okretan G-F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(101, 'Damian Lillard', 'Portland Trail Blazers', 'G', 188, 91, 'Damian Lillard je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(102, 'Scoot Henderson', 'Portland Trail Blazers', 'G', 190, 94, 'Scoot Henderson briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(103, 'Blake Wesley', 'Portland Trail Blazers', 'G', 193, 86, 'Blake Wesley je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(104, 'Caleb Love', 'Portland Trail Blazers', 'G', 190, 96, 'Caleb Love je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(105, 'Matisse Thybulle', 'Portland Trail Blazers', 'G-F', 196, 92, 'Matisse Thybulle je snažan G-F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(106, 'Malik Monk', 'Sacramento Kings', 'G', 190, 91, 'Malik Monk je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(107, 'Nique Clifford', 'Sacramento Kings', 'G', 196, 79, 'Nique Clifford briljira kao G svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(108, 'Doug McDermott', 'Sacramento Kings', 'F', 201, 102, 'Doug McDermott je F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(109, 'Zach LaVine', 'Sacramento Kings', 'G', 196, 91, 'Zach LaVine briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(110, 'Precious Achiuwa', 'Sacramento Kings', 'F', 203, 110, 'Precious Achiuwa je snažan F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(111, 'Jordan McLaughlin', 'San Antonio Spurs', 'G', 180, 84, 'Jordan McLaughlin je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(112, 'Victor Wembanyama', 'San Antonio Spurs', 'F-C', 224, 107, 'Victor Wembanyama briljira kao F-C te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(113, 'Dylan Harper', 'San Antonio Spurs', 'G', 196, 98, 'Dylan Harper je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(114, 'Keldon Johnson', 'San Antonio Spurs', 'F-G', 198, 100, 'Keldon Johnson je snažan F-G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(115, 'De\'Aaron Fox', 'San Antonio Spurs', 'G', 190, 84, 'De\'Aaron Fox je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(116, 'Shai Gilgeous-Alexander', 'Oklahoma City Thunder', 'G', 198, 88, 'Shai Gilgeous-Alexander je snažan G poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(117, 'Chris Youngblood', 'Oklahoma City Thunder', 'G', 193, 0, 'Chris Youngblood je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(118, 'Luguentz Dort', 'Oklahoma City Thunder', 'G', 193, 100, 'Luguentz Dort briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(119, 'Jaylin Williams', 'Oklahoma City Thunder', 'F', 206, 109, 'Jaylin Williams je talentirani F poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(120, 'Chet Holmgren', 'Oklahoma City Thunder', 'C-F', 216, 94, 'Chet Holmgren je snažan C-F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(121, 'A.J. Lawson', 'Toronto Raptors', 'G', 198, 81, 'A.J. Lawson je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(122, 'Gradey Dick', 'Toronto Raptors', 'G-F', 201, 91, 'Gradey Dick je snažan G-F poznat po obrani i skokovima.', '2025-12-12 20:28:14'),
(123, 'Jonathan Mogbo', 'Toronto Raptors', 'F', 206, 102, 'Jonathan Mogbo je izvrsni F s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(124, 'Brandon Ingram', 'Toronto Raptors', 'F', 203, 86, 'Brandon Ingram je talentirani F s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(125, 'Scottie Barnes', 'Toronto Raptors', 'F-G', 203, 108, 'Scottie Barnes je izvrsni F-G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(126, 'Taylor Hendricks', 'Utah Jazz', 'F', 206, 98, 'Taylor Hendricks je F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(127, 'Kyle Anderson', 'Utah Jazz', 'F-G', 203, 104, 'Kyle Anderson je izvrsni F-G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(128, 'Keyonte George', 'Utah Jazz', 'G', 193, 84, 'Keyonte George je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(129, 'Cody Williams', 'Utah Jazz', 'F', 203, 86, 'Cody Williams briljira kao F svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(130, 'Isaiah Collier', 'Utah Jazz', 'G', 193, 95, 'Isaiah Collier je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(131, 'Jahmai Mashack', 'Memphis Grizzlies', 'G', 193, 92, 'Jahmai Mashack briljira kao G svojim šutem i preciznošću dodavanja.', '2025-12-12 20:28:14'),
(132, 'Jaylen Wells', 'Memphis Grizzlies', 'F', 201, 0, 'Jaylen Wells briljira kao F te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(133, 'Scotty Pippen Jr.', 'Memphis Grizzlies', 'G', 188, 77, 'Scotty Pippen Jr. je izvrsni G s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(134, 'Ty Jerome', 'Memphis Grizzlies', 'G-F', 196, 88, 'Ty Jerome je G-F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(135, 'Kentavious Caldwell-Pope', 'Memphis Grizzlies', 'G', 196, 93, 'Kentavious Caldwell-Pope je brz i okretan G koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(136, 'Bilal Coulibaly', 'Washington Wizards', 'G', 201, 88, 'Bilal Coulibaly je talentirani G poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(137, 'Tristan Vukcevic', 'Washington Wizards', 'F', 213, 100, 'Tristan Vukcevic je talentirani F poznat po svestranosti i doprinosu timu.', '2025-12-12 20:28:14'),
(138, 'Cam Whitmore', 'Washington Wizards', 'F', 198, 104, 'Cam Whitmore je F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(139, 'CJ McCollum', 'Washington Wizards', 'G', 190, 86, 'CJ McCollum briljira kao G te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(140, 'AJ Johnson', 'Washington Wizards', 'G', 196, 73, 'AJ Johnson je G poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(141, 'Jalen Duren', 'Detroit Pistons', 'C', 208, 113, 'Jalen Duren briljira kao C te doprinosi timu energijom.', '2025-12-12 20:28:14'),
(142, 'Cade Cunningham', 'Detroit Pistons', 'G', 198, 100, 'Cade Cunningham je G koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14'),
(143, 'Isaac Jones', 'Detroit Pistons', 'F', 203, 111, 'Isaac Jones je F koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(144, 'Ronald Holland II', 'Detroit Pistons', 'F', 203, 93, 'Ronald Holland II je brz i okretan F koji često predvodi protunapade.', '2025-12-12 20:28:14'),
(145, 'Paul Reed', 'Detroit Pistons', 'F', 206, 95, 'Paul Reed je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(146, 'Miles Bridges', 'Charlotte Hornets', 'F', 201, 102, 'Miles Bridges je F poznat po izdržljivosti i odlučnosti na terenu.', '2025-12-12 20:28:14'),
(147, 'LaMelo Ball', 'Charlotte Hornets', 'G', 201, 82, 'LaMelo Ball je G koji svojim prisustvom mijenja dinamiku igre.', '2025-12-12 20:28:14'),
(148, 'Grant Williams', 'Charlotte Hornets', 'F', 201, 107, 'Grant Williams je izvrsni F s odličnom preciznošću šuta.', '2025-12-12 20:28:14'),
(149, 'Sion James', 'Charlotte Hornets', 'G', 196, 100, 'Sion James je talentirani G s impresivnim atletskim sposobnostima.', '2025-12-12 20:28:14'),
(150, 'Kon Knueppel', 'Charlotte Hornets', 'G-F', 198, 98, 'Kon Knueppel je G-F koji je poznat po kreativnoj igri i vođenju napada.', '2025-12-12 20:28:14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `email`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$/RgIunHprneQV2wUQDw9DOtcBIaK73vTIaiPEj3pLc20qm2ZRFa/u', 'admin@example.com', 'admin', '2025-12-05 22:13:32'),
(2, 'user', '$2y$10$eXeAEx6Cub1nhDG86PKa7u2ov66cAIz7dEq9LZiEbH4zD0Zbs3FOa', 'user@example.com', 'user', '2025-12-05 22:13:32'),
(3, 'dale', '$2y$10$NcUFdATRS3OgvndLtPR2SOU0g3ANFJmCwpVD7.jG95ezAC3qTXYge', 'dale@gmail.com', 'user', '2025-12-05 22:32:54');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `players`
--
ALTER TABLE `players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
