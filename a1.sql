
-- ==========================================
-- UST DAY 21 - ASSIGNMENT 1
-- Topic: INNER JOIN
-- Database: library_practice
-- ==========================================

USE library_practice;


-- TASK 1: Two-table INNER JOIN
-- Display each book title with its author's name.

SELECT
    b.title AS book_title,
    a.name AS author_name
FROM books AS b
INNER JOIN authors AS a
    ON b.author_id = a.id;


-- TASK 2: Create reviews table

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    rating INT,
    FOREIGN KEY (book_id) REFERENCES books(id)
);


-- Insert sample reviews

INSERT INTO reviews (book_id, rating)
VALUES
(1, 5),
(1, 4),
(3, 4),
(6, 5),
(7, 3);


-- Display all reviews

SELECT * FROM reviews;


-- TASK 3: Three-table INNER JOIN
-- Combine authors, books and reviews.

SELECT
    b.title AS book_title,
    a.name AS author_name,
    r.rating
FROM books AS b
INNER JOIN authors AS a
    ON b.author_id = a.id
INNER JOIN reviews AS r
    ON r.book_id = b.id;


-- TASK 4: Compare row counts

-- Total number of books
SELECT COUNT(*) AS total_books
FROM books;

-- Total rows returned by three-table INNER JOIN
SELECT COUNT(*) AS joined_rows
FROM books AS b
INNER JOIN authors AS a
    ON b.author_id = a.id
INNER JOIN reviews AS r
    ON r.book_id = b.id;


-- REFLECTION:
-- The INNER JOIN returns 5 rows instead of 7 because three
-- books have no matching records in the reviews table.
-- Those books are excluded by INNER JOIN.
-- Harry Potter has two reviews, so it appears twice.
-- Therefore, the JOIN returns one row per matching
-- book-review combination, not one row per book.


-- STRETCH TASK:
-- Check whether each book has at least one review
-- without using GROUP BY.

SELECT
    b.title AS book_title,
    EXISTS (
        SELECT 1
        FROM reviews AS r
        WHERE r.book_id = b.id
    ) AS has_reviews
FROM books AS b;
