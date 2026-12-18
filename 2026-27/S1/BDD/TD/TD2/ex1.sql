DROP DATABASE IF EXISTS mediatheque;
CREATE DATABASE mediatheque;
USE mediatheque;

CREATE TABLE ouvrage (
	ISBN VARCHAR(255) PRIMARY KEY,
    titre VARCHAR(255),
    categorie VARCHAR(255),
    auteur VARCHAR(255),
    editeur VARCHAR(255),
    anneeEdition INT
);

CREATE TABLE exemplaire (
	numero INT PRIMARY KEY,
    dateAchat DATE,
    ouvrage VARCHAR(255) NOT NULL,
    FOREIGN KEY (ouvrage) REFERENCES ouvrage(ISBN)
);

CREATE TABLE emprunteur (
	numeroEmprunteur INT PRIMARY KEY,
    nomEmprunteur VARCHAR(255)
);

CREATE TABLE emprunter (
	numeroEmprunteur INT,
    numeroExemplaire INT,
    dateEmprunt DATE,
    PRIMARY KEY (numeroEmprunteur, numeroExemplaire),
    FOREIGN KEY (numeroEmprunteur) REFERENCES emprunteur(numeroEmprunteur),
    FOREIGN KEY (numeroExemplaire) REFERENCES exemplaire(numero)
);

ALTER TABLE ouvrage ADD CONSTRAINT chk_annee CHECK (anneeEdition BETWEEN 1600 AND 2024);
ALTER TABLE ouvrage ADD CONSTRAINT chk_isbn CHECK (ISBN LIKE '100%');
ALTER TABLE ouvrage ADD CONSTRAINT chk_categorie CHECK (categorie IN (
	'psychologie',
    'littérature moderne',
    'histoire',
    'théatre',
    'fable',
    'philosophie',
    'science',
    'science-fiction',
    'manga'
));

INSERT INTO ouvrage values (100312331, "le titre", "psychologie", "Victor Hugo", "l'éditeur", 1950);
INSERT INTO ouvrage values (100123456, "test", "psychologie", "test1", "test", 1900);
INSERT INTO ouvrage values (100123457, "test", "histoire", "test1", "test", 1900);
INSERT INTO ouvrage values (100123458, "Les Misérables", "littérature moderne", "test1", "test", 1900);

INSERT INTO exemplaire values (1, "2026-05-23", 100123458);
INSERT INTO exemplaire values (2, "2026-07-18", 100123458);
INSERT INTO exemplaire values (3, "2026-07-18", 100123458);

INSERT INTO emprunteur VALUES (1, "Robert");
INSERT INTO emprunteur VALUES (2, "Jacques Durand");

INSERT INTO emprunter VALUES (1, 1, "2026-12-15");
INSERT INTO emprunter VALUES (2, 2, "2023-10-10");
INSERT INTO emprunter VALUES (2, 3, "2021-10-10");

SELECT * FROM ouvrage WHERE auteur = 'Victor Hugo';

SELECT categorie, count(*) FROM ouvrage GROUP BY categorie;

SELECT * FROM exemplaire 
    WHERE ouvrage = (SELECT ISBN FROM ouvrage WHERE titre = 'Les Misérables') 
    ORDER BY dateAchat;

SELECT DISTINCT ouvrage.ISBN, ouvrage.titre, ouvrage.categorie, ouvrage.auteur, ouvrage.editeur, ouvrage.anneeEdition FROM ouvrage
    JOIN exemplaire ON ouvrage.ISBN = exemplaire.ouvrage
    JOIN emprunter ON emprunter.numeroExemplaire = exemplaire.numero
    JOIN emprunteur ON emprunteur.numeroEmprunteur = emprunter.numeroEmprunteur
    WHERE 
        (emprunter.dateEmprunt BETWEEN "2022-10-11" AND "2023-12-15")
        AND (emprunteur.nomEmprunteur = 'Jacques Durand')
    ;