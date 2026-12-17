# Kraya — Base de données de location de voitures

> Brief 8 · Sprint 4 · **MOHAMED MEKKAOUI** · **17-12-2026**

## 1. Présentation

Kraya est une base de données relationnelle destinée à la gestion d'une agence de location de voitures. Elle permet de gérer les clients, les véhicules, les réservations, les paiements et les entretiens. Ce dépôt contient le schéma SQL, les données de test et les requêtes métier permettant d'exploiter les informations de l'application.

## 2. Installation

**SGBD choisi : PostgreSQL 16.16**

### Création de la base de données

Connecter PostgreSQL depuis le terminal :

```bash
psql -U postgres -h localhost -p 5432
```

Créer la base de données :

```sql
CREATE DATABASE kraya;
```

### Exécution des fichiers SQL

Depuis le terminal Linux, à la racine du projet :

```bash
psql -U postgres -h localhost -p 5432 -d kraya -f schema.sql
```

Insérer les données de test :

```bash
psql -U postgres -h localhost -p 5432 -d kraya -f seed.sql
```

Exécuter les requêtes métier :

```bash
psql -U postgres -h localhost -p 5432 -d kraya -f queries.sql
```

## 3. Modélisation

### Entités et attributs

| Entité | Attributs principaux | Clé primaire |
|---|---|---|
| clients | nom, prenom, telephone, email, ville, date_permis, source, remarque | id |
| vehicules | immatriculation, marque, modele, annee, carburant, couleur, prix_jour_centimes, kilometrage | id |
| reservations | id_client, vehicule_id, creation_date, date_debut, date_fin, prix_jour_centimes, caution_centimes, status | id |
| paiements | reservation_id, date_paiement, montant, mode | id |
| entretiens | vehicule_id, type_entretien, date_prevue, date_realisee, cout_centimes, detail | id |

### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
|---|---|---|
| client → réservation | 1:N | reservations.id_client |
| véhicule → réservation | 1:N | reservations.vehicule_id |
| réservation → paiement | 1:N | paiements.reservation_id |
| véhicule → entretien | 1:N | entretiens.vehicule_id |

### ERD

![ERD](docs/ERD-KRAYA.webp)

### Explication des relations

- Un client peut effectuer plusieurs réservations, mais chaque réservation appartient à un seul client.
- Un véhicule peut être associé à plusieurs réservations au cours du temps, mais chaque réservation concerne un seul véhicule.
- Une réservation peut avoir plusieurs paiements, ce qui permet de gérer les paiements partiels.
- Un véhicule peut avoir plusieurs entretiens au cours de sa durée de vie.

**Remarque sur la relation N:N :**

Dans le modèle actuel, il n'existe pas de relation N:N directe entre les clients et les véhicules nécessitant une table pivot `client_vehicule`.

La table `reservations` contient directement les deux clés étrangères `id_client` et `vehicule_id`. Elle permet de relier un client à un véhicule dans le contexte d'une réservation.

## 4. Choix de modélisation (au moins 3, justifiés)

### 1. Choix : Utilisation des clés étrangères (FOREIGN KEY)

**Pourquoi :**

Les clés étrangères garantissent l'intégrité référentielle entre les tables. Elles empêchent d'associer une réservation à un client ou à un véhicule qui n'existe pas dans la base de données.

Par exemple, `reservations.id_client` référence `clients.id`, tandis que `reservations.vehicule_id` référence `vehicules.id`.

J'ai également utilisé `ON DELETE CASCADE` pour supprimer automatiquement les réservations et les entretiens associés lorsqu'un véhicule est supprimé.

### 2. Choix : Utilisation des contraintes CHECK

**Pourquoi :**

Les contraintes `CHECK` permettent de contrôler la validité des données directement dans la base de données, indépendamment de l'application utilisée.

Exemples :

