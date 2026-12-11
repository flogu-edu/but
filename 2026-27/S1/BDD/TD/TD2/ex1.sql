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

INSERT INTO ouvrage values (100123456, "test", "psychologie", "test1", "test", 1900);