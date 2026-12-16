INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Dar Tajine', 'Hamza', 'marocaine', TRUE);
INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Bella Pizza', 'Youssef', 'italienne', TRUE);
INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Burger House','Amine', 'streetfood', FALSE);
INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Green Food', 'Sara', 'healthy', TRUE);
INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Sweet Palace', 'Salma', 'dessert', TRUE);
INSERT INTO restaurants (nom, pseudo_gerant, typecuisine, ouvert)
VALUES ('Salade', 'Salma', 'healthy', FALSE);

SELECT * FROM restaurants;

INSERT INTO plats (
    nom, categorie, prix, temps_preparation, calories, nombre_commandes, date_ajout, restaurant_id
)
VALUES

    ('Tajine Poulet', 'Tajine', 45.00, 30, 550, 12, '2026-10-05', 1),
    ('Tajine Agneau', 'Tajine', 75.00, 45, 780, 25, '2026-10-15', 1),
    ('Couscous Royal', 'Couscous', 65.00, 50, 850, 30, '2026-11-01', 1),
    ('Pastilla Poulet', 'Pastilla', 55.00, 35, 680, 18, '2026-11-12', 1),
    ('Couscous Legumes', 'Couscous', 35.00, 40, 420, 9, '2026-12-01', 1),

    ('Pizza Margherita', 'Pizza', 45.00, 20, 650, 45, '2026-10-08', 2),
    ('Pizza Quatre Fromages', 'Pizza', 70.00, 25, 850, 22, '2026-10-20', 2),
    ('Pizza Thon', 'Pizza', 55.00, 20, 720, 16, '2026-11-05', 2),
    ('Tiramisu', 'Dessert', 30.00, 10, 350, 8, '2026-11-18', 2),
    ('Jus Orange', 'Boisson', 15.00, 5, 110, 35, '2026-12-03', 2),


    ('Cheese Burger', 'Burger', 35.00, 15, 600, 50, '2026-10-10', 3),
    ('Double Burger', 'Burger', 60.00, 20, 950, 28, '2026-10-25', 3),
    ('Chicken Burger', 'Burger', 40.00, 15, 580, 19, '2026-11-08', 3),
    ('Burger Special', 'Burger', 85.00, 25, NULL, 0, '2026-11-20', 3),
    ('Milkshake Chocolat', 'Boisson', 25.00, 5, 400, 14, '2026-12-05', 3),


    ('Salade Cesar', 'Salade', 35.00, 10, 280, 15, '2026-10-12', 4),
    ('Salade Thon', 'Salade', 40.00, 12, 320, 10, '2026-10-28', 4),
    ('Salade Avocat', 'Salade', 50.00, 10, 380, 7, '2026-11-10', 4),
    ('Salade Fruits', 'Dessert', 20.00, 8, NULL, 0, '2026-11-25', 4),
    ('Smoothie Banane', 'Boisson', 25.00, 5, 210, 12, '2026-12-10', 4);