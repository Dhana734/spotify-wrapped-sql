--users--
INSERT INTO users(username,email)
VALUES('Adela','adela@gmail.com');

INSERT INTO users(username,email)
VALUES('Dhananjaih','dhananjaih@gmail.com');


--artists--
INSERT INTO artists(name,country,debut_year)
VALUES('Katseye','USA',2024);

INSERT INTO artists(name,country,debut_year)
VALUES('The Weeknd','Canada',2010);

INSERT INTO artists(name,country,debut_year)
VALUES('Taylor Swift','USA',2006);

INSERT INTO artists(name,country,debut_year)
VALUES('Arijit Singh','India',2005);

INSERT INTO artists(name,country,debut_year)
VALUES('Billie Eilish','USA',2015);


--albums--
INSERT INTO albums(artist_id,title,release_year)
VALUES(1,'SIS (Soft Is Strong)',2025);

INSERT INTO albums(artist_id,title,release_year)
VALUES(2,'After Hours',2020);

INSERT INTO albums(artist_id,title,release_year)
VALUES(3,'1989',2014);

INSERT INTO albums(artist_id,title,release_year)
VALUES(4,'Tum Hi Ho',2013);

INSERT INTO albums(artist_id,title,release_year)
VALUES(5,'HIT ME HARD AND SOFT',2024);


--genres--
INSERT INTO genres(name)
VALUES('Pop');

INSERT INTO genres(name)
VALUES('R&B');

INSERT INTO genres(name)
VALUES('Hip Hop');

INSERT INTO genres(name)
VALUES('Bollywood');

INSERT INTO genres(name)
VALUES('Alternative');


--songs--
INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(1,'Gnarly',115,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(1,'Gabriela',150,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(2,'Blinding Lights',200,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(2,'Save Your Tears',215,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(3,'Blank Space',231,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(3,'Style',231,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(4,'Tum Hi Ho',262,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(5,'Birds of a Feather',210,0);

INSERT INTO songs(album_id,title,duration_seconds,explicit)
VALUES(5,'Lunch',179,1);


--song genres--
INSERT INTO song_genres(song_id,genre_id)
VALUES(1,1);

INSERT INTO song_genres(song_id,genre_id)
VALUES(2,1);

INSERT INTO song_genres(song_id,genre_id)
VALUES(3,2);

INSERT INTO song_genres(song_id,genre_id)
VALUES(4,2);

INSERT INTO song_genres(song_id,genre_id)
VALUES(5,1);

INSERT INTO song_genres(song_id,genre_id)
VALUES(6,1);

INSERT INTO song_genres(song_id,genre_id)
VALUES(7,4);

INSERT INTO song_genres(song_id,genre_id)
VALUES(8,5);

INSERT INTO song_genres(song_id,genre_id)
VALUES(9,5);


--listening history--
INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,1,1.92,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,1,1.92,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,3,3.33,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,3,3.33,0,'desktop');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,3,3.33,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,5,3.85,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,5,3.85,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,7,4.36,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,8,3.50,0,'desktop');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,8,3.50,0,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,9,2.98,1,'mobile');

INSERT INTO listening_history
(user_id,song_id,minutes_listened,skipped,device)
VALUES(1,9,2.98,1,'mobile');


--playlists--
INSERT INTO playlists(user_id,name,description,is_public)
VALUES(1,'My Favorites','My favorite songs',1);

INSERT INTO playlists(user_id,name,description,is_public)
VALUES(1,'Workout Mix','Songs for workouts',0);


--playlist songs--
INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(1,1);

INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(1,3);

INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(1,5);

INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(1,8);

INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(2,3);

INSERT INTO playlist_songs(playlist_id,song_id)
VALUES(2,9);
