/* --------------------------------
Request number 1, this request get 
the focaccia list ordered by ascendant name.
Expected result : "Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne,
Mozaccia, Paysanne, Raclaccia, Tradizione"
-------------------------------- */
SELECT nom FROM focaccia ORDER BY nom; 
/* This request can be write like that too :
SELECT nom FROM focaccia ORDER BY nom ASC;
--------------------------------
Request Result:
127.0.0.1/tifosi/focaccia/		http://localhost/phpmyadmin/index.php?route=/table/sql&db=tifosi&table=focaccia

   Affichage des lignes 0 -  7 (total de 8, traitement en 0,0002 seconde(s).) [nom: TRADIZIONE... - AMÉRICAINE...]


SELECT nom FROM focaccia ORDER BY nom DESC;


nom   	
Tradizione	
Raclaccia	
Paysanne	
Mozaccia	
Hawaienne	
Gorgonzollaccia	
Emmentalaccia	
Américaine	
-------------------------------- */

/* --------------------------------
Request number 2, this request get 
the count of the ingredients.
Expected result : "25"
-------------------------------- */
SELECT COUNT(nom) FROM ingredient;
/* --------------------------------
Request result:
127.0.0.1/tifosi/ingredient/		http://localhost/phpmyadmin/index.php?route=/table/sql&db=tifosi&table=focaccia
La requête SQL a été exécutée avec succès.

SELECT COUNT(nom) FROM ingredient;



25	
-------------------------------- */

/* --------------------------------
Request number 3, this request get 
the average price of the focaccia.
Expected result : "10,375"
-------------------------------- */
SELECT AVG(prix) FROM focaccia;
/* --------------------------------
Request result: 
127.0.0.1/tifosi/focaccia/		http://localhost/phpmyadmin/index.php?route=/table/sql&db=tifosi&table=focaccia

   Affichage des lignes 0 -  0 (total de 1, traitement en 0,0005 seconde(s).)


SELECT AVG(prix) FROM focaccia;



10.375000	

The difference between the exc
-------------------------------- */

/* --------------------------------
Request number 4, this request get 
the list of the drink and brand name for each drink.
The result will be ordered by dink's name.
Expected result : 

Capri-sun                   Coca-cola
Coca-cola original          Coca-cola
Coca-cola zéro              Coca-cola
Eau de source               Cristalline
Fanta citron                Coca-cola
Fanta orange                Coca-cola
Lipton Peach                Pepsico
Lipton zéro citron          Pepsico
Monster energy ultra blue   Monster
Monster energy ultra gold   Monster
Pepsi                       Pepsico
Pepsi Max Zéro              Pepsico

-------------------------------- */
SELECT b.nom, m.nom
FROM boisson AS b
JOIN marque AS m ON b.marque_id_marque = m.id_marque
ORDER BY b.nom;
/* --------------------------------
Request result: 
127.0.0.1/tifosi/boisson/		http://localhost/phpmyadmin/index.php?route=/table/sql&db=tifosi&table=boisson

   Affichage des lignes 0 - 11 (total de 12, traitement en 0,0004 seconde(s).) [nom: CAPRI-SUN... - PEPSI MAX ZÉRO...]


SELECT b.nom, m.nom
FROM boisson AS b
JOIN marque AS m ON b.marque_id_marque = m.id_marque
ORDER BY b.nom;


nom   	nom	
Capri-sun	Coca-cola
	
Coca-cola original	Coca-cola
	
Coca-cola zéro	Coca-cola
	
Eau de source 	Cristalline
	
Fanta citron	Coca-cola
	
Fanta orange	Coca-cola
	
Lipton Peach	Pepsico
	
Lipton zéro citron	Pepsico
	
Monster energy ultra blue	Monster
	
Monster energy ultra gold	Monster
	
Pepsi	Pepsico
	
Pepsi Max Zéro	Pepsico
	
-------------------------------- */

