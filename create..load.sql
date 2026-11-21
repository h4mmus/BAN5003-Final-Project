-- Run in your team's project database. This script creates and loads both tables.
-- Re-running refreshes the same ten App IDs with the saved data.
BEGIN;

CREATE TABLE IF NOT EXISTS steam_store_pages (
    app_id INTEGER PRIMARY KEY,
    game_title TEXT NOT NULL,
    first_steam_release_date DATE NOT NULL,
    store_genres TEXT NOT NULL,
    is_free_to_play BOOLEAN NOT NULL,
    ai_disclosed BOOLEAN NOT NULL,
    disclosure_summary TEXT,
    store_url TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS steam_review_summary (
    app_id INTEGER PRIMARY KEY REFERENCES steam_store_pages (app_id),
    positive_reviews INTEGER NOT NULL CHECK (positive_reviews >= 0),
    negative_reviews INTEGER NOT NULL CHECK (negative_reviews >= 0),
    total_reviews INTEGER NOT NULL CHECK (total_reviews > 0),
    review_source_url TEXT NOT NULL,
    source_checked_on DATE NOT NULL,
    CHECK (positive_reviews + negative_reviews = total_reviews)
);

INSERT INTO steam_store_pages (
    app_id, game_title, first_steam_release_date, store_genres, is_free_to_play, ai_disclosed, disclosure_summary, store_url
) VALUES
    (2880730, 'AI2U: With You ''Til The End', '2025-01-23', 'Adventure; Casual; Indie; RPG; Simulation', FALSE, TRUE, 'In-game conversations use a language model and text-to-speech.', 'https://store.steampowered.com/app/2880730/'),
    (3274580, 'Anno 117: Pax Romana', '2025-11-12', 'Simulation; Strategy', FALSE, TRUE, 'AI tools assisted in creating some in-game assets.', 'https://store.steampowered.com/app/3274580/'),
    (1808500, 'ARC Raiders', '2025-10-30', 'Action', FALSE, TRUE, 'Procedural and AI tools assist in content creation during development.', 'https://store.steampowered.com/app/1808500/'),
    (2456740, 'inZOI', '2025-03-27', 'Adventure; Casual; Simulation', FALSE, TRUE, 'AI is used for customization, character behavior, music, and images.', 'https://store.steampowered.com/app/2456740/'),
    (3564740, 'Where Winds Meet', '2025-11-14', 'Action; Adventure; Casual; Indie; Massively Multiplayer; Racing; RPG; Simulation; Strategy', TRUE, TRUE, 'AI powers NPC text and voice conversations and optional character face generation.', 'https://store.steampowered.com/app/3564740/'),
    (2379780, 'Balatro', '2024-02-20', 'Casual; Indie; Strategy', FALSE, FALSE, NULL, 'https://store.steampowered.com/app/2379780/'),
    (1569580, 'Blue Prince', '2025-04-10', 'Adventure; Indie; Strategy', FALSE, FALSE, NULL, 'https://store.steampowered.com/app/1569580/'),
    (1145350, 'Hades II', '2024-05-06', 'Action; Indie; RPG', FALSE, FALSE, NULL, 'https://store.steampowered.com/app/1145350/'),
    (1809540, 'Nine Sols', '2024-05-28', 'Action; Adventure; Indie', FALSE, FALSE, NULL, 'https://store.steampowered.com/app/1809540/'),
    (3527290, 'PEAK', '2025-06-16', 'Action; Adventure; Indie', FALSE, FALSE, NULL, 'https://store.steampowered.com/app/3527290/')
ON CONFLICT (app_id) DO UPDATE SET
    game_title = EXCLUDED.game_title,
    first_steam_release_date = EXCLUDED.first_steam_release_date,
    store_genres = EXCLUDED.store_genres,
    is_free_to_play = EXCLUDED.is_free_to_play,
    ai_disclosed = EXCLUDED.ai_disclosed,
    disclosure_summary = EXCLUDED.disclosure_summary,
    store_url = EXCLUDED.store_url;

INSERT INTO steam_review_summary (
    app_id, positive_reviews, negative_reviews, total_reviews, review_source_url, source_checked_on
) VALUES
    (2880730, 2097, 295, 2392, 'https://store.steampowered.com/app/2880730/AI2UWith_You_Til_The_End/', '2026-11-20'),
    (3274580, 9134, 3996, 13130, 'https://store.steampowered.com/app/3274580/Anno_117_Pax_Romana?gsc=1&gsid=1f0bfa963ce961228adf0a765e57d44d&l=english', '2026-11-20'),
    (1808500, 353190, 79400, 432590, 'https://store.steampowered.com/app/1808500/ARC_Raiders/?cc=us&l=english', '2026-11-20'),
    (2456740, 26189, 7556, 33745, 'https://store.steampowered.com/app/2456740/inZOI_?l=english', '2026-11-20'),
    (3564740, 101504, 16052, 117556, 'https://store.steampowered.com/app/3564740', '2026-11-20'),
    (2379780, 197234, 4393, 201627, 'https://store.steampowered.com/app/2379780/Balatro/?curator_clanid=37456309&l=english', '2026-11-20'),
    (1569580, 17492, 2776, 20268, 'https://store.steampowered.com/app/1569580/Blu?l=english', '2026-11-20'),
    (1145350, 119717, 5361, 125078, 'https://store.steampowered.com/app/1145350/Hades_II', '2026-11-20'),
    (1809540, 43934, 2590, 46524, 'https://store.steampowered.com/app/1809540/?l=english', '2026-11-20'),
    (3527290, 358515, 21074, 379589, 'https://store.steampowered.com/app/3527290/PEAK/?cc=us&l=english', '2026-11-20')
ON CONFLICT (app_id) DO UPDATE SET
    positive_reviews = EXCLUDED.positive_reviews,
    negative_reviews = EXCLUDED.negative_reviews,
    total_reviews = EXCLUDED.total_reviews,
    review_source_url = EXCLUDED.review_source_url,
    source_checked_on = EXCLUDED.source_checked_on;

COMMIT;
