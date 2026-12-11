DROP DATABASE IF EXISTS OGE;
CREATE DATABASE OGE;
USE OGE;
 
CREATE TABLE Filiere (
    IdFiliere INT PRIMARY KEY,
    NomFiliere VARCHAR(50)
);

CREATE TABLE AnneeFiliere (
    IdentifiantAnnee INT PRIMARY KEY,
    LibelleAnnee VARCHAR(50),
    IdFiliere INT,
    FOREIGN KEY (IdFiliere) REFERENCES Filiere(IdFiliere)
);

CREATE TABLE Etudiant (
    NumEtudiant INT PRIMARY KEY,
    Nom VARCHAR(50),
    Prenom VARCHAR(50),
    DateNaissance DATE,
    AdresseP VARCHAR(50),
    AdresseMail VARCHAR(50),
    Telephone CHAR(50)
);

CREATE TABLE Enseignant (
    Numen INT PRIMARY KEY,
    Nom VARCHAR(50),
    Prenom VARCHAR(50),
    AdressePro VARCHAR(50),
    AdresseMail VARCHAR(50),
    TelephoneBureau CHAR(50)
);

CREATE TABLE SAE (
    IdentifiantSAE INT PRIMARY KEY,
    NomSAE VARCHAR(50),
    CM INT,
    TD INT,
    TP INT,
    Projet INT,
    Semestre INT,
    IdentifiantAnnee INT,
    FOREIGN KEY (IdentifiantAnnee) REFERENCES AnneeFiliere(IdentifiantAnnee)
);

CREATE TABLE Ressource (
    IdRessource INT PRIMARY KEY,
    NomRessource VARCHAR(50),
    CM INT,
    TD INT,
    TP INT,
    Semestre VARCHAR(50),
    IdentifiantAnnee INT,
    FOREIGN KEY (IdentifiantAnnee) REFERENCES AnneeFiliere(IdentifiantAnnee)
);

CREATE TABLE SInscrire (
    NumEtudiant INT,
    IdentifiantAnnee INT,
    dateInscription DATE,
    PRIMARY KEY (NumEtudiant, IdentifiantAnnee),
    FOREIGN KEY (NumEtudiant) REFERENCES Etudiant(NumEtudiant),
    FOREIGN KEY (IdentifiantAnnee) REFERENCES AnneeFiliere(IdentifiantAnnee)
);

CREATE TABLE IntervenirSAE (
    Numen INT,
    IdentifiantSAE INT,
    PRIMARY KEY (Numen, IdentifiantSAE),
    FOREIGN KEY (Numen) REFERENCES Enseignant(Numen),
    FOREIGN KEY (IdentifiantSAE) REFERENCES SAE(IdentifiantSAE)
);

CREATE TABLE IntervenirRessource (
    Numen INT,
    IdRessource INT,
    PRIMARY KEY (Numen, IdRessource),
    FOREIGN KEY (Numen) REFERENCES Enseignant(Numen),
    FOREIGN KEY (IdRessource) REFERENCES Ressource(IdRessource)
);

CREATE TABLE PasserOralSAE (
    NumEtudiant INT,
    IdentifiantSAE INT,
    DatePublication DATE,
    Note DOUBLE,
    PRIMARY KEY (NumEtudiant, IdentifiantSAE),
    FOREIGN KEY (NumEtudiant) REFERENCES Etudiant(NumEtudiant),
    FOREIGN KEY (IdentifiantSAE) REFERENCES SAE(IdentifiantSAE)
);

CREATE TABLE PasserEpreuveRes (
    NumEtudiant INT,
    Numen INT,
    IdRessource INT,
    TypeEpreuve VARCHAR(50),
    DatePublication VARCHAR(50),
    Note DOUBLE,
    PRIMARY KEY (NumEtudiant, Numen, IdRessource),
    FOREIGN KEY (NumEtudiant) REFERENCES Etudiant(NumEtudiant),
    FOREIGN KEY (Numen) REFERENCES Enseignant(Numen),
    FOREIGN KEY (IdRessource) REFERENCES Ressource(IdRessource)
);

