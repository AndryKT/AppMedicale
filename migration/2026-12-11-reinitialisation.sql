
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
    id_etablissement INT NOT NULL REFERENCES etablissement(id),
    id_patient INT NOT NULL REFERENCES utilisateur(id),
    id_medecin INT NOT NULL REFERENCES utilisateur(id),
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
    id_consultation INT NOT NULL REFERENCES consultation(id),
    id_medecin INT NOT NULL REFERENCES utilisateur(id),
    dateOrdonnance TIMESTAMP NOT NULL
);

CREATE TABLE ordonnance_details(
    id SERIAL PRIMARY KEY,
    id_ordonnance INT REFERENCES ordonnance(id),
    id_medicament INT REFERENCES medicaments(id),
    jours INT NOT NULL,
    posologie TEXT
);


-- ============================================
-- 1. SEXE
-- ============================================

INSERT INTO sexe (libelle) VALUES
('Masculin'),
('Féminin');


-- ============================================
-- 2. TYPE UTILISATEUR
-- ============================================

INSERT INTO type_user (libelle) VALUES
('Médecin'),
('Patient');


-- ============================================
-- 3. PERSONNES
-- 3 médecins + 10 patients
-- ============================================

INSERT INTO personne
(nom, prenom, dateNaissance, id_sexe, adresse, telephone, email)
VALUES
-- Médecins
('Rakoto', 'Jean', '1980-05-12', 1, 'Analamahitsy, Antananarivo', '0341200001', 'jean.rakoto@gmail.com'),
('Rabe', 'Marie', '1985-08-20', 2, 'Ambohibao, Antananarivo', '0341200002', 'marie.rabe@gmail.com'),
('Andria', 'Paul', '1975-03-15', 1, 'Ankorondrano, Antananarivo', '0341200003', 'paul.andria@gmail.com'),

-- Patients
('Rasolofonirina', 'Hery', '1995-02-10', 1, 'Ivandry, Antananarivo', '0341200004', 'hery@gmail.com'),
('Razanakoto', 'Sophie', '2000-06-25', 2, 'Ambohijatovo, Antananarivo', '0341200005', 'sophie@gmail.com'),
('Rakotomalala', 'David', '1992-11-08', 1, 'Behoririka, Antananarivo', '0341200006', 'david@gmail.com'),
('Rasoanaivo', 'Claire', '1988-09-17', 2, 'Ankadifotsy, Antananarivo', '0341200007', 'claire@gmail.com'),
('Andriamihaja', 'Luc', '1970-12-03', 1, 'Anosy, Antananarivo', '0341200008', 'luc@gmail.com'),
('Ravaka', 'Nadia', '2002-04-19', 2, 'Ampefiloha, Antananarivo', '0341200009', 'nadia@gmail.com'),
('Rakotoarisoa', 'Mickael', '1998-07-30', 1, 'Tanjombato, Antananarivo', '0341200010', 'mickael@gmail.com'),
('Randria', 'Fanja', '1990-01-14', 2, 'Isotry, Antananarivo', '0341200011', 'fanja@gmail.com'),
('Razafy', 'Tojo', '1983-10-22', 1, 'Andoharanofotsy, Antananarivo', '0341200012', 'tojo@gmail.com'),
('Ramanantsoa', 'Lalao', '1996-03-09', 2, 'Ankadikely, Antananarivo', '0341200013', 'lalao@gmail.com');


-- ============================================
-- 4. UTILISATEURS
-- Médecins : IDs 1 à 3
-- Patients : IDs 4 à 13
-- ============================================

INSERT INTO utilisateur
(id_personne, id_type_user, login, mdp, compte_actif)
VALUES
-- Médecins
(1, 1, 'medecin1', '123456', TRUE),
(2, 1, 'medecin2', '123456', TRUE),
(3, 1, 'medecin3', '123456', TRUE),

-- Patients
(4, 2, 'patient1', '123456', TRUE),
(5, 2, 'patient2', '123456', TRUE),
(6, 2, 'patient3', '123456', TRUE),
(7, 2, 'patient4', '123456', TRUE),
(8, 2, 'patient5', '123456', TRUE),
(9, 2, 'patient6', '123456', TRUE),
(10, 2, 'patient7', '123456', TRUE),
(11, 2, 'patient8', '123456', TRUE),
(12, 2, 'patient9', '123456', TRUE),
(13, 2, 'patient10', '123456', TRUE);


-- ============================================
-- 5. ETABLISSEMENTS
-- ============================================