/* --------------------------------
Request number 5, this request get 
the ingredients list for the focaccia "Raclaccia".
Expected result : "Base tomate, raclette, cresson, ail, champignon, parmesan, poivre"
-------------------------------- */
CREATE TEMPORARY TABLE temp_focaccia(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ingredient INT
);
INSERT INTO temp_focaccia(id_ingredient) SELECT ingredient_id_ingredient FROM comprend 
WHERE focaccia_id_focaccia = 3; 
SELECT nom FROM ingredient AS i
JOIN temp_focaccia AS temp
WHERE i.id_ingredient = temp.id_ingredient;
/* --------------------------------
 Request result:
 127.0.0.1/tifosi/ingredient/		http://localhost/phpmyadmin/index.php?route=/table/sql&db=tifosi&table=ingredient

 MySQL a retourné un résultat vide (c'est à dire aucune ligne). (traitement en 0,0003 seconde(s).)



 7 lignes insérées.  Identifiant de la ligne insérée : 7 (traitement en 0,0003 seconde(s).)



 Affichage des lignes 0 -  6 (total de 7, traitement en 0,0003 seconde(s).)


 CREATE TEMPORARY TABLE temp_focaccia(
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_ingredient INT
);


INSERT INTO temp_focaccia(id_ingredient) SELECT ingredient_id_ingredient FROM comprend 
WHERE focaccia_id_focaccia = 3;


SELECT nom FROM ingredient AS i
JOIN temp_focaccia AS temp
WHERE i.id_ingredient = temp.id_ingredient;


nom	
Ail	
Base Tomate	
Champignon	
Cresson	
Parmesan	
Poivre	
Raclette	
-------------------------------- */

/* --------------------------------
Request number 6, this request get 
the name of the focaccia and for each the count of the ingredients.
Expected result : 

Mozaccia        10
Gorgonzollaccia 8
Raclaccia       7
Emmentalaccia   7
Tradizione      9
Hawaienne       9
Américaine      8
Paysanne        12

-------------------------------- */
CREATE TEMPORARY TABLE ingredient_count
(
    id_focaccia INT,
    nom_focaccia VARCHAR(50),
    ingredient_count INT
 );

INSERT INTO ingredient_count(id_focaccia, ingredient_count) SELECT c.focaccia_id_focaccia, COUNT(*) AS total_ingredients
FROM comprend c
GROUP BY c.focaccia_id_focaccia;

UPDATE ingredient_count 
JOIN focaccia
SET nom_focaccia = focaccia.nom
WHERE ingredient_count.id_focaccia = focaccia.id_focaccia;

SELECT nom_focaccia, ingredient_count FROM ingredient_count;
/* --------------------------------
 Request result:
 127.0.0.1/tifosi/ingredient_count/		http://localhost/phpmyadmin/index.php?route=/database/sql&db=tifosi

   MySQL a retourné un résultat vide (c'est à dire aucune ligne). (traitement en 0,0003 seconde(s).)



   8 lignes insérées. (traitement en 0,0003 seconde(s).)



   8 lignes affectées. (traitement en 0,0003 seconde(s).)



   Affichage des lignes 0 -  7 (total de 8, traitement en 0,0002 seconde(s).)


CREATE TEMPORARY TABLE ingredient_count
(
    id_focaccia INT,
    nom_focaccia VARCHAR(50),
    ingredient_count INT
 );


INSERT INTO ingredient_count(id_focaccia, ingredient_count) SELECT c.focaccia_id_focaccia, COUNT(*) AS total_ingredients
FROM comprend c
GROUP BY c.focaccia_id_focaccia;


UPDATE ingredient_count 
JOIN focaccia
SET nom_focaccia = focaccia.nom
WHERE ingredient_count.id_focaccia = focaccia.id_focaccia;


SELECT nom_focaccia, ingredient_count FROM ingredient_count;


nom_focaccia	ingredient_count	
Mozaccia	10	
Gorgonzollaccia	8	
Raclaccia	7	
Emmentalaccia	7	
Tradizione	9	
Hawaienne	9	
Américaine	8	
Paysanne	12	
-------------------------------- */

/* --------------------------------
Request number 7, this request get 
the name of the focaccia who contain the most ingredients.
Expected result : "Paysanne"
-------------------------------- */
CREATE TEMPORARY TABLE ingredient_count
(
    id_focaccia INT,
    nom_focaccia VARCHAR(50),
    ingredient_count INT
 );

INSERT INTO ingredient_count(id_focaccia, ingredient_count) SELECT c.focaccia_id_focaccia, COUNT(*) AS total_ingredients
FROM comprend c
GROUP BY c.focaccia_id_focaccia;

