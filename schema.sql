
CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(20) NOT NULL,
    prenom VARCHAR(20) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL,
    ville VARCHAR(20) NOT NULL,
    date_permis DATE,
    source VARCHAR(50),
    remarque VARCHAR(100)
);

CREATE TYPE reservation_status AS ENUM (
    'terminee',
    'annulee',
    'en_cours',
    'confirmee',
    'en_attente'
);

CREATE TYPE paiements_mode AS ENUM (
    'especes',
    'carte_bancaire',
    'virement'
);

CREATE TABLE vehicules (
    id SERIAL PRIMARY KEY,
    immatriculation VARCHAR(50) NOT NULL UNIQUE,
    marque VARCHAR(50) NOT NULL,
    modele VARCHAR(50) NOT NULL,
    annee SMALLINT NOT NULL CHECK (annee BETWEEN 1900 AND 2100),
    carburant VARCHAR(50),
    couleur VARCHAR(20),
    prix_jour_centimes BIGINT NOT NULL
        CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),
    kilometrage BIGINT
);

CREATE TABLE reservations (
    id SERIAL PRIMARY KEY,
    id_client INT NOT NULL,
    vehicule_id INT NOT NULL,

    creation_date DATE NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,

    CONSTRAINT check_reservation_dates
        CHECK (date_fin > date_debut),

    prix_jour_centimes BIGINT NOT NULL,
    caution_centimes INT NOT NULL
        CHECK (caution_centimes BETWEEN 0 AND 500000),

    status reservation_status NOT NULL DEFAULT 'en_attente',

    CONSTRAINT fk_reservation_client
        FOREIGN KEY (id_client)
        REFERENCES clients(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_reservation_vehicule
        FOREIGN KEY (vehicule_id)
        REFERENCES vehicules(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_client_date
        UNIQUE (id_client, date_debut)
);

CREATE TABLE paiements (
    id SERIAL PRIMARY KEY,
    reservation_id INT NOT NULL,

    CONSTRAINT fk_paiements_reservation
        FOREIGN KEY (reservation_id)
        REFERENCES reservations(id),

    date_paiement DATE NOT NULL,
    montant BIGINT NOT NULL CHECK (montant > 0),
    mode paiements_mode NOT NULL DEFAULT 'especes'
);

CREATE TABLE entretiens (
    id SERIAL PRIMARY KEY,
    vehicule_id INT NOT NULL,

    CONSTRAINT fk_entretiens_vehicules
        FOREIGN KEY (vehicule_id)
        REFERENCES vehicules(id)
        ON DELETE CASCADE,

    type_entretien VARCHAR(50) NOT NULL,
    date_prevue DATE NOT NULL,
    date_realisee DATE,
    cout_centimes INT NOT NULL CHECK (cout_centimes >= 0),
    detail VARCHAR(50)
);
