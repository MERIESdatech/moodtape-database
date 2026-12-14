-- insert data on morceaux table
INSERT INTO morceaux
(titre, artiste, genre, duree_sec, annee_sortie, playlist)
VALUES
('Midnight Dreams', 'Hamza Hakkache', 'Pop', 210, 2026, 1);


-- check befor update 
SELECT id, titre, num_ecoutes FROM morceaux
WHERE ID = 41;

-- update

UPDATE morceaux 
SET num_ecoutes = num_ecoutes + 1
WHERE id = 41;

-- check aftere 
SELECT id, titre, num_ecoutes FROM morceaux
WHERE ID = 41;


-- check befor delete 

SELECT id, titre, artiste, playlist
FROM morceaux
WHERE id = 20;

-- delete
DELETE FROM morceaux
WHERE id = 20;

-- check after delete 
SELECT id, titre, artiste, playlist
FROM morceaux
WHERE id = 20;
