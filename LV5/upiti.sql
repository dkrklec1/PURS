USE pursvjezbe;
SELECT * FROM temperatura;
SELECT * FROM ovlasti;
SELECT * FROM korisnik;
SELECT * FROM korisnicke_temperature;
# 3. Zadatak
# 1. ime i prezime korisnika čiji je id 2
SELECT ime, prezime FROM korisnik WHERE id = 2;

# 2. temperature veće ili jednake 20
SELECT * FROM temperatura WHERE vrijednost >= 20;

# 3. zadnja upisana temperatura
SELECT * FROM temperatura ORDER BY id DESC LIMIT 1;

# 4. svi podatci o korisniku 'kkolar' i lozinki '12ab'
SELECT * FROM korisnik WHERE username = 'kkolar' AND password = '12ab';
# 4. Zadatak
# 1. ime, prezime i naziv ovlasti spajanjem tablica korisnik i ovlasti
SELECT k.ime, k.prezime, o.naziv AS naziv_ovlasti
FROM korisnik k
JOIN ovlasti o ON k.id_ovlasti = o.id;

# 2. ime, prezime i vrijednost temperature spajanjem tablica korisnik, temperatura i korisnicke_temperature
SELECT k.ime, k.prezime, t.vrijednost AS vrijednost_temperature
FROM korisnik k
JOIN korisnicke_temperature kt ON k.id = kt.id_korisnika
JOIN temperatura t ON kt.id_temperature = t.id;

# 3. VIEW upita s nazivom popis_temperatura
CREATE OR REPLACE VIEW popis_temperatura AS
SELECT k.ime, k.prezime, t.vrijednost AS vrijednost_temperature
FROM korisnik k
JOIN korisnicke_temperature kt ON k.id = kt.id_korisnika
JOIN temperatura t ON kt.id_temperature = t.id;