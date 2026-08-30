# 🎵 Spotify Wrapped SQL

A Spotify Wrapped-inspired SQLite database that analyzes users' music listening habits using SQL.

## 📌 Overview

This project is my final project for **CS50's Introduction to Databases with SQL**.

The database stores information about users, artists, albums, songs, genres, playlists, and listening history. SQL queries are then used to generate Spotify Wrapped-style statistics from the listening data.

## ✨ Features

- 🎵 Store songs, albums, and artists
- 🎼 Organize songs by genre
- 🎧 Track listening history
- ⏭️ Track skipped songs
- 📱 Track listening devices
- 📋 Create playlists
- 🔥 Find the most-played songs
- 🎤 Find the most-listened artists
- 🎼 Find a user's favorite genre
- ⏱️ Calculate total listening time
- ⏭️ Find the most-skipped songs
- 💿 Find the top album
- 📱 Find the most-used device
- 📊 Generate Wrapped statistics using a SQL view

## 🗄️ Database Structure

The database contains 9 tables:

- `users` — stores user information
- `artists` — stores artist information
- `albums` — stores albums and their artists
- `genres` — stores music genres
- `songs` — stores individual songs
- `song_genres` — connects songs and genres
- `listening_history` — records listening activity
- `playlists` — stores user playlists
- `playlist_songs` — connects playlists and songs

## 🔗 Entity Relationship Diagram

The database relationships are represented in the ER diagram below.

[View ER Diagram](ER_diagram.pdf)

## 🧠 SQL Concepts Used

- Primary keys
- Foreign keys
- UNIQUE and NOT NULL constraints
- One-to-many relationships
- Many-to-many relationships
- JOINs
- GROUP BY
- ORDER BY
- Aggregate functions such as `COUNT()`, `SUM()`, and `AVG()`
- SQL views
- Indexes

## 📁 Project Files

| File | Description |
|---|---|
| `schema.sql` | Creates the database tables, indexes, and view |
| `sample_data.sql` | Inserts sample data into the database |
| `queries.sql` | Contains queries for analyzing listening activity |
| `DESIGN.md` | Explains the database design |
| `ER_diagram.pdf` | Entity relationship diagram |

## 🛠️ Technologies

- SQLite
- SQL
- CS50
- VS Code

## 🎥 Video Demo

Video overview: **[Add your YouTube link here]**

## 🙏 Acknowledgements

I would like to thank **David J. Malan, Carter Zenke, the CS50 team, and everyone who contributed to CS50** for creating such a great learning experience.
