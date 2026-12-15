-- En tant qu'utilisateur·rice, je veux voir les morceaux avec le nom et le mood de leur playlist.
SELECT
    morceaux.titre,
    playlists.nom,
    playlists.mood
FROM morceaux
INNER JOIN playlists
ON morceaux.playlist = playlists.id;

-- En tant qu'utilisateur·rice, je veux connaître la durée totale de chaque playlist, avec son nom.
SELECT
    playlists.nom,
    SUM(morceaux.duree_sec) AS duree_totale
FROM playlists
INNER JOIN morceaux
ON playlists.id = morceaux.playlist
GROUP BY playlists.id, playlists.nom;

-- En tant que membre de l'équipe, je veux voir les playlists vides.
SELECT
    playlists.id,
    playlists.nom
FROM playlists
LEFT JOIN morceaux
ON playlists.id = morceaux.playlist
WHERE morceaux.id IS NULL;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par mood.
SELECT
    playlists.mood,
    COUNT(morceaux.id) AS nombre_morceaux
FROM playlists
LEFT JOIN morceaux
ON playlists.id = morceaux.playlist
GROUP BY playlists.mood;