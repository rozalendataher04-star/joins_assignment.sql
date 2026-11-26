# SQL JOINS Assignment (Route)

Solution for the Route SQL JOINS assignment using **MySQL Workbench**.

## Database: `joins`
| Table | Columns |
|---|---|
| movies | movie_id (PK), title, budget |
| credits | credit_id (PK), movie_id (FK), person_name, role_type, character_name, department, gender, nationality, salary, credit_order |
| ratings | user_id + movie_id (PK), rating |

Relationships: `movies 1 ── ∞ credits`, `movies 1 ── ∞ ratings`

## Topics covered
INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN (emulated), anti-joins, UNION / UNION ALL, GROUP BY / HAVING, subqueries.

## Files
- `joins_assignment.sql` — schema + answers to all 15 questions

## How to run
1. Run the schema part in MySQL Workbench.
2. Import the CSVs (movies first, then credits and ratings).
3. Run each query.

## Expected Results & Notes

Results were verified against the provided CSV files (100 movies, 69 credits, 301 ratings).

| Query | Rows | Why |
|---|---|---|
| Q6, Q9, Q15 | 0 | Every one of the 100 movies has ratings, and no rating refers to a movie missing from `movies` |
| Q13 | 0 | The maximum number of distinct users per movie is 4, so no movie has more than 10 |
| Q14 | 49 | Movies whose average rating is above the overall average (≈ 4.36) |
| Q11, Q12 | 401 | 100 movie rows + 301 rating rows |

The queries are correct; the empty results come from the dataset itself, not from the SQL.

## Data Notes
- CSV headers differ from the diagram names, but the column order is the same (see the import comment in the `.sql` file).
- `user_id` alone is not unique in `ratings`, so the primary key is `(user_id, movie_id)`.
- Two different movies are both titled "gladiator" (ids 11 and 96), so Q3 keeps `movie_id` in the `DISTINCT`.
- MySQL has no `FULL JOIN`, so Q8 uses `LEFT JOIN ... UNION ... RIGHT JOIN`.
