-- 1. ZADATAK: Stvaranje i odabir baze podataka
DROP DATABASE IF EXISTS tvzvjezba;
CREATE DATABASE tvzvjezba;
USE tvzvjezba;

-- 2. ZADATAK: Stvaranje tablice temperatura i unos podataka
DROP TABLE IF EXISTS temperatura;

CREATE TABLE temperatura (
    id INT PRIMARY KEY AUTO_INCREMENT,
    datum_i_vrijeme DATETIME NOT NULL,
    vrijednost_temperature INT
);

INSERT INTO temperatura (datum_i_vrijeme, vrijednost_temperature) VALUES
    ('2025-09-10 10:23:45', 17),
    ('2025-10-26 17:52:13', 15),
    ('2025-11-25 12:06:56', 5),
    ('2025-11-29 16:15:14', 3);

-- Provjera upisanih podataka
SELECT * FROM temperatura;