-- Sample data for the music streaming schema (run 01_ddl.sql first).
-- The plays are the same listening sequences as the book's streaming sample, with
-- timestamps made chronologically consistent (a play never starts before the previous one ended).

SET search_path TO music_streaming, public;

INSERT INTO countries (code, name) VALUES
('US', 'United States'),
('KR', 'South Korea'),
('GB', 'United Kingdom');

INSERT INTO plans (id, name, monthly_price, ad_supported, offline_mode) VALUES
(1, 'Free',    0.00,  true,  false),
(2, 'Premium', 10.99, false, true);

INSERT INTO genres (id, name) VALUES
(1, 'Pop'),
(2, 'Rock'),
(3, 'Electronic'),
(4, 'Folk');

INSERT INTO users (id, name, email, country_code, city, created_at) VALUES
(1, 'Alice',   'alice@example.com',   'US', 'San Diego', '2024-01-10 09:00:00+00'),
(2, 'Bob',     'bob@example.com',     'US', 'Tampa',     '2024-02-03 14:30:00+00'),
(3, 'Charlie', 'charlie@example.com', 'US', 'Savannah',  '2024-03-21 18:45:00+00'),
(4, 'Dana',    'dana@example.com',    'KR', 'Seoul',     '2024-08-30 02:15:00+00'); -- no plays yet

INSERT INTO subscriptions (user_id, plan_id, started_at, ended_at) VALUES
(1, 1, '2024-01-10 09:00:00+00', '2024-06-01 00:00:00+00'),
(1, 2, '2024-06-01 00:00:00+00', NULL),
(2, 2, '2024-02-03 14:30:00+00', NULL),
(3, 1, '2024-03-21 18:45:00+00', NULL),
(4, 1, '2024-08-30 02:15:00+00', NULL);

INSERT INTO devices (id, user_id, type, name) VALUES
(1, 1, 'mobile',  'Alice''s phone'),
(2, 2, 'desktop', 'Bob''s laptop'),
(3, 3, 'speaker', 'Charlie''s kitchen speaker'),
(4, 4, 'web',     'Dana''s browser');

INSERT INTO artists (id, name, country_code) VALUES
(1, 'Aurora Lane',   'US'),
(2, 'Neon Harbor',   'GB'),
(3, 'Quiet Orchard', 'US'),
(4, 'Min-seo Han',   'KR');

INSERT INTO albums (id, artist_id, title, released_on) VALUES
(1, 1, 'First Light',   '2022-05-13'),
(2, 2, 'Night Signals', '2023-09-29'),
(3, 3, 'Orchard Songs', '2021-03-05');

-- Song titles and durations match the book's sample (Song A .. Song J)
INSERT INTO songs (id, album_id, title, track_no, duration_seconds, isrc) VALUES
(1,  1,    'Song A', 1, 200, 'USAA12200001'),
(2,  1,    'Song B', 2, 240, 'USAA12200002'),
(3,  1,    'Song C', 3, 180, 'USAA12200003'),
(4,  2,    'Song D', 1, 300, 'GBBB12300001'),
(5,  2,    'Song E', 2, 150, 'GBBB12300002'),
(6,  2,    'Song F', 3, 210, 'GBBB12300003'),
(7,  3,    'Song G', 1, 260, 'USCC12100001'),
(8,  3,    'Song H', 2, 220, 'USCC12100002'),
(9,  NULL, 'Song I', NULL, 270, 'KRDD12400001'), -- single
(10, NULL, 'Song J', NULL, 230, 'GBBB12400001'); -- single, collaboration

INSERT INTO song_artists (song_id, artist_id, role) VALUES
(1, 1, 'main'), (2, 1, 'main'), (3, 1, 'main'),
(4, 2, 'main'), (5, 2, 'main'), (6, 2, 'main'),
(7, 3, 'main'), (8, 3, 'main'),
(9, 4, 'main'),
(10, 2, 'main'), (10, 4, 'featured');

INSERT INTO song_genres (song_id, genre_id) VALUES
(1, 1), (2, 1), (3, 1),
(4, 3), (5, 3), (6, 3),
(7, 4), (8, 4),
(9, 1),
(10, 3), (10, 1);

INSERT INTO playlists (id, owner_id, name, is_public) VALUES
(1, 1, 'Morning Commute', true),
(2, 3, 'Late Night',      false);

INSERT INTO playlist_songs (playlist_id, position, song_id) VALUES
(1, 1, 1), (1, 2, 2), (1, 3, 3), (1, 4, 4),
(2, 1, 10), (2, 2, 1), (2, 3, 2), (2, 4, 3);

