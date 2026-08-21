-- SQL learning playground
-- Works with SQLite: sqlite3 :memory: < example.sql

DROP TABLE IF EXISTS todos;
CREATE TABLE todos (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    done INTEGER NOT NULL DEFAULT 0,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO todos (title, done) VALUES
    ('Learn SELECT', 1),
    ('Practice WHERE', 0),
    ('Build a query', 0);

SELECT id, title, done FROM todos;
SELECT title FROM todos WHERE done = 0 ORDER BY id;
SELECT done, COUNT(*) AS amount FROM todos GROUP BY done;
UPDATE todos SET done = 1 WHERE title = 'Practice WHERE';
DELETE FROM todos WHERE id = 3;

-- Exercises:
-- 1. Add a priority column.
-- 2. Find all incomplete tasks.
-- 3. Add a second table and JOIN it to todos.
