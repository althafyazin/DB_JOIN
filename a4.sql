
-- ==========================================
-- UST DAY 21 - ASSIGNMENT 4
-- Topic: Aggregation, GROUP BY and HAVING
-- Database: library_practice
-- ==========================================

USE library_practice;


-- ==========================================
-- TASK 1: AGGREGATE FUNCTIONS
-- ==========================================

-- 1A. Write a query to find the total book count.

SELECT COUNT(*) AS total_books
FROM books;


-- 1B. Find the average rating across all reviews.

SELECT AVG(rating) AS average_rating
FROM reviews;


-- 1C. Find the earliest and latest published_year.

SELECT
    MIN(published_year) AS earliest_year,
    MAX(published_year) AS latest_year
FROM books;


-- 1D. Compare COUNT(*) and COUNT(rating).
-- Add a NULL rating row first if one does not exist.

INSERT INTO reviews (book_id, rating)
SELECT 4, NULL
WHERE NOT EXISTS (
    SELECT 1
    FROM reviews
    WHERE book_id = 4
    AND rating IS NULL
);

SELECT
    COUNT(*) AS total_review_rows,
    COUNT(rating) AS non_null_ratings
FROM reviews;

-- Explanation:
-- COUNT(*) counts all rows, including NULL values.
-- COUNT(rating) counts only non-NULL rating values.
-- Therefore, COUNT(*) is greater when NULL ratings exist.


-- ==========================================
-- TASK 2: GROUP BY AND HAVING
-- ==========================================

-- 2A. Join authors and books and group by author.
-- Display book_count and avg_published_year per author.

SELECT
    a.name AS author_name,
    COUNT(b.id) AS book_count,
    AVG(b.published_year) AS avg_published_year
FROM authors AS a
INNER JOIN books AS b
    ON a.id = b.author_id
GROUP BY a.id, a.name;


-- 2B. Only authors with MORE THAN ONE book.
-- First attempt using WHERE.
-- This query is deliberately incorrect.
-- Run separately to observe the MySQL error.

-- SELECT
--     a.name AS author_name,
--     COUNT(b.id) AS book_count
-- FROM authors AS a
-- INNER JOIN books AS b
--     ON a.id = b.author_id
-- WHERE COUNT(b.id) > 1
-- GROUP BY a.id, a.name;

-- Paste the exact MySQL error here:
-- ERROR: [Paste your actual MySQL error]


-- Correct query using HAVING.

SELECT
    a.name AS author_name,
    COUNT(b.id) AS book_count
FROM authors AS a
INNER JOIN books AS b
    ON a.id = b.author_id
GROUP BY a.id, a.name
HAVING COUNT(b.id) > 1;


-- 2C. Combine WHERE, GROUP BY, HAVING and ORDER BY.
--
-- WHERE: Only books published after 2000.
-- GROUP BY: Group books by author.
-- HAVING: Only authors with 2+ qualifying books.
-- ORDER BY: Sort by book_count descending.

SELECT
    a.name AS author_name,
    COUNT(b.id) AS book_count
FROM authors AS a
INNER JOIN books AS b
    ON a.id = b.author_id
WHERE b.published_year > 2000
GROUP BY a.id, a.name
HAVING COUNT(b.id) >= 2
ORDER BY book_count DESC;


-- ==========================================
-- STRETCH TASK
-- ==========================================

-- Use a DIFFERENT aggregate in HAVING than in SELECT.
-- Display book_count but filter authors using AVG(rating) > 4.

SELECT
    a.name AS author_name,
    COUNT(DISTINCT b.id) AS book_count
FROM authors AS a
INNER JOIN books AS b
    ON a.id = b.author_id
INNER JOIN reviews AS r
    ON b.id = r.book_id
GROUP BY a.id, a.name
HAVING AVG(r.rating) > 4;


-- ==========================================
-- REFLECTION
-- ==========================================

-- WHERE:
-- Filters individual books before grouping, keeping
-- only books published after 2000.

-- GROUP BY:
-- Groups the qualifying books according to their author.

-- HAVING:
-- Filters author groups, keeping only those with
-- at least two qualifying books.

-- ORDER BY:
-- Sorts the final result by book_count in descending order.
