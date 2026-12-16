


create Table clients (
    id serial primary key,
    nom varchar(20) not null ,
    prenom VARCHAR(20) not null ,
    telephone VARCHAR(50) ,
    email varchar(50) not null,
    ville varchar(20) not null ,
    date_permis date ,
    source VARCHAR(50),
    remarque VARCHAR(100)
);

create type reservation_status as ENUM (
     'terminee',
    'annulee',
    'en_cours',
    'confirmee',
    'en_attente'
);

create type paiements_mode as ENUM (
    'espaces',
    'carte',
    'virement'

);


create table vehicules (
    id serial primary key ,
    immatriculation VARCHAR(50) not null UNIQUE,
    marque VARCHAR(50) not null ,
    modele VARCHAR(50) not null ,
    annee SMALLINT not NULL,
    carburant VARCHAR(50),
    couleur VARCHAR(20),
    prix_jour_centimes BIGINT not NULL check (prix_jour_centimes between 20000 and 80000),
    kilometrage BIGINT 
);

create table reservations (
    id serial primary key ,
    id_client int not null  ,
    vehicule_id int not null,

    creation_date date not null ,
    date_debut date not null ,
    date_fin date not null ,

    check ( date_fin > date_debut),

    prix_jour_centimes BIGINT not null ,
    caution_centimes int not null  check(caution_centimes between 0 and 500000) ,
    status reservation_status not null DEFAULT 'en_attente',

    constraint fk_reservation_client
    Foreign Key (id_client) REFERENCES clients(id) on delete CASCADE,
    constraint fk_reservation_vehicule
    Foreign Key (vehicule_id) REFERENCES vehicules(id) on delete CASCADE,
    constraint unique_client_date UNIQUE (id_client , date_debut)
);

create table paiements (
    id serial PRIMARY key,
    reservation_id int not null ,
    constraint fk_paiments_reservation Foreign Key (reservation_id) REFERENCES reservations(id),
    date_paiement date not null ,
    montant BIGINT not null check (montant > 0),
    mode paiements_mode not null DEFAULT 'especes',
);


create table entretiens (
    id serial primary key ,
    vehicule_id int not null ,
    constraint fk_entretiens_vehicules FOREIGN key (vehicule_id) REFERENCES vehicules(id) on delete RESTRICT,
    type_entretien varchar(50) not null ,
    date_prevue date not null ,
    date_realisee date not null ,
    cout_centimes int not null 
    check (cout_centimes >= 0),
    detail VARCHAR(50)

);




