DROP DATABASE IF EXISTS GestionHopital;
CREATE DATABASE GestionHopital;
USE GestionHopital;

CREATE TABLE Employe (
    IdEmploye INT PRIMARY KEY AUTO_INCREMENT,
    Nom VARCHAR(50),
    Prenom VARCHAR(50),
    Adresse VARCHAR(50),
    NumeroTelephone VARCHAR(50)
);

CREATE TABLE Docteur (
    IdEmploye INT PRIMARY KEY,
    Specialite VARCHAR(50),

    FOREIGN KEY (IdEmploye) REFERENCES Employe(IdEmploye)
);

CREATE TABLE Service (
    CodeS INT PRIMARY KEY AUTO_INCREMENT,
    Noms VARCHAR(50),
    Batiment VARCHAR(50),

    IdDocteur INT NOT NULL UNIQUE,

    FOREIGN KEY (IdDocteur) REFERENCES Docteur(IdEmploye)
);

CREATE TABLE Infirmier (
    IdEmploye INT PRIMARY KEY,
    Rotation DOUBLE,
    Salaire DOUBLE,

    CodeS INT NOT NULL,

    FOREIGN KEY (IdEmploye) REFERENCES Employe(IdEmploye),

    FOREIGN KEY (CodeS) REFERENCES Service(CodeS)
);

CREATE TABLE Surveillant (
    IdEmploye INT PRIMARY KEY,

    FOREIGN KEY (IdEmploye) REFERENCES Infirmier(IdEmploye)
);

CREATE TABLE Salle (
    NumeroSalle INT PRIMARY KEY,
    NombreLits INT,

    IdSurveillant INT NOT NULL UNIQUE,

    CodeS INT NOT NULL,

    FOREIGN KEY (IdSurveillant) REFERENCES Surveillant(IdEmploye),

    FOREIGN KEY (CodeS) REFERENCES Service(CodeS)
);

CREATE TABLE Malade (
    NumeroM INT PRIMARY KEY AUTO_INCREMENT,
    NomM VARCHAR(50),
    PrenomM VARCHAR(50),
    AdresseM VARCHAR(50),
    TelephoneM INT
);

CREATE TABLE Soigner (
    IdDocteur INT,
    NumeroM INT,

    PRIMARY KEY (IdDocteur, NumeroM),

    FOREIGN KEY (IdDocteur) REFERENCES Docteur(IdEmploye),

    FOREIGN KEY (NumeroM) REFERENCES Malade(NumeroM)
);

CREATE TABLE EtreHospitalise (
    IdHospitalisation INT PRIMARY KEY AUTO_INCREMENT,
    NumeroLit INT,
    Diagnostic VARCHAR(50),
    DateHospitalisation DATE,

    NumeroSalle INT NOT NULL,
    NumeroM INT NOT NULL,

    FOREIGN KEY (NumeroSalle) REFERENCES Salle(NumeroSalle),

    FOREIGN KEY (NumeroM) REFERENCES Malade(NumeroM)
);

ALTER TABLE Infirmier ADD CONSTRAINT chk_rotation CHECK (Rotation BETWEEN 35 AND 49);
ALTER TABLE Salle ADD CONSTRAINT chk_lits CHECK (NombreLits <= 15);
ALTER TABLE Service ADD CONSTRAINT chk_batiment CHECK (Batiment IN (
	'Louis Pasteur',
    'Charles Nicolle',
    'Alexander Fleming',
    'Marie Curie'
));

INSERT INTO Employe
(Nom, Prenom, Adresse, NumeroTelephone)
VALUES
('Martin', 'Lucas', 'Nevers', '0612345678'),
('Bernard', 'Emma', 'Moulins', '0623456789'),
('Petit', 'Hugo', 'Bourges', '0634567890'),
('Robert', 'Chloe', 'Dijon', '0645678901'),
('Richard', 'Nathan', 'Nevers', '0656789012'),
('Durand', 'Lea', 'Vichy', '0667890123'),
('Moreau', 'Tom', 'Nevers', '0678901234'),
('Simon', 'Camille', 'Moulins', '0689012345'),
('Laurent', 'Paul', 'Dijon', '0690123456'),
('Michel', 'Julie', 'Nevers', '0601020304'),
('Garcia', 'Antoine', 'Bourges', '0610203040'),
('Roux', 'Sarah', 'Moulins', '0620304050');

INSERT INTO Docteur (IdEmploye, Specialite)
VALUES
(1, 'Cardiologie'),
(2, 'Pediatrie'),
(3, 'Neurologie'),
(4, 'Chirurgie');

INSERT INTO Service (Noms, Batiment, IdDocteur)
VALUES
('Cardiologie', 'Louis Pasteur', 1),
('Pediatrie', 'Charles Nicolle', 2),
('Neurologie', 'Alexander Fleming', 3),
('Chirurgie', 'Marie Curie', 4);

INSERT INTO Infirmier (IdEmploye, Rotation, Salaire, CodeS)
VALUES
(5, 35, 2200, 1),
(6, 42, 2400, 2),
(7, 45, 2500, 3),
(8, 49, 2600, 4),
(9, 38, 2300, 1),
(10, 40, 2350, 2);

INSERT INTO Surveillant (IdEmploye)
VALUES
(5),
(6),
(7),
(8);

INSERT INTO Salle (NumeroSalle, NombreLits, IdSurveillant, CodeS)
VALUES
(101, 10, 5, 1),
(102, 8, 6, 2),
(201, 12, 7, 3),
(202, 15, 8, 4);

INSERT INTO Malade
(NomM, PrenomM, AdresseM, TelephoneM)
VALUES
('Leroy', 'Jean', 'Nevers', 061234567),
('Morel', 'Sophie', 'Moulins', 062345678),
('Fournier', 'Paul', 'Dijon', 063456789),
('Girard', 'Marie', 'Bourges', 064567890),
('Andre', 'Thomas', 'Nevers', 065678901),
('Mercier', 'Julie', 'Vichy', 066789012),
('Dupont', 'Antoine', 'Moulins', 067890123),
('Lambert', 'Emma', 'Dijon', 068901234);

INSERT INTO Soigner (IdDocteur, NumeroM)
VALUES
(1, 1),
(1, 3),
(1, 5),
(2, 2),
(2, 4),
(2, 8),
(3, 3),
(3, 6),
(3, 7),
(4, 1),
(4, 5),
(4, 8);

INSERT INTO EtreHospitalise
(NumeroLit, Diagnostic, DateHospitalisation, NumeroSalle, NumeroM)
VALUES
(1, 'Probleme cardiaque', '2026-10-01', 101, 1),
(2, 'Hypertension', '2026-10-03', 101, 3),
(1, 'Grippe', '2026-10-05', 102, 2),
(2, 'Infection', '2026-10-08', 102, 4),
(1, 'Migraine', '2026-10-10', 201, 6),
(2, 'Trouble neurologique', '2026-10-12', 201, 7),
(1, 'Fracture', '2026-10-15', 202, 5),
(2, 'Operation', '2026-10-18', 202, 8),
(3, 'Controle cardiaque', '2026-11-01', 101, 1),
(3, 'Suivi pediatrique', '2026-11-05', 102, 2);

SELECT * FROM Employe;
SELECT * FROM Docteur;
SELECT * FROM Service;
SELECT * FROM Infirmier;
SELECT * FROM Surveillant;
SELECT * FROM Salle;
SELECT * FROM Malade;
SELECT * FROM Soigner;
SELECT * FROM EtreHospitalise;