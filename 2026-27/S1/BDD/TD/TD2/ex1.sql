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
	
);