--Lire
SELECT * FROM plats;
SELECT nom, prix FROM plats;
SELECT nom, typecuisine FROM restaurants;
SELECT DISTINCT categorie FROM plats;

--Filtrer

SELECT * FROM plats WHERE categorie = 'Dessert';

SELECT * FROM plats WHERE restaurant_id = 2;

SELECT * FROM plats WHERE temps_preparation > 45;

SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

SELECT * FROM plats WHERE nom ILIKE '%poulet%';

SELECT * FROM plats WHERE categorie = 'Couscous' OR categorie = 'Tajine' OR categorie = 'Pastilla' ;

SELECT * FROM restaurants WHERE typecuisine = 'healthy' AND ouvert = FALSE;

--Trier et limiter

SELECT * FROM plats ORDER BY date_ajout ASC;

SELECT * FROM plats ORDER BY date_ajout DESC;

SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;

SELECT * FROM plats ORDER BY prix ASC LIMIT 3;

SELECT * FROM plats ORDER BY categorie;

SELECT * FROM plats ORDER BY nom;

SELECT * FROM plats ORDER BY id DESC LIMIT 10;