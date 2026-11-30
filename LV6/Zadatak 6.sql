DROP TABLE IF EXISTS korisnicke_vlage;
DROP TABLE IF EXISTS vlaga;
CREATE TABLE vlaga (
    id INT PRIMARY KEY AUTO_INCREMENT,
    datum DATE NOT NULL,
    vrijednost INT
);

INSERT INTO vlaga (datum, vrijednost) VALUES
    ('2025-09-10', 45),
    ('2025-10-26', 52),
    ('2025-11-25', 60),
    ('2025-11-29', 55);

CREATE TABLE korisnicke_vlage (
    id_korisnika INT NOT NULL,
    id_vlage INT NOT NULL,
    FOREIGN KEY (id_korisnika) REFERENCES korisnik(id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_vlage) REFERENCES vlaga(id) ON UPDATE CASCADE ON DELETE CASCADE,
    PRIMARY KEY (id_korisnika, id_vlage)
);

INSERT INTO korisnicke_vlage (id_korisnika, id_vlage) VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (1, 2),
    (2, 2),
    (1, 3);

-- Provjera upisanih podataka
SELECT * FROM vlaga;
SELECT * FROM korisnicke_vlage;