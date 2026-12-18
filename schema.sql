CREATE TABLE CLIENTS (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(45) NOT NULL,
    prenom VARCHAR(45) NOT NULL,
    telephone VARCHAR(45) not null UNIQUE,
    email VARCHAR(45),
    adresse VARCHAR(45),
    date_permis DATE
);
CREATE TABLE VEHICULES (
    id_vehicle INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(45) UNIQUE not null,
    marque VARCHAR(45) not null,
    modele VARCHAR(45) not null,
    annee smallint,
    carburant VARCHAR(45),
    couleur VARCHAR(45),
    prix_jour int not null,
    kilometrage int,
    CHECK (prix_jour between 20000 and 80000)
);
CREATE TABLE RESERVATIONS(
    id_reservation int PRIMARY KEY AUTO_INCREMENT,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL, 
    prix_journalier int not null,
    caution int,
    statut varchar(45) not null DEFAULT 'en_attente',
    id_client int not null,
    id_vehicle int not null,
    FOREIGN KEY (id_client) REFERENCES CLIENTS(id_client) ON DELETE RESTRICT,
    FOREIGN KEY (id_vehicle) REFERENCES VEHICULES(id_vehicle) ON DELETE RESTRICT,
    CHECK (date_fin > date_debut),
    CHECK (prix_journalier between 20000 and 80000), 
    UNIQUE (id_client, date_debut),
    CHECK (caution between 0 and 500000),
    CHECK (statut IN ('en_attente', 'confirmee', 'en_cours', 'terminee', 'annulee'))
);
CREATE TABLE PAIEMENTS(
    id_paiement int PRIMARY KEY AUTO_INCREMENT,
    montant int not null,
    date_paiement VARCHAR(45),
    id_reservation int not null,
    mode_paiement varchar(45) not null,
    FOREIGN KEY (id_reservation) REFERENCES RESERVATIONS(id_reservation) ON DELETE CASCADE,
    CHECK (montant > 0),
    CHECK (mode_paiement IN ('especes', 'carte', 'virement'))
);
CREATE TABLE ENTRETIENS(
    id_entretien int PRIMARY KEY AUTO_INCREMENT,
    type_entretien VARCHAR(45) not null,
    date_prevue DATE ,
    date_realisation date,
    cout INT not null,
    id_vehicle int not null,
    FOREIGN KEY (id_vehicle) REFERENCES VEHICULES(id_vehicle) ON DELETE RESTRICT,
    CHECK (cout >= 0)
);