UPDATE ingredient_count 
JOIN focaccia
SET nom_focaccia = focaccia.nom
WHERE ingredient_count.id_focaccia = focaccia.id_focaccia;

SELECT nom_focaccia FROM ingredient_count
WHERE ingredient_count = (SELECT MAX(ingredient_count) FROM ingredient_count);
/* --------------------------------
 Request result:
 127.0.0.1/tifosi/ingredient_count/		http://localhost/phpmyadmin/index.php?route=/database/sql&db=tifosi

   MySQL a retourné un résultat vide (c'est à dire aucune ligne). (traitement en 0,0003 seconde(s).)



   8 lignes insérées. (traitement en 0,0002 seconde(s).)



   8 lignes affectées. (traitement en 0,0002 seconde(s).)



   Affichage des lignes 0 -  0 (total de 1, traitement en 0,0003 seconde(s).)


CREATE TEMPORARY TABLE ingredient_count
(
    id_focaccia INT,
    nom_focaccia VARCHAR(50),
    ingredient_count INT
 );


INSERT INTO ingredient_count(id_focaccia, ingredient_count) SELECT c.focaccia_id_focaccia, COUNT(*) AS total_ingredients
FROM comprend c
GROUP BY c.focaccia_id_focaccia;


UPDATE ingredient_count 
JOIN focaccia
SET nom_focaccia = focaccia.nom
WHERE ingredient_count.id_focaccia = focaccia.id_focaccia;


SELECT nom_focaccia FROM ingredient_count
WHERE ingredient_count = (SELECT MAX(ingredient_count) FROM ingredient_count);



Paysanne	
-------------------------------- */

/* --------------------------------
Request number 8, this request get 
the name of the focaccia who contain garlic.
Expected result : "Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne"
-------------------------------- */
SELECT nom FROM focaccia
JOIN comprend AS c
WHERE c.ingredient_id_ingredient = 1 AND focaccia.id_focaccia = C.focaccia_id_focaccia;
/* --------------------------------
 Request result:
 127.0.0.1/tifosi/focaccia/		http://localhost/phpmyadmin/index.php?route=/database/sql&db=tifosi

   Affichage des lignes 0 -  3 (total de 4, traitement en 0,0017 seconde(s).)


SELECT nom FROM focaccia
JOIN comprend AS c
WHERE c.ingredient_id_ingredient = 1 AND focaccia.id_focaccia = C.focaccia_id_focaccia;


nom	
Mozaccia	
Gorgonzollaccia	
Raclaccia	
Paysanne	
-------------------------------- */

/* --------------------------------
Request number 9, this request get 
the name of the unused ingredients.
Expected result : "Salami, Tomate cerise"
-------------------------------- */
SELECT i.nom FROM ingredient AS i
WHERE i.id_ingredient NOT IN (SELECT ingredient_id_ingredient FROM comprend);
/* --------------------------------
 Request result:
127.0.0.1/tifosi/ingredient/		http://localhost/phpmyadmin/index.php?route=/database/sql&db=tifosi

   Affichage des lignes 0 -  1 (total de 2, traitement en 0,0006 seconde(s).)


SELECT i.nom FROM ingredient AS i
WHERE i.id_ingredient NOT IN (SELECT ingredient_id_ingredient FROM comprend);


nom	
Salami	
Tomate cerise	
-------------------------------- */

/* --------------------------------
Request number 10, this request get 
the name of the focaccia who not contain mushrooms.
Expected result : "Américaine, Hawaienne"
-------------------------------- */
SELECT f.nom
FROM focaccia f
WHERE NOT EXISTS (
    SELECT 1
    FROM comprend c
    WHERE c.focaccia_id_focaccia = f.id_focaccia
      AND c.ingredient_id_ingredient = 7
);
/* --------------------------------
 Request result:
 127.0.0.1/tifosi/focaccia/		http://localhost/phpmyadmin/index.php?route=/database/sql&db=tifosi

   Affichage des lignes 0 -  1 (total de 2, traitement en 0,0011 seconde(s).)


SELECT f.nom
FROM focaccia f
WHERE NOT EXISTS (
    SELECT 1
    FROM comprend c
    WHERE c.focaccia_id_focaccia = f.id_focaccia
      AND c.ingredient_id_ingredient = 7
);


nom	
Hawaienne	
Américaine	
-------------------------------- */