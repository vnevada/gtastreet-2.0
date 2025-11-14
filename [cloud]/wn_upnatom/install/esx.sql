INSERT INTO `addon_account` (name, label, shared) VALUES
	('society_upnatom', 'upnatom', 1)
;

INSERT INTO `addon_inventory` (name, label, shared) VALUES
	('society_upnatom', 'upnatom', 1)
;

INSERT INTO `datastore` (name, label, shared) VALUES
	('society_upnatom', 'upnatom', 1)
;

INSERT INTO `jobs` (name, label) VALUES
	('upnatom', 'Up-N-Atom')
;

INSERT INTO `job_grades` (job_name, grade, name, label, salary, skin_male, skin_female) VALUES
	('upnatom',0,'recruit','Recruit',120,'{}','{}'),
	('upnatom',1,'novice','Novice',240,'{}','{}'),
	('upnatom',2,'experienced','Experienced',360,'{}','{}'),
	('upnatom',3,'advanced',"Advanced",480,'{}','{}'),
	('upnatom',4,'manager',"Manager",480,'{}','{}'),
	('upnatom',5,'boss','Boss',500,'{}','{}')
;