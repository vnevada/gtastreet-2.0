INSERT INTO `addon_account` (name, label, shared) VALUES
	('society_polarice', 'polarice', 1)
;

INSERT INTO `addon_inventory` (name, label, shared) VALUES
	('society_polarice', 'polarice', 1)
;

INSERT INTO `datastore` (name, label, shared) VALUES
	('society_polarice', 'polarice', 1)
;

INSERT INTO `jobs` (name, label) VALUES
	('polarice', 'Polar Ice Shop')
;

INSERT INTO `job_grades` (job_name, grade, name, label, salary, skin_male, skin_female) VALUES
	('polarice',0,'recruit','Recruit',120,'{}','{}'),
	('polarice',1,'novice','Novice',240,'{}','{}'),
	('polarice',2,'experienced','Experienced',360,'{}','{}'),
	('polarice',3,'advanced',"Advanced",480,'{}','{}'),
	('polarice',4,'manager',"Manager",480,'{}','{}'),
	('polarice',5,'boss','Boss',500,'{}','{}')
;