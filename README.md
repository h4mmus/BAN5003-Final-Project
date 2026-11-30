## BAN5003 Final Project
**The CFO of Steam has asked the analytics team to determine whether games with an AI disclosure are associated with higher user ratings than games without that disclosure. This analysis will compare user ratings between the two groups of games. The findings will help determine whether maintaining the current disclosure policy is a reasonable decision. The decision will be to maintain the current AI disclosure policy on Steam.**

## Install

To install a venv, you will go into your terminal and write this command

```
python -m venv [venv name]
```
The dependencies needed are
- [Scikit-learn](https://scikit-learn.org/stable/)
```
pip install -U scikit-learn
```
- [Numphy](https://numpy.org/)
```
pip install numpy
```
- [Matplotlib](https://matplotlib.org/)
```
pip install matplotlib
```
- [SQLite](https://www.sqlite.org/)
  - Comes with python
- [Pandas](https://pandas.pydata.org/)
```
pip install pandas
```
- [Statsmodels](https://www.statsmodels.org/stable/index.html)
```
python -m pip install statsmodels
```


## Data Load
SQL pulls and how to run them
The first SQL pulls are to create and load several .csv files. These script is available to view in create..load.sql.

<details>
<summary> Below is the code </summary>

```
--Creates and loads both tables.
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
```
</details>

The second SQL pulls are in stage1.queries.sql. The first section was used in Stage 1, and the second block is to ensure each game has its own weight within the group.
<details>
<summary> Below is the code.</summary>
  
```
-- Stage 1 sample pull. SELECT for the proposal's row count.
SELECT
    g.app_id,
    g.game_title,
    g.ai_disclosed,
    r.positive_reviews,
    r.negative_reviews,
    r.total_reviews,
    ROUND(100.0 * r.positive_reviews / r.total_reviews, 2) AS pct_positive,
    COUNT(*) OVER () AS rows_returned
FROM steam_store_pages AS g
JOIN steam_review_summary AS r
    ON r.app_id = g.app_id
WHERE r.total_reviews >= 200
ORDER BY g.ai_disclosed DESC, g.game_title;

-- Each game receives equal weight within its group.
SELECT
    g.ai_disclosed,
    COUNT(*) AS game_count,
    ROUND(AVG(100.0 * r.positive_reviews / r.total_reviews), 2)
        AS avg_pct_positive
FROM steam_store_pages AS g
JOIN steam_review_summary AS r
    ON r.app_id = g.app_id
WHERE r.total_reviews >= 200
GROUP BY g.ai_disclosed
ORDER BY g.ai_disclosed DESC;
```
</details>

## Run

Prior to running anything, please restart the kernal.
After restarting the kernal, run SteamResults.Notebook.ipynb from top to bottom.
Start with 1, then 2, and so on.

## Where the results are
The creation of the .csv files from create..load.sql are found by themselves underneath the Stage 1 SQL pull. These are
- steam_additional_games.csv
- steam_review_summary.csv
- steam_store_pages.csv

After running the code in sections 4, 5, and 6, the outputs of each are in the outputs folder. You can see each table and the linear regression chart made in there.
Inside the outputs folder are
- steam_disclosure_classification.csv
- steam_disclosure_regression.csv
- steam_disclosure_summary.csv
- steam_game_reviews.csv
- steam_reviews_by_disclosure.png


