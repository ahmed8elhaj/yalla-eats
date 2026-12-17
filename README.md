# Yalla Eats

## Présentation du projet

Yalla Eats est une application de livraison de repas permettant aux utilisateurs de choisir un restaurant et de consulter les plats proposés.

L'objectif de ce projet est de concevoir et de gérer une base de données relationnelle pour les restaurants et leurs plats.

## Technologies utilisées

- PostgreSQL
- Docker
- SQL
- psql
- Git et GitHub
- Draw.io

## Prérequis

- Docker installé et démarré.
- Docker Compose.
- Git.

## Installation et lancement

### 1. Cloner le projet

```bash
git clone <URL_DU_REPOSITORY>
cd Yalla-Eats
```

### 2. Démarrer PostgreSQL

```bash
docker compose up -d
```

### 3. Se connecter à PostgreSQL

```bash
docker exec -it postgres psql -U postgres
```

### 4. Créer la base de données

```sql
CREATE DATABASE yalla_eats;
```

### 5. Sélectionner la base de données

```sql
\c yalla_eats
```

### 6. Exécuter les fichiers SQL

Quitter psql avec `\q`, puis exécuter les commandes suivantes depuis le dossier du projet :

```bash
docker cp sql/. postgres:/tmp/sql
docker exec -it postgres psql -U postgres -d yalla_eats -f /tmp/sql/schema.sql
docker exec -it postgres psql -U postgres -d yalla_eats -f /tmp/sql/seed.sql
```

## Structure du projet

```text
Yalla-Eats/
├── docs/
│   └── MLD.png
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   ├── crud.sql
│   └── queries.sql
├── compose.yaml
├── .gitignore
└── README.md
```

## Description des fichiers

- `schema.sql` : création des tables et des contraintes.
- `seed.sql` : insertion des données.
- `crud.sql` : opérations de création, lecture, modification et suppression.
- `queries.sql` : requêtes SQL de consultation, filtrage, tri, agrégation et jointure.
- `MLD.png` : modèle logique de données.
- `compose.yaml` : configuration de PostgreSQL avec Docker.

## Modélisation de la base de données

La base de données contient deux tables :

- `restaurants` : contient les informations des restaurants.
- `plats` : contient les informations des plats proposés.

La relation entre les deux tables est de type One-to-Many (1:N). Un restaurant peut proposer plusieurs plats, mais chaque plat appartient à un seul restaurant.

## Auteur

Ahmed Ait El Haj

Étudiant en développement Full-Stack à YouCode.