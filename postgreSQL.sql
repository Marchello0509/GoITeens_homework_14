CREATE TABLE IF NOT EXISTS users (
    id_user SERIAL PRIMARY KEY,
    name_user TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS events (
    id_event SERIAL PRIMARY KEY,
    name_event TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS tickets (
    id_ticket SERIAL PRIMARY KEY,
    id_user INTEGER NOT NULL REFERENCES users(id_user) ON DELETE CASCADE,
    id_event INTEGER NOT NULL REFERENCES events(id_event) ON DELETE CASCADE,
    price NUMERIC NOT NULL
);

INSERT INTO users (name_user) VALUES 
('Марко'), 
('Ірина'), 
('Олег'), 
('Софія');

INSERT INTO events (name_event) VALUES 
('Концерт'), 
('Виставка'), 
('Театр');

INSERT INTO tickets (id_user, id_event, price) VALUES
(1, 1, 450),
(2, 1, 600),
(3, 1, 550),
(4, 1, 500),
(1, 1, 650),
(2, 1, 700),
(3, 2, 300),
(1, 2, 700),
(4, 2, 400),
(2, 2, 450),
(4, 3, 500),
(2, 3, 550),
(3, 3, 600),
(1, 3, 400),
(2, 3, 650),
(3, 3, 700);

SELECT t.id_ticket, u.name_user, e.name_event, t.price
FROM tickets t
JOIN users u ON t.id_user = u.id_user
JOIN events e ON t.id_event = e.id_event;

SELECT e.name_event, COUNT(*) AS sold_tickets
FROM tickets t
JOIN events e ON t.id_event = e.id_event
GROUP BY e.name_event
HAVING COUNT(*) > 5;

SELECT DISTINCT u.name_user, t.price, e.name_event
FROM tickets t
JOIN users u ON t.id_user = u.id_user
JOIN events e ON t.id_event = e.id_event
WHERE t.price > 500;