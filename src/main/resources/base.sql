CREATE DATABASE forage;
\c forage;

CREATE TABLE Client (
    idClient SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    contact VARCHAR(100) NOT NULL
);

CREATE TABLE TypeDevis (
    idTypeDevis SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL
);

CREATE TABLE Demande (
    idDemande SERIAL PRIMARY KEY,
    idClient INTEGER NOT NULL,
    lieu VARCHAR(255),
    adresse TEXT,
    district VARCHAR(100),
    date DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_demande_client FOREIGN KEY (idClient) REFERENCES Client(idClient) ON DELETE RESTRICT
);

CREATE TABLE Devis (
    idDevis SERIAL PRIMARY KEY,
    idTypeDevis INTEGER NOT NULL,
    date DATE NOT NULL DEFAULT CURRENT_DATE,
    idDemande INTEGER NOT NUL
);

CREATE TABLE DetailsDevis (
    idDetailsDevis SERIAL PRIMARY KEY,
    idDevis INTEGER NOT NULL,
    libelle VARCHAR(255) NOT NULL,
    prix_unitaire DECIMAL(15, 2) NOT NULL DEFAULT 0,
    quantite INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT fk_details_devis FOREIGN KEY (idDevis) REFERENCES Devis(idDevis) ON DELETE CASCADE
);
CREATE TABLE Status (
    idStatus SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE DemandeStatus (
    idDemandeStatus SERIAL PRIMARY KEY,
    idDemande INTEGER NOT NULL,
    idStatus INTEGER NOT NULL,
    date DATE NOT NULL DEFAULT CURRENT_DATE
);
ALTER TABLE Demande 
ALTER COLUMN date TYPE TIMESTAMP;
INSERT INTO Status (libelle) VALUES 
('Cree'),
('Devis Etude Cree'),
('Devis Forage Cree'),
('Devis Etude Aprouve'),
('Devis Etude Rejete'),
('Devis Forage Aprouve'),
('Devis Forage Rejete'),
('Termine');
INSERT INTO TypeDevis (libelle) VALUES 
('Etude'),
('Forage');
-- -- 1. Insertion d'un Devis (lié au TypeDevis 1 et à la Demande 1)
-- INSERT INTO Devis (idTypeDevis, date, idDemande) 
-- VALUES (1, CURRENT_DATE, 2);

-- INSERT INTO DetailsDevis (idDevis, libelle, montant) VALUES 
-- (currval('devis_iddevis_seq'), 'Installation de la pompe', 1500.00),
-- (currval('devis_iddevis_seq'), 'Tuyauterie PVC 100m', 850.50),
-- (currval('devis_iddevis_seq'), 'Main d''œuvre forage', 2200.00),
-- (currval('devis_iddevis_seq'), 'Filtres et accessoires', 320.75);
