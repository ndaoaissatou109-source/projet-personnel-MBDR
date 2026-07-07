
-- CREATION DE LA BASE DE DONNEES TOUR2010


CREATE DATABASE TOUR2010;
USE TOUR2010;


-- TABLE PAYS


CREATE TABLE PAYS (
    CodePays VARCHAR(5) PRIMARY KEY,
    NomPays VARCHAR(50) NOT NULL
);


-- TABLE EQUIPE


CREATE TABLE EQUIPE (
    CodeEquipe VARCHAR(5) PRIMARY KEY,
    NomEquipe VARCHAR(50) NOT NULL,
    DirecteurSportif VARCHAR(100),
    DateCreation DATE,
    SiteWeb VARCHAR(100)
);

-- TABLE COUREUR


CREATE TABLE COUREUR (
    NumeroCoureur INT PRIMARY KEY,
    NomCoureur VARCHAR(100) NOT NULL,
    CodeEquipe VARCHAR(5),
    CodePays VARCHAR(5),

    CONSTRAINT fk_Coureur_Equipe
        FOREIGN KEY (CodeEquipe)
        REFERENCES EQUIPE(CodeEquipe),

    CONSTRAINT fk_Coureur_Pays
        FOREIGN KEY (CodePays)
        REFERENCES PAYS(CodePays)
);

-- TABLE TYPE_ETAPE
-
CREATE TABLE TYPE_ETAPE (
    CodeType VARCHAR(5) PRIMARY KEY,
    LibelleType VARCHAR(50) NOT NULL
);


-- TABLE ETAPE

CREATE TABLE ETAPE (
    NumeroEtape INT PRIMARY KEY,
    DateEtape DATE,
    VilleDep VARCHAR(100),
    VilleArr VARCHAR(100),
    NbKm DECIMAL(5,1),
    CodeType VARCHAR(5),

    CONSTRAINT fk_Etape_Type
        FOREIGN KEY (CodeType)
        REFERENCES TYPE_ETAPE(CodeType)
);


-- TABLE PARTICIPER


CREATE TABLE PARTICIPER (
    NumeroCoureur INT,
    NumeroEtape INT,
    TempsRealise INT,

    PRIMARY KEY (NumeroCoureur, NumeroEtape),

    CONSTRAINT fk_Participer_Coureur
        FOREIGN KEY (NumeroCoureur)
        REFERENCES COUREUR(NumeroCoureur),

    CONSTRAINT fk_Participer_Etape
        FOREIGN KEY (NumeroEtape)
        REFERENCES ETAPE(NumeroEtape)
);


ALTER TABLE COUREUR
ADD DateNaissance DATE;


-- =====================================================
-- II.c) Manipulation de la colonne DateCreation
-- =====================================================

-- i) Supprimer la colonne DateCreation de la table EQUIPE
ALTER TABLE EQUIPE
DROP COLUMN DateCreation;

-- ii) Vérifier que la colonne a bien été supprimée
DESCRIBE EQUIPE;

-- iii) Recréer la colonne DateCreation
ALTER TABLE EQUIPE
ADD DateCreation DATE;

-- Vérifier que la colonne a bien été recréée
DESCRIBE EQUIPE;



-- Renommer la colonne DirecteurSportif
ALTER TABLE EQUIPE
RENAME COLUMN DirecteurSportif TO Dir_SP;

-- Vérifier que la modification a bien été effectuée
DESCRIBE EQUIPE;


-- II.f) Ajouter la contrainte :
-- La date de création d'une équipe doit être
-- inférieure à la date actuelle


ALTER TABLE EQUIPE
ADD CONSTRAINT chk_DateCreation
CHECK (DateCreation < CURRENT_DATE);

-- Vérifier la structure de la table
DESCRIBE EQUIPE;

-- insertion 

-- =================================================================
-- PARTIE II : LANGAGE DE DÉFINITION DE DONNÉES (DDL)
-- =================================================================

-- a) Création de la base de données et sélection
CREATE DATABASE TOUR2010;
USE TOUR2010;

-- Création des tables avec contraintes de clés primaires et étrangères
CREATE TABLE PAYS (
    CodePays VARCHAR(5) PRIMARY KEY,
    NomPays VARCHAR(50) NOT NULL
);

CREATE TABLE EQUIPE (
    CodeEquipe VARCHAR(5) PRIMARY KEY,
    NomEquipe VARCHAR(50) NOT NULL,
    DirecteurSportif VARCHAR(50),
    DateCreation DATE,
    SiteWeb VARCHAR(100)
);

