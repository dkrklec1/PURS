-- 4. ZADATAK: Stvaranje tablice korisnik i unos podataka
DROP TABLE IF EXISTS korisnik;

CREATE TABLE korisnik (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ime CHAR(50) NOT NULL,
    prezime CHAR(50) NOT NULL,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(50) NOT NULL,
    id_ovlasti INT,
    FOREIGN KEY (id_ovlasti) REFERENCES ovlasti(id) ON UPDATE CASCADE ON DELETE SET NULL
);

INSERT INTO korisnik (ime, prezime, username, password, id_ovlasti) VALUES
    ('Milena', 'Grgić', 'mgrgic', 'lozinka', 2),
    ('Jelena', 'Buršić', 'jbursic', 'password', 2),
    ('Dejan', 'Resman', 'dresman', 'J4s4m4dm1n', 1),
    ('Ivan', 'Horvat', 'ihrovat', 'M4st3rC0ntr0l', 1),
    ('Marko', 'Milić', 'mmilic', 'mmilic04', 2),
    ('Sandra', 'Mladenić', 'smladenic', 'tetris', 1);

-- Provjera upisanih podataka
SELECT * FROM korisnik;
