DROP DATABASE IF EXISTS mmorpg;
CREATE DATABASE mmorpg;
USE mmorpg;

CREATE TABLE factions (
	idFaction INT PRIMARY KEY AUTO_INCREMENT,
    nom_faction VARCHAR(255)
);

CREATE TABLE items (
	idItem INT PRIMARY KEY AUTO_INCREMENT,
    nomItem VARCHAR(255)
);

CREATE TABLE joueurs (
	login VARCHAR(255) PRIMARY KEY,
    mdp VARCHAR(255),
    
    idFaction INT,
    FOREIGN KEY (idFaction) REFERENCES factions(idFaction)
);

CREATE TABLE peuples (
	idPeuple INT PRIMARY KEY AUTO_INCREMENT,
    nom_peuple VARCHAR(255) UNIQUE,
    
	idItemSpecialite INT,
    FOREIGN KEY (idItemSpecialite) REFERENCES items(idItem)
);

CREATE TABLE reputation (
	reputation FLOAT,

	PRIMARY KEY (login, idPeuple),
	login VARCHAR(255),
    FOREIGN KEY (login) REFERENCES joueurs(login),
    
    idPeuple INT,
    FOREIGN KEY (idPeuple) REFERENCES peuples(idPeuple)
);

CREATE TABLE itemsPeuples (
	idPeuple INT,
    FOREIGN KEY (idPeuple) REFERENCES peuples(idPeuple),
    
    idItem INT,
    FOREIGN KEY (idItem) REFERENCES items(idItem),
    
    reputationMin FLOAT,
    prix FLOAT
);
