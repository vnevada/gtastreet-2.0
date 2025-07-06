ALTER TABLE players
    ADD COLUMN `skills` LONGTEXT,
    ADD COLUMN  `skillpoint` varchar(50) DEFAULT '0';