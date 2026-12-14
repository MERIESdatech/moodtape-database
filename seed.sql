
-- insert data to playlists table==================
INSERT INTO playlists (nom, pseudo_createur, mood, publique_privee)
VALUES
('relaxing sounds','Hamza1','study',TRUE),
('motivation music','Hamza2','gym',TRUE),
('distroyed music','Hamza3','party',TRUE),
('life music','Hamza4','chill',FALSE)

-- ('','','',) empty data ============

-- insert data to marceaux table===================
INSERT INTO morceaux
(titre, artiste, genre, duree_sec, annee_sortie, date_ajout, playlist)
VALUES
('Silent Dreams', 'Adam Nova', 'Pop', 210, 2024, '2026-01-10', 1),
('Dark Road', 'Sami Wolf', 'Rock', 185, 2023, '2026-01-15', 2),
('Blue Sky', 'Lina Moon', 'Jazz', 240, 2025, '2026-02-05', 3),
('Lost City', 'Yassir Flow', 'Rap', 195, 2024, '2026-02-12', 1),
('Night Rain', 'Adam Nova', 'R&B', 220, 2025, '2026-02-20', 4),
('Golden Heart', 'Nora Star', 'Pop', 205, 2023, '2026-03-03', 2),
('Broken Time', 'Karim Echo', 'Rock', 230, 2024, '2026-03-10', 3),
('Summer Lights', 'Salma Rose', 'Electronic', 190, 2025, '2026-03-18', 4),
('Last Chance', 'Sami Wolf', 'Rap', 215, 2024, '2026-04-02', 1),
('Ocean Eyes', 'Lina Moon', 'Jazz', 250, 2023, '2026-04-12', 2),
('Dream Again', 'Adam Nova', 'R&B', 200, 2025, '2026-04-20', 3),
('Fire Inside', 'Yassir Flow', 'Rap', 180, 2024, '2026-05-05', 4),
('Cold Nights', 'Nora Star', 'Pop', 225, 2025, '2026-05-15', 1),
('Moon Walker', 'Mehdi Sky', 'Electronic', 240, 2023, '2026-05-25', 4),
('Empty Streets', 'Karim Echo', 'Rock', 210, 2024, '2026-06-01', 2),
('New World', 'Salma Rose', 'Jazz', 195, 2025, '2026-06-10', 3),
('Endless Love', 'Lina Moon', 'R&B', 230, 2024, '2026-06-15', 4),
('Fast Life', 'Mehdi Sky', 'Rap', 185, 2025, '2026-07-01', 4),
('Starfall', 'Nora Star', 'Electronic', 220, 2024, '2026-07-10', 1),
('Last Sunrise', 'Sami Wolf', 'Pop', 205, 2023, '2026-07-20', 2);