CREATE TABLE COUREUR (
    NumeroCoureur INT PRIMARY KEY,
    NomCoureur VARCHAR(50) NOT NULL,
    CodeEquipe VARCHAR(5),
    CodePays VARCHAR(5),
    CONSTRAINT FK_COUREUR_EQUIPE FOREIGN KEY (CodeEquipe) REFERENCES EQUIPE(CodeEquipe),
    CONSTRAINT FK_COUREUR_PAYS FOREIGN KEY (CodePays) REFERENCES PAYS(CodePays)
);

CREATE TABLE TYPE_ETAPE (
    CodeType VARCHAR(5) PRIMARY KEY,
    LibelleType VARCHAR(50) NOT NULL
);

CREATE TABLE ETAPE (
    NumeroEtape INT PRIMARY KEY,
    DateEtape DATE,
    VilleDep VARCHAR(50),
    VilleArr VARCHAR(50),
    NbKm DECIMAL(5,2),
    CodeType VARCHAR(5),
    CONSTRAINT FK_ETAPE_TYPE FOREIGN KEY (CodeType) REFERENCES TYPE_ETAPE(CodeType)
);

CREATE TABLE PARTICIPER (
    NumeroCoureur INT,
    NumeroEtape INT,
    TempsRealise INT,
    CONSTRAINT PK_PARTICIPER PRIMARY KEY (NumeroCoureur, NumeroEtape),
    CONSTRAINT FK_PARTICIPER_COUREUR FOREIGN KEY (NumeroCoureur) REFERENCES COUREUR(NumeroCoureur),
    CONSTRAINT FK_PARTICIPER_ETAPE FOREIGN KEY (NumeroEtape) REFERENCES ETAPE(NumeroEtape)
);

-- b) Ajouter l’attribut DATE-NAISSANCE à la relation COUREUR
ALTER TABLE COUREUR ADD DateNaissance DATE;

-- c) i, ii, iii : Manipulation de la colonne DateCreation dans EQUIPE
ALTER TABLE EQUIPE DROP COLUMN DateCreation;
ALTER TABLE EQUIPE ADD DateCreation DATE;

-- d) Renommer la colonne « DirecteurSportif » par « Dir-SP »
ALTER TABLE EQUIPE CHANGE DirecteurSportif Dir_SP VARCHAR(50);

-- e) Ajout de la contrainte : nombre de kilomètres supérieur à 100
ALTER TABLE ETAPE ADD CONSTRAINT CHK_NbKm CHECK (NbKm > 100);

-- f) Ajout de la contrainte : date de création inférieure à la date actuelle
ALTER TABLE EQUIPE ADD CONSTRAINT CHK_DateCreation CHECK (DateCreation < CURRENT_DATE);

-- g) Ajout de la contrainte imposant que chaque étape doit avoir obligatoirement une distance
ALTER TABLE ETAPE MODIFY NbKm DECIMAL(5,2) NOT NULL;

-- Création de la table TableErreurs (demandée pour identifier les tuples non valides)
CREATE TABLE TableErreurs (
    adresse ROWID, 
    utilisateur VARCHAR2(30), 
    nomTable VARCHAR2(30), 
    nomContrainte VARCHAR2(30)
);


-- =================================================================
-- PARTIE III : LANGAGE DE MANIPULATION DE DONNÉES (DML - INSERTIONS)
-- =================================================================

-- h) Remplissage des tables avec correction des anomalies de l'énoncé

-- Insertion PAYS (On garde 'BR' pour correspondre aux données brutes de COUREUR)
INSERT INTO PAYS VALUES ('BR', 'Grande Bretagne');
INSERT INTO PAYS VALUES ('ITA', 'Italie');
INSERT INTO PAYS VALUES ('ALL', 'Allemagne');
INSERT INTO PAYS VALUES ('ESP', 'Espagne');
INSERT INTO PAYS VALUES ('FRA', 'France');

-- Insertion EQUIPE
INSERT INTO EQUIPE VALUES ('CA', 'Crédit Agricole', 'Roger LEGEAY', '1932-12-08', 'www.au-veloclubdeparis.fr');
INSERT INTO EQUIPE VALUES ('LIQ', 'Liquigas', 'Roberto AMADIO', '1955-06-12', 'www.teamliquigas.com');
INSERT INTO EQUIPE VALUES ('CGE', 'Caisse d''épargne', 'José Miguel CHAVARRI', '1948-02-08', 'www.cyclisme-caisseepargne.fr');
INSERT INTO EQUIPE VALUES ('FES', 'Festina', 'Stéphane AUGÉ', '1912-04-24', 'http://festina.ifrance.com');

