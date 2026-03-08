-- Beispielabfragen zur Demonstration der Funktionalität
-- der Buchtausch-Datenbank

-- 1 Alle Bücher mit Autor anzeigen
SELECT b.title, a.name AS author
FROM book b
JOIN author a ON b.author_id = a.author_id;


-- 2 Verfügbare Bücher anzeigen
SELECT b.title, bc.copy_id
FROM book_copy bc
JOIN book b ON bc.book_id = b.book_id
WHERE bc.is_active = true;


-- 3 Aktive Ausleihen anzeigen
SELECT l.loan_id, u.name AS borrower, b.title
FROM loan l
JOIN user_account u ON l.borrower_user_id = u.user_id
JOIN book_copy bc ON l.copy_id = bc.copy_id
JOIN book b ON bc.book_id = b.book_id
WHERE l.status = 'active';


-- 4 Durchschnittliche Bewertung pro Buch
SELECT b.title, AVG(r.rating) AS avg_rating
FROM review r
JOIN book b ON r.book_id = b.book_id
GROUP BY b.title;


-- 5 Bücher eines bestimmten Genres
SELECT b.title, g.name AS genre
FROM book_genre bg
JOIN book b ON bg.book_id = b.book_id
JOIN genre g ON bg.genre_id = g.genre_id;