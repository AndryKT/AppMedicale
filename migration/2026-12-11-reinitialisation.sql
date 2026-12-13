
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
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(254)
);

CREATE TABLE type_user(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

INSERT INTO type_user (libelle) VALUES
('Médecin'),
('Patient');

CREATE TABLE utilisateur(
    id SERIAL PRIMARY KEY,
    id_personne INT REFERENCES personne(id),
    id_type_user INT REFERENCES type_user(id),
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
    id_etablissement INT REFERENCES etablissement(id),
    id_patient INT REFERENCES utilisateur(id),
    id_medecin INT REFERENCES utilisateur(id),
    dateConsultation TIMESTAMP NOT NULL,
    motif VARCHAR(255) NOT NULL,
    diagnostic VARCHAR(255) NOT NULL
);

CREATE TABLE medicaments(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL
);

CREATE TABLE ordonnance(
    id SERIAL PRIMARY KEY,
    id_consultation INT REFERENCES consultation(id),
    dateOrdonnance TIMESTAMP NOT NULL
);

CREATE TABLE ordonnance_details(
    id SERIAL PRIMARY KEY,
    id_ordonnance INT REFERENCES ordonnance(id),
    id_medicament INT REFERENCES medicaments(id),
    jours INT NOT NULL,
    posologie TEXT
);
