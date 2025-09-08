-- SQLite
CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    registration_date DATE DEFAULT (DATE('now'))
);

CREATE TABLE authors (
    author_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    birth_year INTEGER
);

CREATE TABLE genres (
    genre_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE books (
    book_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    publish_year INTEGER,
    author_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id) ON DELETE CASCADE
);

CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    rating INTEGER CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATE DEFAULT (DATE('now')),
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
);

-- Пример данных для Users
INSERT INTO Users (name, email, password) VALUES
('Иван Иванов', 'ivan@example.com', 'pass123'),
('Мария Петрова', 'maria@example.com', 'mypass'),
('Алексей Смирнов', 'alex@example.com', 'alexpass');

-- Пример данных для authors
INSERT INTO authors (full_name, birth_year) VALUES
('Лев Толстой', 1828),
('Федор Достоевский', 1821),
('Агата Кристи', 1890);

-- Пример данных для genres
INSERT INTO genres (name) VALUES
('Роман'),
('Детектив'),
('Фантастика');

-- Пример данных для books
INSERT INTO books (title, publish_year, author_id, genre_id) VALUES
('Война и мир', 1869, 1, 1),
('Преступление и наказание', 1866, 2, 1),
('Убийство в Восточном экспрессе', 1934, 3, 2);

-- Пример данных для reviews
INSERT INTO reviews (user_id, book_id, rating, comment) VALUES
(1, 1, 5, 'Великолепный роман!')

