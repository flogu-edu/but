DROP DATABASE IF EXISTS Restaurant;
CREATE DATABASE Restaurant;

USE Restaurant;
 
CREATE TABLE Serveur (
    num_serveur INT PRIMARY KEY,
    prenom VARCHAR(50)
);
 
CREATE TABLE Table_Restaurant (
    num_table INT PRIMARY KEY,
    num_serveur INT NOT NULL,
    FOREIGN KEY (num_serveur) REFERENCES Serveur(num_serveur)
);
 
CREATE TABLE Commande (
    num_commande INT PRIMARY KEY,
    date_commande DATE,
    heure_commande TIME,
    montant_ttc DOUBLE,
    num_table INT,
    FOREIGN KEY (num_table) REFERENCES Table_Restaurant(num_table)
);
 
CREATE TABLE Consommation (
    num_consommation INT PRIMARY KEY,
    libelle VARCHAR(100),
    prix_unitaire INT
);
 
CREATE TABLE Contenir (
    num_commande INT,
    num_consommation INT,
    quantite INT,
    PRIMARY KEY (num_commande, num_consommation),
    FOREIGN KEY (num_commande) REFERENCES Commande(num_commande),
    FOREIGN KEY (num_consommation) REFERENCES Consommation(num_consommation)
);

ALTER TABLE Consommation ADD CONSTRAINT chk_categorie CHECK (libelle IN (
	'soda',
    'eau plate',
    'eau gazeuse',
    'pizza 4 fromages',
    'pizza fruits de mers',
    'pizza napolitaine',
    'fondant chocolat',
    'tiramisu'
));

ALTER TABLE consommation ADD CONSTRAINT unique_conso UNIQUE (libelle);

ALTER TABLE consommation MODIFY prix_unitaire DECIMAL(10,2);
ALTER TABLE commande MODIFY montant_ttc DECIMAL(10,2);

INSERT INTO Serveur (num_serveur, prenom) VALUES
(1, 'Lucas'),
(2, 'Emma'),
(3, 'Hugo'),
(4, 'Camille'),
(5, 'Nathan');

INSERT INTO Table_Restaurant (num_table, num_serveur) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 4),
(8, 5);

INSERT INTO Consommation (num_consommation, libelle, prix_unitaire) VALUES
(1, 'soda', 3.00),
(2, 'eau plate', 2.00),
(3, 'eau gazeuse', 2.50),
(4, 'pizza 4 fromages', 12.50),
(5, 'pizza fruits de mers', 14.00),
(6, 'pizza napolitaine', 11.00),
(7, 'fondant chocolat', 5.50),
(8, 'tiramisu', 6.00);

INSERT INTO Commande
(num_commande, date_commande, heure_commande, montant_ttc, num_table)
VALUES
(1, '2026-12-01', '12:00:00', 30.00, 1),
(2, '2026-12-01', '12:30:00', 25.50, 2),
(3, '2026-12-01', '13:00:00', 42.00, 3),
(4, '2026-12-02', '19:00:00', 34.00, 4),
(5, '2026-12-02', '19:30:00', 22.50, 5),
(6, '2026-12-03', '12:15:00', 45.00, 6),
(7, '2026-12-03', '20:00:00', 20.00, 7),
(8, '2026-12-04', '20:30:00', 39.50, 8),
(9, '2026-12-04', '21:00:00', 17.50, 1),
(10, '2026-12-05', '13:00:00', 28.00, 3),
(11, '2026-12-05', '19:00:00', 50.00, 2),
(12, '2026-12-06', '12:45:00', 16.50, 5);

INSERT INTO Contenir
(num_commande, num_consommation, quantite)
VALUES
-- Commande 1
(1, 1, 2),
(1, 4, 1),
(1, 7, 1),

-- Commande 2
(2, 2, 1),
(2, 5, 1),
(2, 1, 1),

-- Commande 3
(3, 4, 2),
(3, 3, 2),

-- Commande 4
(4, 6, 2),
(4, 8, 2),

-- Commande 5
(5, 5, 1),
(5, 2, 1),
(5, 7, 1),

-- Commande 6
(6, 4, 2),
(6, 5, 1),
(6, 1, 2),

-- Commande 7
(7, 6, 1),
(7, 8, 1),
(7, 2, 1),

-- Commande 8
(8, 5, 2),
(8, 7, 1),
(8, 3, 2),

-- Commande 9
(9, 4, 1),
(9, 8, 1),

-- Commande 10
(10, 6, 2),
(10, 1, 2),

-- Commande 11
(11, 4, 2),
(11, 5, 1),
(11, 8, 1),
(11, 1, 1),

-- Commande 12
(12, 6, 1),
(12, 7, 1);

SELECT * FROM Serveur;
SELECT * FROM Table_Restaurant;
SELECT * FROM Consommation;
SELECT * FROM Commande;
SELECT * FROM Contenir;