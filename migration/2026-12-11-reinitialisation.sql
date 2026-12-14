
CREATE TABLE sexe(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50)
);

INSERT INTO sexe (libelle) VALUES
('Masculin'),
('Féminin');

CREATE TABLE personne(
    id SERIAL PRIMARY KEY,
    nom VARCHAR (100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    dateNaissance DATE NOT NULL,
    id_sexe INT REFERENCES sexe(id),
    adresse VARCHAR(255) NOT NULL,
    telephone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(254) UNIQUE
);

CREATE TABLE patient(
    id SERIAL PRIMARY KEY,
    id_personne INT NOT NULL UNIQUE REFERENCES personne(id)
);

CREATE TABLE medecin(
    id SERIAL PRIMARY KEY,
    id_personne INT NOT NULL UNIQUE REFERENCES personne(id),
    specialite TEXT
);

CREATE TABLE utilisateur(
    id SERIAL PRIMARY KEY,
    id_personne INT REFERENCES personne(id),
    login VARCHAR(100) NOT NULL UNIQUE,
    mdp VARCHAR(100) NOT NULL,
    compte_actif BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE etablissement(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    adresse VARCHAR(255) NOT NULL,
    telephone VARCHAR(20) NOT NULL
);

CREATE TABLE consultation(
    id SERIAL PRIMARY KEY,
    id_etablissement INT NOT NULL REFERENCES etablissement(id),
    id_patient INT NOT NULL REFERENCES patient(id),
    id_medecin INT NOT NULL REFERENCES medecin(id),
    dateConsultation TIMESTAMP NOT NULL,
    motif VARCHAR(255) NOT NULL,
    diagnostic VARCHAR(255) NOT NULL
);

CREATE TABLE parametre (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE consultation_parametre (
    id SERIAL PRIMARY KEY,
    id_consultation INT NOT NULL REFERENCES consultation(id),
    id_parametre INT NOT NULL REFERENCES parametre(id),
    valeur VARCHAR(100) NOT NULL
);

CREATE TABLE medicaments(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL
);

CREATE TABLE ordonnance(
    id SERIAL PRIMARY KEY,
    id_consultation INT NOT NULL REFERENCES consultation(id),
    id_medecin INT NOT NULL REFERENCES medecin(id),
    dateOrdonnance TIMESTAMP NOT NULL
);

CREATE TABLE ordonnance_details(
    id SERIAL PRIMARY KEY,
    id_ordonnance INT REFERENCES ordonnance(id),
    id_medicament INT REFERENCES medicaments(id),
    jours INT NOT NULL,
    posologie TEXT
);


INSERT INTO personne(nom,prenom,dateNaissance,id_sexe,adresse,telephone,email) VALUES
('Doe', 'John', '1980-01-15', 1, '123 Main St', '555-1234', 'john.doe@example.com');

INSERT INTO personne(nom,prenom,dateNaissance,id_sexe,adresse,telephone,email) VALUES
('Med', 'Medecin', '1990-02-10', 1, 'Malaza', '555-1134', 'medecin.@gmail.com');

INSERT INTO patient(id_personne) VALUES
((SELECT id FROM personne WHERE nom='Doe' AND prenom='John'));

INSERT INTO medecin(id_personne,specialite) VALUES
(2,'Generaliste');

INSERT INTO utilisateur(id_personne,login,mdp,compte_actif) VALUES
(1,'johndoe','123456',TRUE);

INSERT INTO utilisateur(id_personne,login,mdp,compte_actif) VALUES
(2,'medecin','123456',TRUE);