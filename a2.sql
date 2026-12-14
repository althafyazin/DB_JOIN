
-- ==========================================
-- UST DAY 21 - ASSIGNMENT 2
-- Topic: LEFT JOIN and RIGHT JOIN
-- Database: library_practice
-- ==========================================

USE library_practice;


-- TASK 1:
-- Rewrite Assignment 1's books-to-reviews JOIN
-- as a LEFT JOIN so every book appears,
-- reviewed or not.

SELECT
    b.title AS book_title,
    r.rating
FROM books AS b
LEFT JOIN reviews AS r
    ON b.id = r.book_id;


-- Confirm the row count.

SELECT COUNT(*) AS left_join_count
FROM books AS b
LEFT JOIN reviews AS r
    ON b.id = r.book_id;

SELECT COUNT(*) AS inner_join_count
FROM books AS b
INNER JOIN reviews AS r
    ON b.id = r.book_id;

-- Explanation:
-- LEFT JOIN preserves every book.
-- Books without reviews have NULL in review columns.
-- Harry Potter appears twice because it has two reviews.
-- LEFT JOIN returns 8 rows, whereas INNER JOIN returns 5.


-- TASK 2:
-- Write LEFT JOIN + IS NULL to list ONLY
-- books with zero reviews.

SELECT
    b.title AS book_title
FROM books AS b
LEFT JOIN reviews AS r
    ON b.id = r.book_id
WHERE r.id IS NULL;


-- TASK 3:
-- Rewrite one query using RIGHT JOIN.

SELECT
    b.title AS book_title,
    r.rating
FROM reviews AS r
RIGHT JOIN books AS b
    ON r.book_id = b.id;


-- Rewrite it again using equivalent LEFT JOIN
-- with the table order swapped.

SELECT
    b.title AS book_title,
    r.rating
FROM books AS b
LEFT JOIN reviews AS r
    ON b.id = r.book_id;

-- Explanation:
-- Both queries produce the same result.
-- RIGHT JOIN preserves every row from the right table.
-- LEFT JOIN preserves every row from the left table.
-- Swapping the table order makes them equivalent.


-- STRETCH:
-- Chain LEFT JOIN across authors, books and reviews.
-- Return EVERY author, even those without books
-- or whose books have no reviews.

SELECT
    a.name AS author_name,
    b.title AS book_title,
    r.rating
FROM authors AS a
LEFT JOIN books AS b
    ON a.id = b.author_id
LEFT JOIN reviews AS r
    ON b.id = r.book_id;


-- REFLECTION:
-- A question INNER JOIN cannot answer is:
-- Which books have not received any reviews?
-- INNER JOIN excludes books without matching reviews.
-- LEFT JOIN with WHERE r.id IS NULL identifies
-- exactly those books.
