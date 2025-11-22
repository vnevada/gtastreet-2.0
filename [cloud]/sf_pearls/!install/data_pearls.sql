CREATE TABLE IF NOT EXISTS `pearls_drinks` (
    `machineid` varchar(100) NOT NULL,
    `machinetype` text DEFAULT NULL,
    `data` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `pearls_shop` (
    `id` int (11) unsigned NOT NULL AUTO_INCREMENT,
    `item` varchar(100) NOT NULL,
    `price` text DEFAULT NULL,
    `quantity` text DEFAULT NULL,
    PRIMARY KEY (`item`),
    KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `pearls_scenes` (
    `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
    `identifier` varchar(100) NOT NULL,
    `text` text DEFAULT NULL,
    `coords` text DEFAULT NULL,
    `color` text DEFAULT NULL,
    `distance` text DEFAULT NULL,
    `fontsize` text DEFAULT NULL,
    `fontstyle` text DEFAULT NULL,
    `expiretime` text DEFAULT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pearls_xp` (
    `identifier` varchar(100) NOT NULL,
    `fullname` text DEFAULT NULL,
    `xp` text DEFAULT NULL,
    PRIMARY KEY (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8; 

CREATE TABLE IF NOT EXISTS `pearls_employees` (
    `identifier` varchar(100) NOT NULL,
    `fullname` text DEFAULT NULL,
    `imagelink` text DEFAULT NULL,
    `gradelevel` text DEFAULT NULL,
    PRIMARY KEY (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `pearls_employees` (
    `zoneid` varchar(100) NOT NULL,
    `data` longtext DEFAULT NULL,
    PRIMARY KEY (`zoneid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `pearls_packages` (
    `id` int (11) unsigned NOT NULL AUTO_INCREMENT,
    `items` text DEFAULT NULL,
    KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `sf_society_funds` (
    `society` varchar(100) NOT NULL,
    `funds` text DEFAULT NULL,
    PRIMARY KEY (`society`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;