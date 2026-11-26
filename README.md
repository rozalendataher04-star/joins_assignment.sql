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