-- Insertion COUREUR (DateNaissance initialisée à NULL)
INSERT INTO COUREUR VALUES (1, 'Chris Boardman', 'LIQ', 'BR', NULL);
INSERT INTO COUREUR VALUES (2, 'Mario Cipollini', 'FES', 'ITA', NULL);
INSERT INTO COUREUR VALUES (3, 'Erik Zabel', 'CGE', 'ALL', NULL);
INSERT INTO COUREUR VALUES (4, 'Nicola Minali', 'LIQ', 'ITA', NULL);
INSERT INTO COUREUR VALUES (5, 'Cédric Vasseur', 'CA', 'FRA', NULL);
INSERT INTO COUREUR VALUES (6, 'Jeroen Blijlevens', 'LIQ', 'ESP', NULL);
INSERT INTO COUREUR VALUES (7, 'Laurent Brochard', 'CA', 'FRA', NULL);
INSERT INTO COUREUR VALUES (8, 'Jan Ullrich', 'CGE', 'ALL', NULL);

-- Insertion TYPE_ETAPE
INSERT INTO TYPE_ETAPE VALUES ('PL', 'Plaine');
INSERT INTO TYPE_ETAPE VALUES ('CM', 'Contre-la-montre individuel');
INSERT INTO TYPE_ETAPE VALUES ('MM', 'Moyenne montagne');
INSERT INTO TYPE_ETAPE VALUES ('HM', 'Haute montagne');

-- Désactivation temporaire de la contrainte de distance minimale (car étapes 12 et 20 < 100km)
ALTER TABLE ETAPE DISABLE CONSTRAINT CHK_NbKm;

-- Insertion ETAPE (Correction de l'année pour l'étape 5 : 20010 -> 2010)
INSERT INTO ETAPE VALUES (1, '2010-07-05', 'Rouen', 'Forges-les-Eaux', 192, 'PL');
INSERT INTO ETAPE VALUES (2, '2010-07-06', 'St-Valéry-en-Caux', 'Vire', 262, 'PL');
INSERT INTO ETAPE VALUES (3, '2010-07-07', 'Vire', 'Plumelec', 224, 'PL');
INSERT INTO ETAPE VALUES (4, '2010-07-08', 'Plumelec', 'Le Puy du Fou', 223, 'CM');
INSERT INTO ETAPE VALUES (5, '2010-07-09', 'Chantonnay', 'La Châtre', 261.5, 'PL');
INSERT INTO ETAPE VALUES (6, '2010-07-10', 'Le Blanc', 'Marennes', 217.5, 'MM');
INSERT INTO ETAPE VALUES (7, '2010-07-11', 'Marennes', 'Bordeaux', 194, 'MM');
INSERT INTO ETAPE VALUES (8, '2010-07-12', 'Sauternes', 'Pau', 161.5, 'PL');
INSERT INTO ETAPE VALUES (9, '2010-07-13', 'Pau', 'Loudenvielle-Vallée du Louron', 182, 'HM');
INSERT INTO ETAPE VALUES (10, '2010-07-14', 'Luchon', 'Andorre-Arcalis', 252.5, 'HM');
INSERT INTO ETAPE VALUES (11, '2010-07-16', 'Andorre', 'Perpignan', 192, 'MM');
INSERT INTO ETAPE VALUES (12, '2010-07-17', 'Saint-Etienne', 'Saint-Etienne', 55.5, 'PL');
INSERT INTO ETAPE VALUES (13, '2010-07-18', 'Saint-Etienne', 'L''Alpe d''Huez', 203.5, 'PL');
INSERT INTO ETAPE VALUES (14, '2010-07-19', 'Le Bourg-d''Oisans', 'Courchevel', 148, 'PL');
INSERT INTO ETAPE VALUES (15, '2010-07-20', 'Courchevel', 'Morzine', 208.5, 'HM');
INSERT INTO ETAPE VALUES (16, '2010-07-22', 'Morzine', 'Fribourg', 181, 'HM');
INSERT INTO ETAPE VALUES (17, '2010-07-23', 'Fribourg', 'Colmar', 218.5, 'HM');
INSERT INTO ETAPE VALUES (18, '2010-07-24', 'Colmar', 'Montbéliard', 175.5, 'MM');
INSERT INTO ETAPE VALUES (19, '2010-07-25', 'Montbéliard', 'Dijon', 172, 'PL');
INSERT INTO ETAPE VALUES (20, '2010-07-26', 'Disneyland Paris', 'Disneyland Paris', 63, 'CM');
INSERT INTO ETAPE VALUES (21, '2010-07-27', 'Disneyland Paris', 'Champs-Elysées', 149.5, 'PL');

-- Tentative de réactivation de la contrainte (les lignes hors-critères iront dans TableErreurs)
ALTER TABLE ETAPE ENABLE CONSTRAINT CHK_NbKm EXCEPTIONS INTO TableErreurs;

