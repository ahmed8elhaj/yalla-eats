INSERT INTO plats (
    nom, categorie, prix, temps_preparation, restaurant_id
)
VALUES ('Tajine Atlas', 'Tajine', 60.00, 35, 1);

UPDATE plats SET nombre_commandes = nombre_commandes + 1 WHERE id = 1;

SELECT * FROM plats WHERE id = 1;

DELETE FROM plats WHERE id = 20;

SELECT * FROM plats WHERE id = 20;