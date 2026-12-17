SELECT plats.nom AS nom_plat,
    restaurants.nom AS nom_restaurant,
    restaurants.typecuisine
FROM plats
    INNER JOIN restaurants ON plats.restaurant_id = restaurants.id;

SELECT restaurants.nom,
       ROUND(AVG(plats.prix), 2) AS prix_moyen
FROM plats
INNER JOIN restaurants
ON plats.restaurant_id = restaurants.id
GROUP BY restaurants.id, restaurants.nom;

SELECT restaurants.nom FROM restaurants LEFT JOIN plats ON restaurants.id = plats.restaurant_id WHERE plats.id IS NULL;

SELECT restaurants.typecuisine, COUNT(plats.id) AS total_plats
FROM restaurants
LEFT JOIN plats
ON restaurants.id = plats.restaurant_id
GROUP BY restaurants.typecuisine;