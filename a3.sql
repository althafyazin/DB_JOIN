
-- ==========================================
-- UST DAY 21 - ASSIGNMENT 3
-- Topic: Self-Join
-- Database: library_practice
-- ==========================================

USE library_practice;


-- TASK 1:
-- Add a self-referencing foreign key to authors:
-- mentor_id INT NULL, referencing authors(id)
-- with ON DELETE SET NULL.

-- Run these ALTER statements only once.

ALTER TABLE authors
ADD COLUMN mentor_id INT NULL;

ALTER TABLE authors
ADD CONSTRAINT fk_authors_mentor
FOREIGN KEY (mentor_id)
REFERENCES authors(id)
ON DELETE SET NULL;


-- TASK 2:
-- Assign at least two mentor relationships using UPDATE.

-- George Orwell (id 2) is mentored by J.K. Rowling (id 1).
UPDATE authors
SET mentor_id = 1
WHERE id = 2;

-- J.R.R. Tolkien (id 3) is mentored by George Orwell (id 2).
UPDATE authors
SET mentor_id = 2
WHERE id = 3;


-- Verify the updated authors table.

SELECT * FROM authors;


-- Write a self-join listing each author
-- beside their mentor's name.

SELECT
    mentee.name AS author_name,
    mentor.name AS mentor_name
FROM authors AS mentee
LEFT JOIN authors AS mentor
    ON mentee.mentor_id = mentor.id;


-- TASK 3:
-- Attempt the same query WITHOUT aliases first.
-- Run separately to observe the ambiguity error.

-- SELECT name, name
-- FROM authors
-- JOIN authors
-- ON mentor_id = id;

-- Paste the exact MySQL error here:
-- ERROR: [Paste your actual MySQL error]


-- Correct query using two aliases.

SELECT
    mentee.name AS author_name,
    mentor.name AS mentor_name
FROM authors AS mentee
LEFT JOIN authors AS mentor
    ON mentee.mentor_id = mentor.id;


-- STRETCH:
-- Extend the self-join two levels deep.
-- Display author, mentor and mentor's mentor.

SELECT
    author.name AS author_name,
    mentor.name AS mentor_name,
    senior_mentor.name AS mentor_of_mentor
FROM authors AS author
LEFT JOIN authors AS mentor
    ON author.mentor_id = mentor.id
LEFT JOIN authors AS senior_mentor
    ON mentor.mentor_id = senior_mentor.id;


-- REFLECTION:
-- A self-join should use LEFT JOIN when mentor_id
-- is allowed to be NULL because some authors may
-- not have a mentor.
-- INNER JOIN would exclude authors without mentors.
