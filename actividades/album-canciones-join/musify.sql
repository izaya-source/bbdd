CREATE TABLE albums(
    id INTEGER PRIMARY KEY,
    name TEXT,
    year TEXT,
    artists_id_fk INTEGER,
    cover TEXT
);

CREATE TABLE artists(id INTEGER PRIMARY KEY, name TEXT);

CREATE TABLE songs(
    id INTEGER PRIMARY KEY,
    name TEXT,
    album_id_fk INTEGER,
    duracion INTEGER
);

CREATE TABLE clients(
    id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT,
    hashed_password TEXT,
    recomendation_client_id_fk INTEGER,
    CONSTRAINT "recomendation_client_id_fk_constraint" FOREIGN KEY recomendation_client_id_fk REFERENCES clients(id) ON DELETE
    SET
        NULL,
        CHECK clients(id) != recomendation_client_id_fk
);

-- ON DELETE ACTUALIZAR.
CREATE TABLE favoritesongs(
    client_id_fk INTEGER,
    song_id_fk INTEGER,
    date TEXT,
    PRIMARY KEY (client_id_fk, song_id_fk),
    -- UNIQUE ("", "") PARA CONSEGUIR QUE AMBAS SEAN UNICAS A LA VEZ PERO NO PRIMARY KEY
    CONSTRAINT "client_id_fk_constraint" FOREIGN KEY client_id_fk REFERENCES clients(id),
    CONSTRAINT "song_id_fk_constraint" FOREIGN KEY song_id_fk REFERENCES songs(id)
);

-- ALTER TABLE favoritesongs ADD CONSTRAINT "pk_favoritesongs" PRIMARY KEY(client_id_fk,song_id_fk); otra manera de hacer la primary key.
-- ALTER TABLE favoritesongs DROP CONSTRAINT "pk_favoritesongs"; PARA ELIMINARLA
-- Solo funciona en PostgreSQL, en sqlite se migra a otra para poder borrarla.
-- ALTER TABLE favoritesongs ADD CONSTRAINT "client_id_fk_constraint" FOREIGN KEY (client_id_fk) REFERENCES clients(id);
CREATE TABLE songplays(
    id INTEGER PRIMARY KEY,
    client_id_fk INTEGER,
    song_id_fk INTEGER,
    date TEXT
    -- PRIMARY KEY (client_id_fk,song_id_fk,date) otra manera del PRIMARY KEY
);

CREATE TABLE playlists(
    id INTEGER PRIMARY KEY,
    name TEXT,
    date TEXT
);

CREATE TABLE client_playlists(
    PRIMARY KEY (playlist_id_fk, client_id_fk),
    CONSTRAINT "playlist_id_fk_constraint" FOREIGN KEY playlist_id_fk REFERENCES playlists(id),
    CONSTRAINT "client_id_fk_constraint" FOREIGN KEY client_id_fk REFERENCES clients(id)
);

CREATE TABLE song_playlists(
    PRIMARY KEY (playlist_id_fk, song_id_fk),
    CONSTRAINT "playlist_id_fk_constraint" FOREIGN KEY playlist_id_fk REFERENCES playlists(id),
    CONSTRAINT "song_id_fk_constraint" FOREIGN KEY song_id_fk REFERENCES songs(id)
);

INSERT INTO
    albums (id, name, year, artists_id_fk, cover)
VALUES
    (
        1,
        'Besos de perro',
        '2002',
        NULL,
        'img/besos de perro.jpg'
    ),
    (2, 'Do it', '2025', 3, 'img/do it.jpeg'),
    (3, 'Made', '2016', 2, 'img/made.jpeg'),
    (
        4,
        'Una semana increible',
        '2024',
        5,
        'img/una semana increible.jpeg'
    ),
    (
        6,
        'Un verano sin ti',
        '2022',
        NULL,
        'img/un verano sin ti.jpeg'
    ),
    (9, 'Tonight', '2011', 2, 'img/tonight.jpeg');

INSERT INTO
    artists (id, name)
VALUES
    (1, 'Jason Mraz'),
    (2, 'BigBang'),
    (3, 'Stray Kids'),
    (4, 'Backstreet Boys'),
    (5, 'La Pantera');

INSERT INTO
    songs (id, name, album_id_fk, duracion)
VALUES
    (1, 'PINKY PROMISE', 4, 122),
    (2, 'Tarot', 6, 237),
    (3, 'Dos Mil 16', 6, 208),
    (4, 'ASHE', 4, 156),
    (5, 'AMORTAL', 4, 167),
    (6, 'NO ES MI VIDA REAL', 4, 129) (7, 'Coda Feliz', NULL, NULL);

INSERT INTO
    clients(id, name, email, hashed_password)
VALUES
    (
        1,
        'Pablo',
        'Pablo@example.es',
        'jfndnoerkrofgkdfnfnkdkfd'
    );

INSERT INTO
    favoritesongs(client_id_fk, song_id_fk, date)
VALUES
    (1, 7, '2020-03-12');

INSERT INTO
    songplays(id, client_id_fk, song_id_fk, date)
VALUES
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12'),
    (1, 1, 7 '2020-03-12');

-- Albumes con su artista --
--SELECT artists.name, albums.name, albums.year FROM albums INNER JOIN artists ON albums.artists_id_fk = artists.id;--
-- Todos los albums incluyendo los artistas --
--SELECT albums.id, albums.name, albums.year, artists.name FROM albums LEFT JOIN artists ON albums.artists_id_fk = artists.id;--
-- Artista sin album --
--SELECT artists.id, artists.name FROM artists LEFT JOIN albums ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--
-- Albums sin artista --
--SELECT albums.id, albums.name, albums.year FROM albums LEFT JOIN artists ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--
-- Albums con artistas, albums sin artistas, artistas sin albums FULL OUTER JOIN--
--SELECT albums.id, albums.name, albums.year, artists.id, artists.name FROM albums FULL OUTER JOIN artists ON albums.artists_id_fk = artists.id;--
-- Albums sin artistas y artistas sin albums FULL OUTER JOIN WHERE IS NULL--
--SELECT albums.id, albums.name, albums.year, artists.id, artists.name FROM albums FULL OUTER JOIN artists ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--