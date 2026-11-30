-- 5. ZADATAK: Stvaranje tablice korisnicke_temperature i unos podataka
DROP TABLE IF EXISTS korisnicke_temperature;

CREATE TABLE korisnicke_temperature (
    id_korisnika INT NOT NULL,
    id_temperature INT NOT NULL,
    FOREIGN KEY (id_korisnika) REFERENCES korisnik(id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_temperature) REFERENCES temperatura(id) ON UPDATE CASCADE ON DELETE CASCADE,
    PRIMARY KEY (id_korisnika, id_temperature)
);

INSERT INTO korisnicke_temperature (id_korisnika, id_temperature) VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (1, 2),
    (2, 2),
    (1, 3);

-- Provjera upisanih podataka
SELECT * FROM korisnicke_temperature;