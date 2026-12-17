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

--Calculer

SELECT COUNT(*) FROM plats;

SELECT ROUND(AVG(prix), 2) AS prix_moyen FROM plats;

SELECT MIN(prix) AS prix_minimum, MAX(prix) AS prix_maximum FROM plats;

SELECT SUM(nombre_commandes) AS total_commandes FROM plats;

SELECT ROUND(SUM(temps_preparation) / 60.0,2) AS total_heures FROM plats;

SELECT COUNT(*) AS total_plats FROM plats WHERE restaurant_id = 1;

--Regrouper

SELECT categorie, COUNT(*) AS total_plats FROM plats GROUP BY categorie;

SELECT categorie, SUM(nombre_commandes) AS total_commandes FROM plats GROUP BY categorie ORDER BY total_commandes DESC;

SELECT categorie, COUNT(*) AS total_plats FROM plats GROUP BY categorie HAVING COUNT(*) >= 3;

SELECT restaurant_id, COUNT(*) AS total_plats FROM plats GROUP BY restaurant_id;

SELECT restaurant_id, COUNT(*) AS total_plats FROM plats WHERE nombre_commandes> 5;

SELECT restaurant_id, COUNT(*) AS total_plats FROM plats GROUP BY restaurant_id HAVING COUNT(*) >= 5;