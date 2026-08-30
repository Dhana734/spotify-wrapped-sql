-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it
--users--
create table users (
    id integer primary key,
    username text not null unique,
    email text not null unique,
    joined_at text default current_timestamp
);
--artists--
create table artists(
    id integer primary key,
    name text not null unique,
    country text,
    debut_year integer
);
--albums--
create table albums(
    id integer primary key,
    artist_id integer not null,
    title text not null,
    release_year integer,
    foreign key(artist_id) references artists(id)
);
--genres--
create table genres(
    id integer primary key,
    name text not null unique
);
--songs--
create table songs(
    id integer primary key,
    album_id integer,
    title text not null,
    duration_seconds integer not null,
    explicit boolean default 0,
    foreign key (album_id) references albums(id)
);
--song genres--
create table song_genres(
    song_id integer,
    genre_id integer,
    primary key(song_id,genre_id),
    foreign key(song_id) references songs(id),
    foreign key(genre_id) references genres(id)
);
--listening history--
create table listening_history(
    id integer primary key,
    user_id integer not null,
    song_id integer not null,
    played_at text default current_timestamp,
    minutes_listened real,
    skipped boolean default 0,
    device text,
    foreign key (user_id) references users(id),
    foreign key(song_id) references songs(id)
);
--playlists--
create table playlists(
    id integer primary key,
    user_id integer not null,
    name text not null,
    description text,
    is_public boolean default 1,
    created_at text default current_timestamp,
    foreign key(user_id) references users(id)
);
--playlist_songs--
create table playlist_songs(
    playlist_id integer,
    song_id integer,
    primary key(playlist_id,song_id),
    foreign key(playlist_id) references playlists(id),
    foreign key(song_id) references songs(id)
);

--create index for user listening history--
CREATE INDEX IF NOT EXISTS idx_history_user
ON listening_history(user_id);

--create index for song listening history--
CREATE INDEX IF NOT EXISTS idx_history_song
ON listening_history(song_id);

--create index for album artist--
CREATE INDEX IF NOT EXISTS idx_album_artist
ON albums(artist_id);

--create view for wrapped statistics--
CREATE VIEW IF NOT EXISTS wrapped_stats AS
SELECT user_id,
       COUNT(*) AS total_plays,
       ROUND(SUM(minutes_listened),2) AS total_minutes
FROM listening_history
GROUP BY user_id;