ALTER TABLE Filiere ADD CONSTRAINT chk_nom CHECK (NomFiliere LIKE 'BUT _ %');
ALTER TABLE Ressource ADD CONSTRAINT chk_nom CHECK (NomRessource LIKE 'R_.__');
ALTER TABLE SAE ADD CONSTRAINT chk_nom CHECK (NomSAE LIKE 'SAE_.__');
ALTER TABLE PasserEpreuveRes ADD CONSTRAINT chk_type CHECK (TypeEpreuve IN(
	'théorique',
    'pratique'
));
ALTER TABLE PasserEpreuveRes MODIFY Note DECIMAL(4,2);
ALTER TABLE PasserOralSAE MODIFY Note DECIMAL(4,2);
ALTER TABLE Enseignant ADD CONSTRAINT chk_tel CHECK (TelephoneBureau LIKE '__-__-__-__-__');
ALTER TABLE Etudiant ADD CONSTRAINT chk_tel CHECK (Telephone LIKE '__-__-__-__-__');

INSERT INTO Filiere (IdFiliere, NomFiliere) VALUES
(1, 'BUT 1 Informatique'),
(2, 'BUT 1 GEA');

INSERT INTO AnneeFiliere
(IdentifiantAnnee, LibelleAnnee, IdFiliere) VALUES
(1, 'Première année', 1),
(2, 'Deuxième année', 1),
(3, 'Première année', 2),
(4, 'Deuxième année', 2);

INSERT INTO Etudiant
(NumEtudiant, Nom, Prenom, DateNaissance, AdresseP, AdresseMail, Telephone)
VALUES
(1001, 'Martin', 'Lucas', '2005-03-12', 'Nevers', 'lucas.martin@mail.fr', '06-12-34-56-78'),
(1002, 'Bernard', 'Emma', '2004-07-22', 'Moulins', 'emma.bernard@mail.fr', '06-23-45-67-89'),
(1003, 'Petit', 'Hugo', '2005-01-15', 'Bourges', 'hugo.petit@mail.fr', '06-34-56-78-90'),
(1004, 'Robert', 'Chloe', '2004-11-08', 'Nevers', 'chloe.robert@mail.fr', '06-45-67-89-01'),
(1005, 'Richard', 'Nathan', '2005-05-19', 'Dijon', 'nathan.richard@mail.fr', '06-56-78-90-12'),
(1006, 'Durand', 'Lea', '2004-09-30', 'Vichy', 'lea.durand@mail.fr', '06-67-89-01-23'),
(1007, 'Moreau', 'Tom', '2005-02-14', 'Nevers', 'tom.moreau@mail.fr', '06-78-90-12-34'),
(1008, 'Simon', 'Camille', '2004-12-03', 'Moulins', 'camille.simon@mail.fr', '06-89-01-23-45');

INSERT INTO Enseignant
(Numen, Nom, Prenom, AdressePro, AdresseMail, TelephoneBureau)
VALUES
(1, 'Lefevre', 'Pierre', 'IUT Nevers', 'p.lefevre@univ.fr', '03-86-12-34-56'),
(2, 'Garcia', 'Sophie', 'IUT Nevers', 's.garcia@univ.fr', '03-86-23-45-67'),
(3, 'Roux', 'Thomas', 'IUT Nevers', 't.roux@univ.fr', '03-86-34-56-78'),
(4, 'Fournier', 'Julie', 'IUT Nevers', 'j.fournier@univ.fr', '03-86-45-67-89'),
(5, 'Girard', 'Antoine', 'IUT Nevers', 'a.girard@univ.fr', '03-86-56-78-90');