-- Plays: (user_id, song_id, device_id, source, started_at, played_seconds); ids are assigned by the identity column
INSERT INTO plays (user_id, song_id, device_id, source, started_at, played_seconds) VALUES
(3, 4, 3, 'playlist', '2024-09-15 01:07:00+00', 300),
(3, 5, 3, 'playlist', '2024-09-15 01:12:20+00', 127),
(1, 5, 1, 'radio', '2024-09-15 01:34:00+00', 61),
(1, 6, 1, 'radio', '2024-09-15 01:35:21+00', 139),
(1, 7, 1, 'radio', '2024-09-15 01:38:13+00', 104),
(1, 8, 1, 'radio', '2024-09-15 01:40:43+00', 99),
(2, 10, 2, 'recommendation', '2024-09-15 02:42:00+00', 101),
(2, 1, 2, 'recommendation', '2024-09-15 02:44:01+00', 200),
(2, 2, 2, 'recommendation', '2024-09-15 02:47:54+00', 206),
(2, 3, 2, 'recommendation', '2024-09-15 02:52:06+00', 118),
(3, 1, 3, 'album', '2024-09-15 09:03:00+00', 106),
(3, 2, 3, 'album', '2024-09-15 09:05:06+00', 118),
(3, 6, 3, 'radio', '2024-09-15 11:29:00+00', 78),
(3, 7, 3, 'radio', '2024-09-15 11:30:38+00', 174),
(1, 1, 1, 'playlist', '2024-09-15 12:14:00+00', 200),
(1, 2, 1, 'playlist', '2024-09-15 12:17:40+00', 144),
(1, 3, 1, 'playlist', '2024-09-15 12:20:37+00', 110),
(1, 4, 1, 'playlist', '2024-09-15 12:23:13+00', 300),
(3, 8, 3, 'recommendation', '2024-09-15 16:58:00+00', 132),
(3, 9, 3, 'recommendation', '2024-09-15 17:00:32+00', 254),
(3, 10, 3, 'recommendation', '2024-09-15 17:05:19+00', 197),
(3, 3, 3, 'search', '2024-09-15 18:53:00+00', 102),
(2, 4, 2, 'album', '2024-09-16 06:33:00+00', 300),
(2, 5, 2, 'album', '2024-09-16 06:38:20+00', 32),
(2, 6, 2, 'album', '2024-09-16 06:39:25+00', 129),
(2, 7, 2, 'album', '2024-09-16 06:42:20+00', 260),
(2, 8, 2, 'album', '2024-09-16 06:47:39+00', 199),
(2, 9, 2, 'search', '2024-09-16 07:40:00+00', 209),
(3, 7, 3, 'search', '2024-09-16 11:37:00+00', 260),
(3, 4, 3, 'radio', '2024-09-16 19:53:00+00', 300),
(3, 5, 3, 'radio', '2024-09-16 19:58:20+00', 48),
(3, 6, 3, 'radio', '2024-09-16 19:59:41+00', 105),
(3, 10, 3, 'playlist', '2024-09-16 21:49:00+00', 91),
(3, 1, 3, 'playlist', '2024-09-16 21:50:51+00', 200),
(3, 2, 3, 'playlist', '2024-09-16 21:54:44+00', 186),
(3, 3, 3, 'playlist', '2024-09-16 21:58:36+00', 95);

-- Explicit ids were used above, so move the identity sequences past them.
SELECT setval(pg_get_serial_sequence('music_streaming.users',     'id'), (SELECT max(id) FROM users));
SELECT setval(pg_get_serial_sequence('music_streaming.devices',   'id'), (SELECT max(id) FROM devices));
SELECT setval(pg_get_serial_sequence('music_streaming.artists',   'id'), (SELECT max(id) FROM artists));
SELECT setval(pg_get_serial_sequence('music_streaming.albums',    'id'), (SELECT max(id) FROM albums));
SELECT setval(pg_get_serial_sequence('music_streaming.songs',     'id'), (SELECT max(id) FROM songs));
SELECT setval(pg_get_serial_sequence('music_streaming.playlists', 'id'), (SELECT max(id) FROM playlists));
SELECT setval(pg_get_serial_sequence('music_streaming.plans',     'id'), (SELECT max(id) FROM plans));
SELECT setval(pg_get_serial_sequence('music_streaming.genres',    'id'), (SELECT max(id) FROM genres));

REFRESH MATERIALIZED VIEW daily_song_stats;
ANALYZE;
