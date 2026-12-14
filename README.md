
#  Moodtape

Moodtape is a database project for managing music playlists based on different moods.

Each playlist has a mood (Study, Gym, Chill, Road Trip or Party) and can contain multiple tracks.

## Database Diagram

<div align="center">
<img src="./database/moodtape-erd.svg" width="100%" alt="Moodtape Database Diagram">
</div>

[View diagram on dbdiagram.io](https://dbdiagram.io/d/6b1fd84233771ee63bca07d8)

## Technologies

- MySQL
- Docker
- SQL

## Database

The database contains two tables:

- `playlists`: stores playlist information.
- `morceaux`: stores music tracks.

Each track belongs to one playlist.

## Project Structure

```text
Moodtape/
├── database/
│   └── moodtape-erd.svg
├── schema.sql
└── README.md
```