-- Insertion PARTICIPER
INSERT INTO PARTICIPER VALUES (1, 1, 14293);
INSERT INTO PARTICIPER VALUES (1, 2, 11534);
INSERT INTO PARTICIPER VALUES (2, 1, 14355);
INSERT INTO PARTICIPER VALUES (2, 3, 12093);
INSERT INTO PARTICIPER VALUES (1, 3, 15774);
INSERT INTO PARTICIPER VALUES (3, 1, 14434);
INSERT INTO PARTICIPER VALUES (4, 1, 15536);
INSERT INTO PARTICIPER VALUES (1, 4, 17072);
INSERT INTO PARTICIPER VALUES (2, 4, 15491);
INSERT INTO PARTICIPER VALUES (3, 2, 13803);
INSERT INTO PARTICIPER VALUES (4, 2, 12516);
INSERT INTO PARTICIPER VALUES (2, 5, 17759);
INSERT INTO PARTICIPER VALUES (3, 3, 14712);
INSERT INTO PARTICIPER VALUES (4, 3, 17068);
INSERT INTO PARTICIPER VALUES (3, 4, 16246);
INSERT INTO PARTICIPER VALUES (4, 4, 15956);
INSERT INTO PARTICIPER VALUES (2, 6, 11409);
INSERT INTO PARTICIPER VALUES (1, 5, 17945);
INSERT INTO PARTICIPER VALUES (1, 6, 11522);


-- =================================================================
-- PARTIE III : MODIFICATIONS ET SUPPRESSIONS
-- =================================================================

-- a) Modifier l’équipe du coureur Erik Zabel par LIQUIGAS
UPDATE COUREUR 
SET CodeEquipe = 'LIQ' 
WHERE NomCoureur = 'Erik Zabel';

-- b) Modifier le nombre de kilomètres de l’étape 05 à 187 km
UPDATE ETAPE 
SET NbKm = 187 
WHERE NumeroEtape = 5;

-- c) Supprimer tous les coureurs de l’équipe « Festina » (Nettoyage préalable des clés étrangères obligatoire)
DELETE FROM PARTICIPER 
WHERE NumeroCoureur IN (SELECT NumeroCoureur FROM COUREUR WHERE CodeEquipe = 'FES');

DELETE FROM COUREUR 
WHERE CodeEquipe = 'FES';


-- =================================================================
-- PARTIE IV : REQUÊTES INTERROGATIVES (DML)
-- =================================================================

-- a) Liste des coureurs du Tour2010
SELECT * FROM COUREUR;

-- b) Liste des codes et noms des équipes ayant participé au Tour2010
SELECT DISTINCT E.CodeEquipe, E.NomEquipe
FROM EQUIPE E
JOIN COUREUR C ON E.CodeEquipe = C.CodeEquipe;

-- c) Liste des pays qui n’ont pas eu de cyclistes pour les représenter au Tour2010
SELECT P.CodePays, P.NomPays
FROM PAYS P
LEFT JOIN COUREUR C ON P.CodePays = C.CodePays
WHERE C.NumeroCoureur IS NULL;

-- d) Liste des étapes ayant une distance d’au moins 100km et de type Descente
SELECT E.*
FROM ETAPE E
JOIN TYPE_ETAPE T ON E.CodeType = T.CodeType
WHERE E.NbKm >= 100
  AND T.LibelleType = 'Descente';

-- e) Le nombre de coureurs par équipe
SELECT CodeEquipe, COUNT(*) AS NbCoureurs
FROM COUREUR
GROUP BY CodeEquipe;

-- f) Liste des étapes contenant des cyclistes absents (Inscrits mais n'ayant pas couru cette étape précise)
SELECT DISTINCT NumeroEtape 
FROM (
    SELECT E.NumeroEtape, C.NumeroCoureur FROM ETAPE E CROSS JOIN COUREUR C
    EXCEPT
    SELECT NumeroEtape, NumeroCoureur FROM PARTICIPER
) AS CyclistesAbsents;

-- g) Donner le vainqueur par étape (Celui avec le temps minimal pour chaque étape)
SELECT P.NumeroEtape, P.NumeroCoureur, P.TempsRealise
FROM PARTICIPER P
WHERE P.TempsRealise = (
    SELECT MIN(P2.TempsRealise)
    FROM PARTICIPER P2
    WHERE P2.NumeroEtape = P.NumeroEtape
);

-- h) Donner le vainqueur du Tour2010 (Ayant couru toutes les étapes avec le meilleur temps global)
SELECT P.NumeroCoureur, SUM(P.TempsRealise) AS TempsTotal
FROM PARTICIPER P
GROUP BY P.NumeroCoureur
HAVING COUNT(P.NumeroEtape) = (SELECT COUNT(*) FROM ETAPE)
ORDER BY TempsTotal ASC
LIMIT 1;