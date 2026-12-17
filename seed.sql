INSERT INTO clients (
    nom,
    prenom,
    telephone,
    email,
    ville,
    date_permis,
    source,
    remarque
)

VALUES
('Alami', 'Youssef', '0612345678', 'youssef.alami@example.com', 'Casablanca', '2018-05-12', 'Facebook', 'Client regulier'),
('Bennani', 'Salma', '0623456789', 'salma.bennani@example.com', 'Rabat', '2020-09-20', 'Site web', 'Prefere les voitures automatiques'),
('El Fassi', 'Omar', '0634567890', 'omar.elfassi@example.com', 'Fes', '2015-03-15', 'Google', 'Voyage professionnel'),
('Tazi', 'Nadia', '0645678901', 'nadia.tazi@example.com', 'Marrakech', '2019-11-08', 'Recommandation', 'Besoin regulier de location'),
('Idrissi', 'Hamza', '0656789012', 'hamza.idrissi@example.com', 'Tanger', '2017-07-22', 'Instagram', 'Premiere reservation'),
('Mansouri', 'Imane', '0667890123', 'imane.mansouri@example.com', 'Agadir', '2021-01-10', 'Facebook', 'Prefere les petits vehicules'),
('Cherkaoui', 'Anas', '0678901234', 'anas.cherkaoui@example.com', 'Meknes', '2016-06-18', 'Site web', 'Client fidele'),
('Berrada', 'Sara', '0689012345', 'sara.berrada@example.com', 'Oujda', '2022-04-25', 'Google', 'Location pour vacances');


INSERT INTO vehicules (
    immatriculation,
    marque,
    modele,
    annee,
    carburant,
    couleur,
    prix_jour_centimes,
    kilometrage
)
VALUES
('12345-A-1', 'Dacia', 'Logan', 2022, 'Diesel', 'Blanc', 30000, 45000),
('23456-B-2', 'Renault', 'Clio 5', 2023, 'Essence', 'Noir', 45000, 28000),
('34567-C-3', 'Peugeot', '208', 2021, 'Diesel', 'Gris', 35000, 62000),
('45678-D-4', 'Volkswagen', 'Golf 8', 2024, 'Diesel', 'Blanc', 80000, 15000),
('56789-E-5', 'Hyundai', 'i10', 2022, 'Essence', 'Rouge', 40000, 39000),
('67890-F-6', 'Toyota', 'Yaris', 2023, 'Hybride', 'Bleu', 25000, 22000),
('78901-G-7', 'Citroen', 'C3', 2020, 'Diesel', 'Gris', 60000, 78000),
('89012-H-8', 'Fiat', 'Tipo', 2022, 'Diesel', 'Noir', 55000, 51000);

INSERT INTO reservations (
    id_client,
    vehicule_id,
    creation_date,
    date_debut,
    date_fin,
    prix_jour_centimes,
    caution_centimes,
    status
)
VALUES
(1, 1, '2026-12-16', '2026-12-20', '2026-12-25', 30000, 200000, 'confirmee'),
(2, 2, '2026-12-16', '2026-12-21', '2026-12-26', 45000, 300000, 'en_attente'),
(3, 3, '2026-12-16', '2026-12-22', '2026-12-27', 35000, 250000, 'en_cours'),
(4, 4, '2026-12-16', '2026-12-23', '2026-12-28', 50000, 400000, 'confirmee'),
(5, 5, '2026-12-16', '2026-12-24', '2026-12-29', 40000, 200000, 'terminee'),
(6, 6, '2026-12-16', '2026-12-25', '2026-12-30', 25000, 150000, 'en_attente'),
(7, 7, '2026-12-16', '2026-12-26', '2026-12-31', 60000, 500000, 'annulee'),
(8, 8, '2026-12-16', '2027-01-02', '2027-01-07', 55000, 350000, 'confirmee');

INSERT INTO paiements (
    id ,
    reservation_id ,
    date_paiement,
    montant,
    mode
)
VALUES
(1, '2026-12-17', 150000, 'especes'),
(1, '2026-12-18', 50000, 'carte_bancaire'),
(2, '2026-12-17', 300000, 'carte_bancaire'),
(3, '2026-12-22', 175000, 'virement'),
(4, '2026-12-18', 400000, 'especes'),
(5, '2026-12-25', 200000, 'carte_bancaire'),
(6, '2026-12-19', 100000, 'virement'),
(7, '2026-12-20', 50000, 'especes'),
(8, '2026-12-17', 350000, 'carte_bancaire'),
(8, '2026-12-18', 100000, 'virement');

INSERT INTO entretiens (
    vehicule_id,
    type_entretien,
    date_prevue,
    date_realisee,
    cout_centimes,
    detail
)
VALUES
(1, 'Vidange', '2026-12-20', '2026-12-18', 45000, 'Changement huile moteur'),
(2, 'Pneumatiques', '2026-12-22', '2026-12-21', 120000, 'Remplacement des pneus'),
(3, 'Freinage', '2026-12-25', NULL, 80000, 'Controle des plaquettes'),
(1, 'Filtre', '2026-12-28', '2026-12-27', 25000, 'Remplacement filtre air'),
(4, 'Batterie', '2027-01-05', NULL, 95000, 'Controle batterie'),
(2, 'Climatisation', '2027-01-10', NULL, 60000, 'Recharge climatisation'),
(5, 'Distribution', '2027-01-15', '2027-01-14', 250000, 'Remplacement courroie'),
(3, 'Controle technique', '2027-01-20', NULL, 35000, 'Verification generale');