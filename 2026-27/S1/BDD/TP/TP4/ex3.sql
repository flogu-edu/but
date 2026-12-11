DROP DATABASE IF EXISTS fac;
CREATE DATABASE fac;
USE fac;

CREATE TABLE professeurs (
	idProfesseur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(50)
);

CREATE TABLE modules (
	idModule INT PRIMARY KEY AUTO_INCREMENT,
    nomModule VARCHAR(50)
);

CREATE TABLE groupes (
	idGroupe INT PRIMARY KEY AUTO_INCREMENT,
    nomGroupe VARCHAR(50) UNIQUE NOT NULL,
    
    profResponsable INT,
    FOREIGN KEY (profResponsable) REFERENCES professeurs(idProfesseur)
);

CREATE TABLE etudiants (
	idEtudiant INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    
    groupeEtudiant INT,
    FOREIGN KEY (groupeEtudiant) REFERENCES groupes(idGroupe),
    
    tuteur INT,
    FOREIGN KEY (tuteur) REFERENCES etudiants(idEtudiant)
);

CREATE TABLE cours (
	PRIMARY KEY (groupe, professeur, module),

	groupe INT,
    FOREIGN KEY (groupe) REFERENCES groupes(idGroupe),
    
    professeur INT,
    FOREIGN KEY (professeur) REFERENCES professeurs(idProfesseur),
    
    module INT,
    FOREIGN KEY (module) REFERENCES modules(idModule)
);

CREATE TABLE notes (
	idNote INT PRIMARY KEY AUTO_INCREMENT,
    note FLOAT,
    
    etudiant INT,
    FOREIGN KEY (etudiant) REFERENCES etudiants(idEtudiant),
    
    module INT,
    FOREIGN KEY (module) REFERENCES modules(idModule)
);