INSERT INTO SAE
(IdentifiantSAE, NomSAE, CM, TD, TP, Projet, Semestre, IdentifiantAnnee)
VALUES
(1, 'SAE1.01', 2, 4, 6, 10, 1, 1),
(2, 'SAE1.02', 2, 2, 8, 12, 1, 1),
(3, 'SAE1.03', 1, 3, 6, 8, 1, 1),
(4, 'SAE2.01', 2, 4, 8, 12, 2, 1),
(5, 'SAE2.02', 2, 2, 6, 10, 2, 1),
(6, 'SAE3.01', 2, 4, 8, 15, 3, 2),
(7, 'SAE3.02', 1, 3, 6, 10, 3, 2),
(8, 'SAE1.04', 2, 2, 4, 8, 1, 3);

INSERT INTO Ressource
(IdRessource, NomRessource, CM, TD, TP, Semestre, IdentifiantAnnee)
VALUES
(1, 'R1.01', 10, 10, 15, '1', 1),
(2, 'R1.02', 8, 12, 10, '1', 1),
(3, 'R1.03', 12, 8, 10, '1', 1),
(4, 'R2.01', 10, 10, 15, '2', 1),
(5, 'R2.02', 8, 12, 10, '2', 1),
(6, 'R3.01', 10, 10, 15, '3', 2),
(7, 'R3.02', 8, 10, 12, '3', 2),
(8, 'R1.04', 10, 10, 10, '1', 3);

INSERT INTO SInscrire
(NumEtudiant, IdentifiantAnnee, dateInscription)
VALUES
(1001, 1, '2026-09-01'),
(1002, 1, '2026-09-01'),
(1003, 1, '2026-09-02'),
(1004, 1, '2026-09-02'),
(1005, 2, '2026-09-01'),
(1006, 2, '2026-09-01'),
(1007, 3, '2026-09-03'),
(1008, 3, '2026-09-03');

INSERT INTO IntervenirSAE (Numen, IdentifiantSAE) VALUES
(1, 1),
(2, 1),
(3, 2),
(1, 3),
(4, 4),
(2, 5),
(3, 6),
(5, 7),
(4, 8);

INSERT INTO IntervenirRessource (Numen, IdRessource) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(1, 6),
(2, 7),
(5, 8);

INSERT INTO PasserOralSAE
(NumEtudiant, IdentifiantSAE, DatePublication, Note)
VALUES
(1001, 1, '2026-12-01', 0.15),
(1002, 1, '2026-12-01', 0.17),
(1003, 2, '2026-12-02', 0.12),
(1004, 3, '2026-12-02', 0.18),
(1001, 4, '2026-12-05', 0.14),
(1002, 4, '2026-12-05', 0.16),
(1005, 6, '2026-12-06', 0.13),
(1006, 7, '2026-12-06', 0.19),
(1007, 8, '2026-12-07', 0.11),
(1008, 8, '2026-12-07', 0.15);

INSERT INTO PasserEpreuveRes
(NumEtudiant, Numen, IdRessource, TypeEpreuve, DatePublication, Note)
VALUES
(1001, 1, 1, 'théorique', '2026-10-15', 0.14),
(1002, 1, 1, 'théorique', '2026-10-15', 0.16),
(1003, 2, 2, 'pratique', '2026-10-20', 0.18),
(1004, 3, 3, 'théorique', '2026-10-22', 0.12),
(1001, 2, 2, 'pratique', '2026-11-05', 0.17),
(1002, 3, 3, 'pratique', '2026-11-05', 0.13),
(1005, 1, 6, 'théorique', '2026-11-10', 0.15),
(1006, 2, 7, 'pratique', '2026-11-12', 0.19),
(1007, 5, 8, 'théorique', '2026-11-15', 0.11),
(1008, 5, 8, 'pratique', '2026-11-15', 0.16);

SELECT * FROM Filiere;
SELECT * FROM AnneeFiliere;
SELECT * FROM Etudiant;
SELECT * FROM Enseignant;
SELECT * FROM SAE;
SELECT * FROM Ressource;
SELECT * FROM SInscrire;
SELECT * FROM IntervenirSAE;
SELECT * FROM IntervenirRessource;
SELECT * FROM PasserOralSAE;
SELECT * FROM PasserEpreuveRes;