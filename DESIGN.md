# Design Document

By Dhananjaih

Video overview: https://youtu.be/tj4UbPP8-0g

## Scope

The purpose of this database is to store and analyze music listening
data in a Spotify Wrapped-style system.

The database includes users, artists, albums, songs, genres, listening
history, playlists, and the relationships between songs, genres, and
playlists.

The database is designed to answer questions about a user's listening
habits, such as their most played songs, most listened-to artists,
favorite genre, total listening time, most skipped songs, most-used
device, and top album.

The database is outside the scope of storing actual audio files,
streaming music, payments, subscriptions, advertisements, user
recommendations, or social-media activity. It also does not implement
authentication or password management.

## Functional Requirements

A user should be able to:

- Store their username and email address.
- View artists and their information.
- View albums and the artists associated with them.
- View songs and their duration.
- Associate songs with genres.
- Record listening activity.
- Record how many minutes of a song was listened to.
- Record whether a song was skipped.
- Record the device used to listen to a song.
- Create playlists.
- Add songs to playlists.
- View public playlists.
- View songs contained in a playlist.
- Analyze listening activity using Spotify Wrapped-style queries.
- Find their most played songs.
- Find their most listened-to artists.
- Find their favorite genre.
- Calculate total listening time.
- Find their most skipped songs.
- Find their most-used listening device.

The database does not provide actual music streaming, audio storage,
payments, subscriptions, recommendations based on machine learning,
messaging between users, or a complete authentication system.

## Representation

### Entities

The database represents the following entities:

### Users

The `users` table represents people using the music system.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each user.
- `username` - TEXT NOT NULL UNIQUE. Stores the user's username.
- `email` - TEXT NOT NULL UNIQUE. Stores the user's email address.
- `joined_at` - TEXT. Stores the date and time the user joined.

The username and email are required and unique so that two users cannot
have the same username or email address.

### Artists

The `artists` table represents music artists.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each artist.
- `name` - TEXT NOT NULL UNIQUE. Stores the artist's name.
- `country` - TEXT. Stores the artist's country.
- `debut_year` - INTEGER. Stores the year the artist began their career.

The artist name is required and unique because each artist should have
one unique record.

### Albums

The `albums` table represents music albums.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each album.
- `artist_id` - INTEGER NOT NULL. References the artist who released
  the album.
- `title` - TEXT NOT NULL. Stores the album title.
- `release_year` - INTEGER. Stores the album's release year.

`artist_id` is a foreign key because every album belongs to an artist.

### Genres

The `genres` table represents music genres.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each genre.
- `name` - TEXT NOT NULL UNIQUE. Stores the genre name.

The genre name is unique so that the same genre is not stored multiple
times.

### Songs

The `songs` table represents individual songs.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each song.
- `album_id` - INTEGER. References the album containing the song.
- `title` - TEXT NOT NULL. Stores the song title.
- `duration_seconds` - INTEGER NOT NULL. Stores the song duration in
  seconds.
- `explicit` - BOOLEAN. Indicates whether the song contains explicit
  content.

An integer is used for duration because song length can be represented
accurately in seconds. The `explicit` field uses a Boolean value to
represent whether explicit content is present.

### Song Genres

The `song_genres` table represents the relationship between songs and
genres.

Attributes:

- `song_id` - INTEGER. References a song.
- `genre_id` - INTEGER. References a genre.

The combination of `song_id` and `genre_id` is the primary key.

This table is necessary because a song can belong to multiple genres,
and a genre can contain multiple songs.

### Listening History

The `listening_history` table represents individual listening events.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each listening event.
- `user_id` - INTEGER NOT NULL. References the user.
- `song_id` - INTEGER NOT NULL. References the song.
- `played_at` - TEXT. Stores when the song was played.
- `minutes_listened` - REAL. Stores the number of minutes listened.
- `skipped` - BOOLEAN. Indicates whether the song was skipped.
- `device` - TEXT. Stores the device used for listening.

This table is the main source of information for generating Spotify
Wrapped-style statistics.

### Playlists

The `playlists` table represents playlists created by users.

Attributes:

- `id` - INTEGER PRIMARY KEY. Uniquely identifies each playlist.
- `user_id` - INTEGER NOT NULL. References the user who created it.
- `name` - TEXT NOT NULL. Stores the playlist name.
- `description` - TEXT. Stores an optional description.
- `is_public` - BOOLEAN. Indicates whether the playlist is public.
- `created_at` - TEXT. Stores when the playlist was created.

### Playlist Songs

The `playlist_songs` table represents the relationship between playlists
and songs.

Attributes:

- `playlist_id` - INTEGER. References a playlist.
- `song_id` - INTEGER. References a song.

The combination of `playlist_id` and `song_id` is the primary key.

This creates a many-to-many relationship because a playlist can contain
many songs and a song can appear in many playlists.

### Relationships

The main relationships in the database are:

- A user can have many listening-history records.
- A user can create many playlists.
- An artist can have many albums.
- An album can contain many songs.
- A song can belong to many genres.
- A genre can contain many songs.
- A playlist can contain many songs.
- A song can belong to many playlists.
- A user can listen to many songs.
- A song can appear in many listening-history records.

The `song_genres` and `playlist_songs` tables are junction tables used
to represent many-to-many relationships.

An entity relationship diagram showing these relationships is included
with the project.

## Optimizations

The database uses indexes to improve the performance of frequently used
queries.

The following indexes are created:

- `idx_history_user` indexes `user_id` in `listening_history`. This
  helps queries that retrieve a user's listening history.
- `idx_history_song` indexes `song_id` in `listening_history`. This
  helps queries that find listening records for a particular song.
- `idx_album_artist` indexes `artist_id` in `albums`. This helps queries
  that retrieve albums belonging to a particular artist.

The database also contains a `wrapped_stats` view. This view provides
a summary for each user containing their total number of plays and total
minutes listened.

The view avoids repeatedly writing the same aggregation when retrieving
basic Wrapped statistics.

## Limitations

This database is designed for a simplified Spotify Wrapped-style
project and therefore has some limitations.

First, it does not store actual audio files or provide music streaming.
It only stores information about songs and listening activity.

Second, the database does not implement user authentication,
passwords, subscriptions, payments, or account security.

Third, the `minutes_listened` value is recorded manually rather than
being automatically calculated from an actual music player.

The database also does not store detailed information about music such
as lyrics, producers, composers, music videos, concert information, or
album artwork.

Another limitation is that the database currently focuses on listening
statistics rather than personalized recommendations. It can identify
popular songs, artists, and genres, but it does not use machine learning
to recommend new music.

Finally, the database is a simplified representation of a music
streaming service and would need additional tables and functionality to
support a complete production-scale application.
