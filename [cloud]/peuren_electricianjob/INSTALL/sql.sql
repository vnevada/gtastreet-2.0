CREATE TABLE IF NOT EXISTS `electrician_players` (
    `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
    `identifier` text NOT NULL,
    `skills` text NOT NULL,
    `rank` text NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `identifier` (`identifier`) USING HASH
);