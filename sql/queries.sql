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
