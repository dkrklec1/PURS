-- 3. ZADATAK: Stvaranje tablice ovlasti i unos podataka
DROP TABLE IF EXISTS ovlasti;

CREATE TABLE ovlasti (
    id INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL
);

INSERT INTO ovlasti (naziv) VALUES
    ('Administrator'),
    ('Korisnik');

-- Provjera upisanih podataka
SELECT * FROM ovlasti;