- `CHECK (date_fin > date_debut)` : garantit qu'une réservation possède une date de fin postérieure à sa date de début.
- `CHECK (prix_jour_centimes BETWEEN 20000 AND 80000)` : limite le prix journalier des véhicules entre 200 et 800 MAD.
- `CHECK (montant > 0)` : empêche l'enregistrement d'un paiement nul ou négatif.
- `CHECK (cout_centimes >= 0)` : empêche l'enregistrement d'un coût d'entretien négatif.

### 3. Choix : Utilisation des types ENUM

**Pourquoi :**

J'ai utilisé les types `ENUM` de PostgreSQL pour limiter les valeurs possibles de certains attributs.

Par exemple :

- `reservation_status` : permet uniquement les statuts `terminee`, `annulee`, `en_cours`, `confirmee` et `en_attente`.
- `paiements_mode` : permet uniquement les modes `especes`, `carte_bancaire` et `virement`.

Cette solution garantit la cohérence des valeurs et évite les saisies incorrectes.

### 4. Choix : Utilisation de ON DELETE CASCADE

**Pourquoi :**

J'ai choisi `ON DELETE CASCADE` pour les relations entre les véhicules et les réservations, ainsi qu'entre les véhicules et les entretiens.

Cela permet de supprimer automatiquement les données dépendantes lorsqu'un véhicule est supprimé, sans laisser de références orphelines.

## 5. Contraintes d'intégrité

| Table | Contrainte | Type | Règle de gestion |
|---|---|---|---|
| clients | id | PK | Identifiant unique du client |
| vehicules | id | PK | Identifiant unique du véhicule |
| vehicules | immatriculation | UNIQUE | Une immatriculation ne peut pas être dupliquée |
| vehicules | prix_jour_centimes | CHECK | Prix compris entre 200 et 800 MAD |
| vehicules | annee | CHECK | Année comprise entre 1900 et 2100 |
| reservations | id | PK | Identifiant unique de la réservation |
| reservations | id_client | FK, NOT NULL | Chaque réservation appartient à un client existant |
| reservations | vehicule_id | FK, NOT NULL | Chaque réservation concerne un véhicule existant |
| reservations | date_fin | CHECK | La date de fin doit être supérieure à la date de début |
| reservations | caution_centimes | CHECK | Caution comprise entre 0 et 5000 MAD |
| reservations | status | NOT NULL, DEFAULT | Statut obligatoire, par défaut `en_attente` |
| reservations | id_client, date_debut | UNIQUE | Un client ne peut pas avoir deux réservations commençant à la même date |
| paiements | reservation_id | FK, NOT NULL | Chaque paiement doit appartenir à une réservation existante |
| paiements | montant | CHECK | Le montant doit être strictement positif |
| paiements | mode | NOT NULL, DEFAULT | Mode de paiement obligatoire, par défaut `especes` |
| entretiens | vehicule_id | FK, NOT NULL | Chaque entretien concerne un véhicule existant |
| entretiens | cout_centimes | CHECK | Le coût doit être positif ou égal à zéro |

### Suppression d'un véhicule référencé

**Comportement choisi : ON DELETE CASCADE.**

Lorsqu'un véhicule est supprimé, ses réservations et ses entretiens sont automatiquement concernés par la suppression en cascade.

Cependant, la table `paiements` possède une clé étrangère vers `reservations` sans `ON DELETE CASCADE`. Par conséquent, si une réservation possède des paiements, PostgreSQL empêche sa suppression tant que ces paiements existent.

Cette protection évite de supprimer accidentellement l'historique financier.

## 6. Nettoyage des données brutes

Aucun fichier de données brutes externe n'a été fourni pour cette étape. Les données du fichier `seed.sql` ont été préparées pour respecter les contraintes définies dans `schema.sql`.

