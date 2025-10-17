-- --------------------------------------------------------
-- Sunucu:                       127.0.0.1
-- Sunucu sürümü:                10.4.24-MariaDB - mariadb.org binary distribution
-- Sunucu İşletim Sistemi:       Win64
-- HeidiSQL Sürüm:               12.0.0.6468
-- --------------------------------------------------------




/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS
-- THE SYSTEM ALREADY RUNS SQL AUTOMATICALLY, NO NEED TO USE THIS


ALTER TABLE players
ADD frkn_fuelstation_control INT(11) NOT NULL DEFAULT 0;

-- tablo yapısı dökülüyor kibra-v3.frkn_fuel
CREATE TABLE IF NOT EXISTS `frkn_fuel` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(50) DEFAULT NULL,
  `fuel_name` varchar(50) NOT NULL,
  `desc` longtext NOT NULL,
  `img` longtext NOT NULL,
  `price` varchar(50) DEFAULT NULL,
  `ownership` int(11) DEFAULT 0,
  `rate` varchar(50) DEFAULT NULL,
  `owner_name` varchar(50) DEFAULT 'Furkan',
  `employees` longtext DEFAULT '[]',
  `gas_prop` longtext DEFAULT '[]',
  `gas_netID` int(11) DEFAULT 0,
  `gas_price` longtext DEFAULT '0',
  `gas_tanker` longtext DEFAULT '0',
  `gas_data` longtext DEFAULT '0',
  `gas_level` longtext DEFAULT '{"level":1,"xp":0}',
  `gas_safe_money` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=utf8mb4;

-- kibra-v3.frkn_fuel: ~27 rows (yaklaşık) tablosu için veriler indiriliyor
DELETE FROM `frkn_fuel`;
INSERT INTO `frkn_fuel` (`id`, `owner`, `fuel_name`, `desc`, `img`, `price`, `ownership`, `rate`, `owner_name`, `employees`, `gas_prop`, `gas_netID`, `gas_price`, `gas_tanker`, `gas_data`, `gas_level`, `gas_safe_money`) VALUES
	(1, 'Maze Arena', 'Gas Station 2', 'We\'re here to ensure your journeys are safe and comfortable. Offering your vehicles the high-quality fuel they need at the most competitive prices. Customer satisfaction and vehicle performance are our priorities. Just take the wheel and leave the rest to us', '../images/stationimg1.png', '15060', 1, '1.5', 'Frkn', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(2, 'Maze Arena', 'Gas Station 2', 'Every journey has a story, and a quality fuel is essential to tell that story best. Our station not only provides your vehicles with the ideal fuel but also welcomes you in a modern and comfortable atmosphere. We\'re here to make your journey even more enjoyable', '../images/stationimg1.png', '34560', 0, '2.5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(3, 'Maze Arena', 'Gas Station 3', 'Meeting your fuel needs is just a step away. Our station offers a variety of fuel types and quality fuel options, along with specialized care for your vehicles. When you stop by, you\'re not only filling up with fuel but also enjoying top-notch service', '../images/stationimg1.png', '25250', 0, '2.2', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(4, 'Maze Arena', 'Gas Station 4', ' you\'re looking to make your journeys more economical and efficient, we\'re waiting for you at our station. With suitable fuel options for your vehicles and specially designed fuel tanks, you can enhance your performance and save on fuel. Safe travels', '../images/stationimg1.png', '34555', 0, '2.8', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(5, 'Maze Arena', 'Gas Station 5', 'Every journey is an experience, and a quality fuel enhances that experience. Our station provides your vehicles with the best fuel while offering you a comfortable rest stop. We\'re here to make your journeys safer and more enjoyable', '../images/stationimg1.png', '45620', 0, '3.5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(6, 'Maze Arena', 'Gas Station 6', 'For longer and more enjoyable journeys, our station awaits. We provide the energy your vehicles need with our quality fuel options and modern facilities. Join us to make your journeys more comfortable and efficient', '../images/stationimg1.png', '21950', 0, '2.5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(7, 'Maze Arena', 'Gas Station 7', 'We\'re here with you at every stage of your journey. Alongside offering the most suitable fuel for your vehicles, our station provides you with a comfortable resting area. With our top-notch service, we\'re making your journeys smoother and more enjoyable.', '../images/stationimg1.png', '28020', 0, '2.4', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(8, 'Maze Arena', 'Gas Station 8', 'Providing the energy your vehicles need is our job. At our station, we offer different fuel types and quality options tailored to your vehicles. Just visit our station, and leave the rest to us', '../images/stationimg1.png', '45975', 0, '3.7', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(9, 'Maze Arena', 'Gas Station 9', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '65750', 1, '4.6', 'FURKAN', '[]', '[]', 76, '{"nitro":155,"basic":15,"":5,"premium":45,"electric":35}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(10, 'Maze Arena', 'Gas Station 10', 'We\'re here to make your journeys special and enjoyable. Our station offers various fuel types and high-quality fuel to provide the best care for your vehicles. Let\'s meet at our station to make your journeys more comfortable and safer.', '../images/stationimg1.png', '84250', 0, '5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(11, 'Maze Arena', 'Gas Station 11', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '65420', 0, '4.7', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(12, 'Maze Arena', 'Gas Station 12', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '75400', 0, '4.8', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(13, 'Maze Arena', 'Gas Station 13', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '32500', 0, '3.6', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(14, 'Maze Arena', 'Gas Station 14', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '78500', 0, '4.9', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(15, 'Maze Arena', 'Gas Station 15', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '34000', 0, '3.4', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(16, 'Maze Arena', 'Gas Station 16', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '67000', 0, '4.7', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(17, 'Maze Arena', 'Gas Station 17', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '76500', 0, '4.9', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(18, 'Maze Arena', 'Gas Station 18', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '98500', 0, '5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(19, 'Maze Arena', 'Gas Station 19', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '45000', 0, '4.2', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(20, 'Maze Arena', 'Gas Station 20', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '23550', 0, '2.1', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(21, 'Maze Arena', 'Gas Station 21\r\n', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '41255', 0, '3.2', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(22, 'Maze Arena', 'Gas Station 22', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '45500', 0, '3.3', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(23, 'Maze Arena', 'Gas Station 23', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '65500', 0, '3.7', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(24, 'Maze Arena', 'Gas Station 24', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '45000', 0, '3.4', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(25, 'Maze Arena', 'Gas Station 25', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '23500', 0, '2.8', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(26, 'Maze Arena', 'Gas Station 26', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '47000', 0, '3.5', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0),
	(27, 'Maze Arena', 'Gas Station 27', 'Your vehicles\' peak performance is our goal. Our station has specially designed fuel options and a modern facility to provide the care your vehicles need. Just set out on your journey and leave the rest to us.', '../images/stationimg1.png', '53500', 0, '3.9', 'There\'s no owner here', '[]', '[]', 85, '{"premium":12,"nitro":8,"basic":5,"electric":15}', '{"premium":100,"nitro":"100","basic":100,"electric":100}', '0', '{"level":1,"xp":0}', 0);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;

