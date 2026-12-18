DROP DATABASE IF EXISTS ex1;
CREATE DATABASE ex1;
USE ex1;

CREATE TABLE clients (
    numClient INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(20),
    prenom VARCHAR(20),
    ville VARCHAR(20)
);

CREATE TABLE produit (
    numProduit INT PRIMARY KEY AUTO_INCREMENT,
    designation VARCHAR(50),
    prix FLOAT
);

CREATE TABLE commande (
    PRIMARY KEY (numCommande, numProduit, numClient),
    numCommande INT AUTO_INCREMENT,
    quantite INT,
    annee INT,

    numProduit INT,
    numClient INT,
    FOREIGN KEY (numProduit) REFERENCES produit(numProduit),
    FOREIGN KEY (numClient) REFERENCES clients(numClient)
);

INSERT INTO clients (nom, prenom, ville) VALUES 
('Dupont', 'Pierre', 'Lille'),
('Bernier', 'Pascal', 'Marseille'),
('Martin', 'Michel', 'Paris'),
('Dubois', 'Bernard', NULL),
('Petit', 'Simon', 'Lyon')

INSERT INTO produit (designation, prix) VALUES
('Clavier1', 500),
('Clavier2', 700),
('souris1', 500),
('souris2', 1000),
('Ecrans', 2000),
('Unité', 2500)

INSERT INTO commande (`numCommande`, `numProduit`, `numClient`, quantite, annee) VALUES
(600, 2,1,100,2014),
(601, 2,2,100,2014),
(602, 4,1,500,2015),
(603, 4,4,1500,2012),
(604, 5,2,30,2013),
(605, 6,1,150,2010),
(606, 5,3,250,2010)

SELECT prix FROM produit WHERE `numProduit` = 2;
SELECT * FROM produit WHERE prix = 500; 
SELECT * FROM commande;
SELECT * FROM commande WHERE annee = 2014;
SELECT * FROM commande WHERE `numClient` = 1;
SELECT * FROM clients WHERE ville IS NULL;
UPDATE clients SET ville = 'Lyon' WHERE ville IS NULL;
SELECT * FROM commande 
    JOIN clients ON commande.numClient = clients.numClient
    WHERE clients.ville = 'Paris';

SELECT COUNT(*) AS nombre_commandes
    FROM commande
    JOIN clients ON commande.numClient = clients.numClient
    WHERE clients.ville = 'Lille';
SELECT SUM(prix) AS prix_total
    FROM produit
    WHERE designation LIKE 'Clavier%';
SELECT SUM(quantite) AS quantite_totale
    FROM commande
    WHERE numClient = 1;
SELECT AVG(quantite) AS moyenne_quantite
    FROM commande
    WHERE numProduit = 2;
SELECT MAX(quantite) AS quantite_maximale
    FROM commande
    WHERE annee = 2014
    AND numProduit = 2;
SELECT * FROM commande
    WHERE quantite = (
        SELECT MAX(quantite)
        FROM commande
    );
SELECT * FROM commande
    WHERE annee BETWEEN 2013 AND 2015
    AND quantite = (
        SELECT MIN(quantite)
        FROM commande
        WHERE annee BETWEEN 2013 AND 2015
    );
SELECT DISTINCT *
    FROM produit
    JOIN commande ON produit.numProduit = commande.numProduit
    JOIN clients ON commande.numClient = clients.numClient
    WHERE clients.ville = 'Lille';
SELECT *
    FROM clients
    ORDER BY ville ASC;
SELECT *
    FROM clients
    ORDER BY nom ASC;
SELECT annee, SUM(quantite) AS quantite_totale
    FROM commande
    GROUP BY annee
    ORDER BY annee ASC;
SELECT DISTINCT clients.ville
    FROM clients
    JOIN commande ON clients.numClient = commande.numClient
    WHERE commande.numProduit = 2;