INSERT INTO etablissement
(libelle, adresse, telephone)
VALUES
('Centre Médical Analamahitsy', 'Analamahitsy, Antananarivo', '0202200001'),
('Clinique Saint Jean', 'Ankorondrano, Antananarivo', '0202200002'),
('Centre Hospitalier Ampefiloha', 'Ampefiloha, Antananarivo', '0202200003');


-- ============================================
-- 6. MEDICAMENTS
-- ============================================

INSERT INTO medicaments (libelle, description)
VALUES
('Paracétamol 500mg', 'Antalgique et antipyrétique'),
('Amoxicilline 500mg', 'Antibiotique'),
('Ibuprofène 400mg', 'Anti-inflammatoire'),
('Vitamine C 1000mg', 'Complément vitaminique'),
('Oméprazole 20mg', 'Médicament utilisé contre les troubles gastriques'),
('Loratadine 10mg', 'Antihistaminique'),
('Metformine 500mg', 'Médicament utilisé dans le traitement du diabète de type 2'),
('Doliprane 1000mg', 'Antalgique et antipyrétique'),
('Cétirizine 10mg', 'Antihistaminique'),
('Fer 80mg', 'Supplément en fer');


-- ============================================
-- 7. CONSULTATIONS
-- id_patient : utilisateurs 4 à 13
-- id_medecin : utilisateurs 1 à 3
-- ============================================

INSERT INTO consultation
(id_etablissement, id_patient, id_medecin, dateConsultation, motif, diagnostic)
VALUES
(1, 4, 1, '2026-12-01 09:00:00', 'Maux de tête', 'Céphalées'),
(1, 5, 1, '2026-12-02 10:30:00', 'Fièvre et fatigue', 'Syndrome grippal'),
(2, 6, 2, '2026-12-03 14:00:00', 'Douleurs abdominales', 'Troubles gastriques'),
(2, 7, 2, '2026-12-04 08:30:00', 'Toux et éternuements', 'Rhinite allergique'),
(3, 8, 3, '2026-12-05 11:00:00', 'Douleurs articulaires', 'Douleurs articulaires à explorer'),
(3, 9, 3, '2026-12-06 15:00:00', 'Fatigue générale', 'Fatigue à explorer'),
(1, 10, 1, '2026-12-07 09:30:00', 'Contrôle de santé', 'Consultation de suivi'),
(2, 11, 2, '2026-12-08 10:00:00', 'Allergie cutanée', 'Réaction allergique'),
(3, 12, 3, '2026-12-09 13:30:00', 'Douleurs musculaires', 'Myalgies'),
(1, 13, 1, '2026-12-10 08:00:00', 'Fatigue et pâleur', 'Bilan pour suspicion de carence en fer');


-- ============================================
-- 8. ORDONNANCES
-- ============================================

INSERT INTO ordonnance
(id_consultation, id_medecin, dateOrdonnance)
VALUES
(1, 1, '2026-12-01 09:30:00'),
(2, 1, '2026-12-02 11:00:00'),
(3, 2, '2026-12-03 14:30:00'),
(4, 2, '2026-12-04 09:00:00'),
(5, 3, '2026-12-05 11:30:00'),
(6, 3, '2026-12-06 15:30:00'),
(7, 1, '2026-12-07 10:00:00'),
(8, 2, '2026-12-08 10:30:00'),
(9, 3, '2026-12-09 14:00:00'),
(10, 1, '2026-12-10 08:30:00');


-- ============================================
-- 9. DETAILS DES ORDONNANCES
-- ============================================

INSERT INTO ordonnance_details
(id_ordonnance, id_medicament, jours, posologie)
VALUES
(1, 1, 3, 'Posologie fictive : selon prescription médicale'),
(2, 1, 3, 'Posologie fictive : selon prescription médicale'),
(2, 4, 5, 'Posologie fictive : selon prescription médicale'),
(3, 5, 7, 'Posologie fictive : selon prescription médicale'),
(3, 2, 7, 'Posologie fictive : selon prescription médicale'),
(4, 6, 5, 'Posologie fictive : selon prescription médicale'),
(5, 3, 3, 'Posologie fictive : selon prescription médicale'),
(6, 4, 10, 'Posologie fictive : selon prescription médicale'),
(7, 1, 2, 'Posologie fictive : selon prescription médicale'),
(8, 9, 5, 'Posologie fictive : selon prescription médicale'),
(9, 3, 4, 'Posologie fictive : selon prescription médicale'),
(10, 10, 30, 'Posologie fictive : selon prescription médicale'),
(10, 4, 10, 'Posologie fictive : selon prescription médicale');


-- ============================================
-- FIN DU SCRIPT
-- ============================================
