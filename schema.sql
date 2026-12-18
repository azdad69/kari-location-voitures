CREATE TABLE CLIENTS (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(45) NOT NULL,
    prenom VARCHAR(45) NOT NULL,
    telephone VARCHAR(45),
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
    CHECK (prix_jour > 0)
);
CREATE TABLE RESERVATIONS(
    id_reservation int PRIMARY KEY AUTO_INCREMENT,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL, 
    prix_journalier int not null,
    caution int,
    statut varchar(45) not null DEFAULT 'En attente',
    id_client int not null,
    id_vehicle int not null,
    FOREIGN KEY (id_client) REFERENCES CLIENTS(id_client) ON DELETE CASCADE,
    FOREIGN KEY (id_vehicle) REFERENCES VEHICULES(id_vehicle) ON DELETE CASCADE,
    CHECK (date_fin >= date_debut),
    CHECK (prix_journalier > 0), 
    UNIQUE (id_client, date_debut),
    CHECK (caution >= 0)
);
CREATE TABLE PAIEMENTS(
    id_paiement int PRIMARY KEY AUTO_INCREMENT,
    montant int not null,
    date_paiement VARCHAR(45),
    id_reservation int not null,
    mode_paiement varchar(45) not null,
    FOREIGN KEY (id_reservation) REFERENCES RESERVATIONS(id_reservation) ON DELETE CASCADE,
    CHECK (montant > 0)
);
CREATE TABLE ENTRETIENS(
    id_entretien int PRIMARY KEY AUTO_INCREMENT,
    type_entretien VARCHAR(45) not null,
    date_prevue DATE ,
    date_realisation date,
    cout INT not null,
    id_vehicle int not null,
    FOREIGN KEY (id_vehicle) REFERENCES VEHICULES(id_vehicle) ON DELETE CASCADE,
    CHECK (cout > 0)
);
