-- =====================================================
-- Route SQL JOINS Assignment  (MySQL / MySQL Workbench)
-- =====================================================

-- ---------- 1) Database & Tables ----------
CREATE DATABASE IF NOT EXISTS joins;
USE joins;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title    VARCHAR(100),
    budget   BIGINT
);

CREATE TABLE credits (
    credit_id      INT PRIMARY KEY,
    movie_id       INT,
    person_name    VARCHAR(255),
    role_type      VARCHAR(100),
    character_name VARCHAR(255),
    department     VARCHAR(100),
    gender         VARCHAR(20),
    nationality    VARCHAR(100),
    salary         BIGINT,
    credit_order   INT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

CREATE TABLE ratings (
    user_id  INT,
    movie_id INT,
    rating   DECIMAL(2,1),
    PRIMARY KEY (user_id, movie_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- ---------- 2) Import CSV files ----------
-- CSV headers differ from the diagram names, but the column ORDER is the same:
--   movies.csv         : id, title, budget
--   movie_credits.csv  : id, movie_id, person_name, role, character_name,
--                        credit_type, gender, country, pay, order_index
--   movie_ratings.csv  : user_id, movie_id, rating
-- In the Import Wizard map them by position (id->movie_id / credit_id,
-- role->role_type, credit_type->department, country->nationality,
-- pay->salary, order_index->credit_order).
-- character_name is empty for directors -> imports as NULL/empty, that's fine.
-- Note: user_id alone is NOT unique in the data, so ratings uses (user_id, movie_id) as PK.
-- Option A: Workbench -> right-click table -> "Table Data Import Wizard"
-- Option B (order matters: movies first, then credits & ratings):
-- LOAD DATA LOCAL INFILE 'path/movies.csv'  INTO TABLE movies
--   FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
--   LINES TERMINATED BY '\n' IGNORE 1 ROWS;
-- (same for credits.csv and ratings.csv)

-- ---------- 3) Questions ----------

-- Q1: All movie IDs that appear in ratings
SELECT DISTINCT movie_id
FROM ratings;

-- Q2: Movie titles with their ratings
SELECT m.title, r.rating
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id;

-- Q3: Titles and budgets of movies that have ratings
-- (movie_id kept in DISTINCT because 'gladiator' appears twice: ids 11 and 96)
SELECT DISTINCT m.movie_id, m.title, m.budget
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id;

-- Q4: Movies that appear in both Movies and Credits
SELECT DISTINCT m.movie_id, m.title
FROM movies m
INNER JOIN credits c ON m.movie_id = c.movie_id;

-- Q5: All movies and their ratings (including movies with no ratings)
SELECT m.movie_id, m.title, r.rating
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id;

-- Q6: Movies that have no ratings
SELECT m.movie_id, m.title
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL;

-- Q7: Movie title and average rating (including movies with no ratings)
SELECT m.title, AVG(r.rating) AS avg_rating
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title;

-- Q8: All movie IDs from Movies and Ratings, matched where possible
-- (MySQL has no FULL JOIN -> LEFT JOIN UNION RIGHT JOIN)
SELECT m.movie_id AS movies_movie_id, r.movie_id AS ratings_movie_id
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
UNION
SELECT m.movie_id, r.movie_id
FROM movies m
RIGHT JOIN ratings r ON m.movie_id = r.movie_id;

-- Q9: In Movies but not in Ratings, and in Ratings but not in Movies
SELECT m.movie_id, 'In Movies only' AS status
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL
UNION
SELECT DISTINCT r.movie_id, 'In Ratings only'
FROM ratings r
LEFT JOIN movies m ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL;

-- Q10: All movie IDs from Movies and Ratings WITHOUT duplicates
SELECT movie_id FROM movies
UNION
SELECT movie_id FROM ratings;

-- Q11: All movie IDs from Movies and Ratings INCLUDING duplicates
SELECT movie_id FROM movies
UNION ALL
SELECT movie_id FROM ratings;

-- Q12: All movie titles and all user IDs in a single column
SELECT title AS value FROM movies
UNION ALL
SELECT CAST(user_id AS CHAR) FROM ratings;

-- Q13: Movies rated by more than 10 different users
-- (returns 0 rows on this data: max is 4 users per movie)
SELECT m.movie_id, m.title, COUNT(DISTINCT r.user_id) AS users_count
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;

-- Q14: Movies whose average rating is higher than the overall average
SELECT m.movie_id, m.title, AVG(r.rating) AS avg_rating
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM ratings);

-- Q15: Movies that appear in Credits but have no ratings
SELECT DISTINCT m.movie_id, m.title
FROM movies m
INNER JOIN credits c ON m.movie_id = c.movie_id
LEFT JOIN ratings r ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL;
