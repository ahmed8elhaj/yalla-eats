CREATE DATABASE yalla_eats;
CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_gerant VARCHAR(100) NOT NULL,
    typecuisine VARCHAR(20) NOT NULL CHECK (
        typecuisine IN (
            'marocaine',
            'italienne',
            'streetfood',
            'healthy',
            'dessert'
        )
    ),
    ouvert BOOLEAN NOT NULL DEFAULT TRUE,
    date_inscription DATE DEFAULT CURRENT_DATE
);
CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    categorie VARCHAR(100) NOT NULL,
    prix NUMERIC(10, 2) NOT NULL CHECK (prix > 0),
    temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
    calories INT,
    nombre_commandes INT DEFAULT 0 CHECK (nombre_commandes >= 0),
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL,
    CONSTRAINT fk_id_restaurants FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
);