| Fichier | Anomalie repérée | Décision | Justification |
|---|---|---|---|
| seed.sql | Valeurs de mode de paiement différentes de l'ENUM | Corrigée | Harmonisation des valeurs avec `paiements_mode` |
| seed.sql | Mauvais nombre de valeurs dans INSERT paiements | Corrigée | Correspondance entre les colonnes et les valeurs insérées |
| seed.sql | Insertion manuelle de l'identifiant des paiements | Corrigée | Utilisation de SERIAL pour générer automatiquement les identifiants |

## 7. Jeu d'essai

Les données de test sont réparties entre les cinq tables.

| Table | Nombre de lignes |
|---|---:|
| clients | 8 |
| vehicules | 8 |
| reservations | 8 |
| paiements | 10 |
| entretiens | 8 |
| **Total** | **42** |

### Tests d'erreur provoqués

**1. Insertion d'une immatriculation en double**

Objectif : vérifier la contrainte `UNIQUE` sur `vehicules.immatriculation`.

Résultat attendu : PostgreSQL refuse l'insertion et retourne une erreur de violation de contrainte UNIQUE.

**2. Suppression d'une ligne référencée**

Objectif : vérifier le comportement des clés étrangères et de `ON DELETE CASCADE`.

Résultat attendu : la suppression d'un véhicule entraîne la suppression de ses réservations et entretiens associés. Toutefois, si une réservation possède des paiements, la suppression est bloquée par la contrainte de clé étrangère de `paiements`.

## 8. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | WHERE, NOT EXISTS, sous-requête |
| 2 | Réservations d'un client (modèle, immatriculation) | INNER JOIN, WHERE |
| 3 | Chiffre d'affaires par mois | SUM, GROUP BY, DATE_TRUNC |
| 4 | Clients sans réservation | LEFT JOIN, IS NULL |
| 5 | Véhicules au-dessus du prix moyen | AVG, sous-requête |
| 6 | Réservations par statut | GROUP BY, COUNT |
| 7 | Clients avec plus de 2 réservations | GROUP BY, HAVING |
| 8 | Total encaissé par véhicule | JOIN, SUM, GROUP BY |
| 9 | Entretiens prévus dans 30 jours | WHERE, CURRENT_DATE, INTERVAL |
| 10 | Top 3 des véhicules les plus loués | JOIN, COUNT, GROUP BY, ORDER BY, LIMIT |

## 9. Difficultés rencontrées

### 1. Compréhension des relations entre les tables

**Problème :** Comprendre comment représenter les relations 1:N et N:N dans une base de données relationnelle.

**Recherche effectuée :** Étude des clés primaires, des clés étrangères et des tables pivot.

**Solution :** Utilisation des clés étrangères dans `reservations`, `paiements` et `entretiens` pour relier les entités.

### 2. Gestion des contraintes d'intégrité

**Problème :** Garantir la cohérence des données et empêcher les valeurs incorrectes.

**Recherche effectuée :** Étude des contraintes CHECK, UNIQUE, NOT NULL, DEFAULT et FOREIGN KEY.

**Solution :** Ajout de contraintes directement dans les définitions des tables.

### 3. Insertion des données de test

**Problème :** Certaines valeurs ne correspondaient pas aux types ENUM et le nombre de valeurs ne correspondait pas aux colonnes déclarées dans l'instruction INSERT.

**Recherche effectuée :** Vérification de la syntaxe INSERT INTO et du fonctionnement des types ENUM de PostgreSQL.

**Solution :** Correction des valeurs des modes de paiement, suppression de l'insertion manuelle des identifiants SERIAL et alignement des colonnes avec les valeurs.

## 10. Captures

Les captures d'écran suivantes permettent de présenter les résultats du travail :

- **ERD :** diagramme représentant les entités, leurs attributs et leurs relations.
- **Résultats des requêtes :** captures des résultats des 10 requêtes métier.
- **Test UNIQUE :** message d'erreur obtenu lors de l'insertion d'une immatriculation déjà existante.
- **Test FOREIGN KEY :** résultat obtenu lors de la suppression d'un véhicule référencé.
- **Données de test :** affichage des données insérées dans les différentes tables.