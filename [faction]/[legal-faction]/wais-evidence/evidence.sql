CREATE TABLE IF NOT EXISTS `wais_evidence` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job` varchar(15) DEFAULT NULL,
  `evidence_id` varchar(15) DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `time` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
