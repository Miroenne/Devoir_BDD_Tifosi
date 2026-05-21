-- Before extract the data, convert the .xlsx files into .csv UTF-8 or use the joined .csv files.
-- Then place them into a created folder "mysql_imports" placed directly in C:/ OR
-- Change the writed path at the "LOAD DATA INFILE" lines.
-- The below sql request have to be executed by phpmyadmin using MariaDB/MySQL.

-- -----------------------------------------------------
-- Select the data base
-- -----------------------------------------------------
USE tifosi; 

-- -----------------------------------------------------
-- Create a temporary table to insert ingredients and focaccia datas
-- -----------------------------------------------------
CREATE TEMPORARY TABLE IF NOT EXISTS temp_focaccia(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom_focaccia VARCHAR(50),
    prix DECIMAL(10,3),
    ingredients VARCHAR(255)
);

-- -----------------------------------------------------
-- Extract the focaccia datas from focaccia.csv file
-- Then insert the data into the temporary table "temp_focaccia"
-- -----------------------------------------------------
LOAD DATA INFILE 'C:/mysql_imports/focaccia.csv'
INTO TABLE temp_focaccia
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS; -- Ignore the firts row to not extract the column tags

-- -----------------------------------------------------
-- Select the focaccia datas (name and price) only to insert into table "focaccia"
-- -----------------------------------------------------
INSERT INTO focaccia(nom, prix) SELECT nom_focaccia, prix FROM temp_focaccia 
WHERE nom_focaccia <> "";

-- -----------------------------------------------------
-- Insert the ingredients list in the 'ingredient' table from the 'focaccia' table
-- -----------------------------------------------------
INSERT INTO ingredient(nom) SELECT TRIM(SUBSTRING_INDEX(ingredients, ':', 1)) FROM temp_focaccia WHERE id > 11;

-- -----------------------------------------------------
-- Create a temporary table "numbers" to create a loop and each ingredients of each focaccia
-- -----------------------------------------------------
CREATE TEMPORARY TABLE numbers (n INT PRIMARY KEY);
INSERT INTO numbers VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12);

-- -----------------------------------------------------
-- Insert into "comprend" table the ingredients and focaccia ids
-- -----------------------------------------------------
INSERT INTO comprend(focaccia_id_focaccia, ingredient_id_ingredient)
SELECT 
 temp.id AS focaccia_id_focaccia,
 i.id_ingredient AS ingredient_id_ingredient
 FROM temp_focaccia AS temp
 JOIN numbers
 ON numbers.n <= 1 + LENGTH(temp.ingredients)
 - LENGTH(REPLACE(temp.ingredients, ',',''))
 JOIN ingredient AS i
 ON LOWER(i.nom) = LOWER(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(TRIM(SUBSTRING_INDEX(temp.ingredients, ',', numbers.n)),',',-1),'(',1)));


-- -----------------------------------------------------
-- Create a temporary table to separate the ingredients name and quantity
-- The two datas are used to create a reference between the ingredients and the quantity
-- in the quantity update of "comprend" table 
-- -----------------------------------------------------
CREATE TEMPORARY TABLE nom_quantite (
    nom VARCHAR(50),
	quantite VARCHAR(50)
);
INSERT INTO nom_quantite(nom, quantite) SELECT TRIM(SUBSTRING_INDEX(ingredients, ':', 1)), 
    TRIM(SUBSTRING_INDEX(ingredients, ':',-1)) FROM temp_focaccia WHERE id > 11;

-- -----------------------------------------------------
-- Update the "comprend" table with the ingredients quantity
-- -----------------------------------------------------
UPDATE comprend
JOIN ingredient AS i, nom_quantite
SET comprend.quantite = nom_quantite.quantite
WHERE comprend.ingredient_id_ingredient = i.id_ingredient AND i.nom = nom_quantite.nom;

-- -----------------------------------------------------
-- Update the quantity for some specific ingredients for two focaccia
-- -----------------------------------------------------
UPDATE comprend SET quantite = 80
WHERE focaccia_id_focaccia = 5 AND ingredient_id_ingredient = 7;
UPDATE comprend SET quantite = 10
WHERE focaccia_id_focaccia = 5 AND ingredient_id_ingredient = 16;
UPDATE comprend SET quantite = 10
WHERE focaccia_id_focaccia = 5 AND ingredient_id_ingredient = 17;
UPDATE comprend SET quantite = 40
WHERE focaccia_id_focaccia = 7 AND ingredient_id_ingredient = 21;

-- -----------------------------------------------------
-- Extract the brands datas from marque.csv file
-- Then insert the data into the table "marque"
-- -----------------------------------------------------
LOAD DATA INFILE 'C:/mysql_imports/marque.csv'
INTO TABLE marque
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS; -- Ignore the firts row to not extract the column tags

-- -----------------------------------------------------
-- Create a temporary table "temp_boisson".
-- This table will receive the brand_id to insert it into the defenitive table "boisson"
-- at the same time with the others datas
-- -----------------------------------------------------
CREATE TEMPORARY TABLE temp_boisson(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    id_brand INT,
    brand_name VARCHAR(50)
 );

-- -----------------------------------------------------
-- Extract the drinks datas from boisson.csv file
-- Then insert the data into the temporary table "temp_boisson"
-- -----------------------------------------------------
LOAD DATA INFILE 'C:/mysql_imports/boisson.csv'
INTO TABLE temp_boisson
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS; -- Ignore the firts row to not extract the column tags

-- -----------------------------------------------------
-- Adding the brand id to the temporary table "temp_boisson"
-- -----------------------------------------------------
UPDATE temp_boisson 
JOIN marque AS m
SET temp_boisson.id_brand = m.id_marque WHERE temp_boisson.brand_name = m.nom;

-- -----------------------------------------------------
-- Insert into the table "boisson" all the needed datas
-- -----------------------------------------------------
INSERT INTO boisson(nom, marque_id_marque) SELECT name, id_brand FROM temp_boisson;