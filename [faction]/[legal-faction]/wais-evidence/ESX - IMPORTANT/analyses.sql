CREATE TABLE IF NOT EXISTS `wais_analyses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `analyses_id` varchar(50) NOT NULL,
  `job` char(15) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
