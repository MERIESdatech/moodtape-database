--============== Niveau 1 — Lire========================

-- En tant qu'utilisateur·rice, je veux voir tout le catalogue. 
SELECT * FROM playlists;

-- En tant qu'utilisateur·rice, je veux voir le titre et l'artiste de chaque morceau.
SELECT titre, artiste FROM morceaux;

-- En tant qu'utilisateur·rice, je veux voir les playlists avec leur mood.
SELECT nom, mood FROM playlists;

-- En tant qu'utilisateur·rice, je veux voir les genres, sans doublon. 
SELECT DISTINCT genre FROM morceaux;


-- ============= Niveau 2 — Filtrer ====================
-- En tant qu'utilisateur·rice, je veux voir les morceaux de Rap.

SELECT * FROM morceaux
WHERE genre = 'rap';

-- En tant qu'utilisateur·rice, je veux voir les morceaux d'un artiste précis.
 
SELECT * FROM morceaux
WHERE artiste = 'Adam Nova';

-- En tant qu'utilisateur·rice, je veux voir les morceaux de plus de 4 minutes.

SELECT * FROM morceaux
WHERE duree_sec > 240;


-- En tant qu'utilisateur·rice, je veux voir les morceaux sortis entre 2020 et 2024.

SELECT * FROM morceaux
WHERE annee_sortie BETWEEN 2020 AND 2024;

-- En tant qu'utilisateur·rice, je cherche les titres qui contiennent « nuit ».
SELECT * FROM morceaux
where titre LIKE '%Night%';

-- En tant qu'utilisateur·rice, je veux voir le Raï, le Gnaoua et le Chaâbi en une seule requête.
SELECT * FROM morceaux
WHERE genre IN ('rai','gnaoua','chaabi');

-- En tant que créateur·rice, je veux voir les playlists privées au mood study.
SELECT * FROM playlists
WHERE mood = 'study';


-- ============= Niveau 3 — Trier et limiter ====================

-- En tant qu'utilisateur·rice, je veux voir les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux 
ORDER BY annee_sortie DESC;

-- En tant qu'utilisateur·rice, je veux voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux
ORDER BY num_ecoutes DESC
LIMIT 5;

-- En tant qu'utilisateur·rice, je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux
ORDER BY duree_sec ASC
LIMIT 3;

-- En tant qu'utilisateur·rice, je veux voir les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux
ORDER BY titre ASC, genre ASC;

-- En tant que membre de l'équipe, je veux voir les 10 derniers morceaux ajoutés.
SELECT * FROM morceaux
ORDER BY date_ajout DESC
LIMIT 10;

-- ============= Niveau 4 — Calculer ====================

-- En tant que membre de l'équipe, je veux connaître le nombre total de morceaux.

SELECT COUNT(*) FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée moyenne, en secondes puis en minutes arrondies.
SELECT
 ROUND(AVG(duree_sec)) AS myn_sec,
 ROUND(AVG(duree_sec) / 60) AS myn_min
 FROM morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée du morceau le plus long et du plus court.
SELECT
 MIN(duree_sec) AS min_duree,
 MAX(duree_sec) AS max_duree
 FROM morceaux;

--  En tant que membre de l'équipe, je veux connaître le total des écoutes de la plateforme.
 SELECT SUM(num_ecoutes) AS total_ecoutes FROM morceaux;

--  En tant que membre de l'équipe, je veux connaître la durée totale du catalogue en minutes.
SELECT SUM(duree_sec) / 60 AS total_min FROM morceaux;

-- En tant que créateur·rice, je veux savoir combien de morceaux contient la playlist n°1.
SELECT COUNT(*) AS total_play1 FROM morceaux
WHERE playlist = 1 ;

-- ============= Niveau 5 — Regrouper ====================

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par genre.

SELECT genre, COUNT(*) AS total_mus_gener FROM morceaux 
GROUP BY genre;

-- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste, SUM(num_ecoutes) AS total_ecoutes 
FROM morceaux
GROUP BY artiste
ORDER BY SUM(num_ecoutes) DESC;

-- En tant que membre de l'équipe, je veux voir les genres qui ont au moins 3 morceaux.
SELECT genre, COUNT(*) FROM morceaux
GROUP BY genre 
HAVING COUNT(*) >= 3;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux de chaque playlist.

SELECT playlist, COUNT(*) AS total_mus FROM morceaux
GROUP by playlist;

-- En tant que membre de l'équipe, je veux voir les playlists d'au moins 5 morceaux.

SELECT playlist, COUNT(*) AS total_mus FROM morceaux
GROUP by playlist
HAVING COUNT(*) >= 5;



