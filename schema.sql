CREATE DATABASE IF NOT EXISTS polka_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE polka_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    price INT NOT NULL,
    image VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS favorites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_favorite (user_id, product_id)
);

INSERT INTO products (title, price, image) VALUES 
('Vintage Book', 1400, 'vintage.jpg'),
('Balwan', 900, 'balwan.jpg'),
('Friendzona', 200, 'friendzona.jpg'),
('Kuchnia ksiazkowa', 1700, 'kuchnia.jpg'),
('Niebo i piekło', 800, 'niebo.jpg'),
('Mietowa bajka', 1700, 'mietowa.jpg'),
('Polowanie na Owce', 1700, 'polowanie.jpg'),
('wszechswiat', 1500, 'wszechswiat.jpg'),
('OOF', 1200, 'oof.jpg'),
('las', 800, 'las.jpg'),
('wronie Gniazdo', 500, 'wronie.jpg'),
('Colision', 300, 'colision.jpg'),
('Opinia publiczna', 800, 'opinia.jpg'),
('Wielu ludzi ale', 500, 'wielu.jpg'),
('Ogien', 1800, 'ogien.jpg'),
('Dziś deszczowo', 670, 'dzis.jpg'),
('Krzycząca wiśnia wie', 750, 'krzyczaca.jpg'),
('Czego chca,', 800, 'czego.jpg'),
('Pusty', 900, 'pusty.jpg'),
('Teoria nieskończonych', 200, 'teoria.jpg'),
('Snowicze', 650, 'snowicze.jpg');

USE polka_db;
ALTER TABLE users ADD COLUMN username VARCHAR(255) NOT NULL AFTER id;

USE polka_db;
DESCRIBE users;
SELECT id, username, email FROM users;
