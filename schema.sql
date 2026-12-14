-- create database
CREATE database moodtape;

-- enter to database
USE moodtape;

-- check database
SELECT database();

-- create playlists table
CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR (150) NOT NULL,
    pseudo_createur VARCHAR(50) NOT NULL,
    mood ENUM('study','gym','chill','road_trip','party'),
    publique_privee BOOLEAN DEFAULT TRUE,
    date_creation DATE DEFAULT(CURRENT_DATE)
);

-- check playlists table
DESCRIBE playlists;

-- create morceaux table

CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    artiste VARCHAR(150) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duree_sec INT NOT NULL,
    annee_sortie YEAR,
    num_ecoutes INT DEFAULT 0,
    date_ajout DATE DEFAULT (CURRENT_DATE),
    playlist INT NOT NULL,
    CONSTRAINT chk_duree CHECK (duree_sec > 0),
    CONSTRAINT chk_ecoutes CHECK (num_ecoutes >= 0),
    CONSTRAINT fk_connect_tables
    Foreign Key (playlist) REFERENCES playlists(id)
    ON DELETE CASCADE

);

-- check morceaux table
DESCRIBE morceaux;
