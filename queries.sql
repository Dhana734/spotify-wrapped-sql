-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database


--songs by specific Artist--
SELECT songs.title
FROM songs
JOIN albums ON songs.album_id = albums.id
JOIN artists ON albums.artist_id = artists.id
WHERE artists.name = 'Katseye';


--listening history of a user--
SELECT songs.title, artists.name, played_at
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
JOIN albums ON songs.album_id = albums.id
JOIN artists ON albums.artist_id = artists.id
WHERE listening_history.user_id = 1
ORDER BY played_at DESC;


--Top 10 most played songs--
SELECT songs.title, COUNT(*) AS play_count
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
GROUP BY songs.id
ORDER BY play_count DESC
LIMIT 10;


--most listened artists--
SELECT artists.name, COUNT(*) AS plays
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
JOIN albums ON songs.album_id = albums.id
JOIN artists ON albums.artist_id = artists.id
GROUP BY artists.id
ORDER BY plays DESC;


--Users favorite genre--
SELECT genres.name, COUNT(*) AS plays
FROM listening_history
JOIN song_genres ON listening_history.song_id = song_genres.song_id
JOIN genres ON song_genres.genre_id = genres.id
WHERE listening_history.user_id = 1
GROUP BY genres.id
ORDER BY plays DESC
LIMIT 1;


--total minutes listened--
SELECT SUM(minutes_listened) AS total_minutes
FROM listening_history
WHERE user_id = 1;


--most skipped songs--
SELECT songs.title, COUNT(*) AS skips
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
WHERE skipped = 1
GROUP BY songs.id
ORDER BY skips DESC;


--Show public playlists--
SELECT *
FROM playlists
WHERE is_public = 1;


--Songs inside a playlist--
SELECT playlists.name, songs.title
FROM playlist_songs
JOIN playlists ON playlist_songs.playlist_id = playlists.id
JOIN songs ON playlist_songs.song_id = songs.id
WHERE playlists.id = 1;


--average song duration--
SELECT AVG(duration_seconds) AS average_duration
FROM songs;


--most used device--
SELECT device, COUNT(*) AS plays
FROM listening_history
WHERE user_id = 1
GROUP BY device
ORDER BY plays DESC
LIMIT 1;


--top album--
SELECT albums.title, COUNT(*) AS plays
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
JOIN albums ON songs.album_id = albums.id
GROUP BY albums.id
ORDER BY plays DESC
LIMIT 1;


--artist with the most different songs played--
SELECT artists.name, COUNT(DISTINCT songs.id) AS different_songs
FROM listening_history
JOIN songs ON listening_history.song_id = songs.id
JOIN albums ON songs.album_id = albums.id
JOIN artists ON albums.artist_id = artists.id
WHERE listening_history.user_id = 1
GROUP BY artists.id
ORDER BY different_songs DESC
LIMIT 1;
