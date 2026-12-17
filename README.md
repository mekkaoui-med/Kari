# Kraya — base de données de location de voitures

> Brief 8 · Sprint 4 · *MOHAMED MEKKAOUI* · *17-12-2026*

## 1. Présentation

*En 3 lignes : le besoin de Kraya et ce que contient ce dépôt.*
*
KRAYA 
*

## 2. Installation

SGBD choisi : *PostgreSQL 16.16*

```bash
# commandes pour créer la base puis exécuter les scripts
# connect to the PostgreSQL : 
    psql -U postgres -h localhost -p 5432
#Create the database
    CREATE DATABASE kraya;
#exucute the SQL files : 
 --> psql -U postgres -h localhost -p 5432 -d kraya -f schema.sql.
 --> psql -U postgres -h localhost -p 5432 -d kraya -f seed.sql.
 --> psql -U postgres -h localhost -p 5432 -d kraya -f queries.sql

```

## 3. Modélisation

### Entités et attributs

| Entité | Attributs principaux | Clé primaire |
|---|---|---|
| | | |

### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
|---|---|---|
| client → réservation | 1:N | |
| | | |

### ERD

![ERD](docs/ERD-KRAYA.webp)

## Relation N:N entre client et véhicule : rôle de la table pivot

Un client peut posséder ou utiliser plusieurs véhicules, et un véhicule peut être associé à plusieurs clients (copropriété, changement de propriétaire, location, etc.). Il s'agit donc d'une relation **N:N** (plusieurs-à-plusieurs).

Une base de données relationnelle ne peut pas représenter directement ce type de relation avec une simple clé étrangère. On utilise donc une **table pivot** (ou table d'association), ici `client_vehicule`, qui la décompose en deux relations 1:N :

- un client peut apparaître dans plusieurs lignes de la table pivot ;
- un véhicule peut apparaître dans plusieurs lignes de la table pivot ;
- chaque ligne relie **un** client à **un** véhicule.

## 4. Choix de modélisation (au moins 3, justifiés)

1. **Choix :*Foreign key * … **Pourquoi :* Une **clé étrangère** est une colonne (ou un groupe de colonnes) qui référence la clé primaire d'une autre table. Elle garantit l'**intégrité référentielle** : on ne peut pas faire référence à une ligne qui n'existe pas.
* …
2. **Choix :*check constraint * … **Pourquoi :*Les contraintes `CHECK` garantissent la cohérence des données **directement dans la base**, quelle que soit l'application qui y accède.
* …
3. **Choix :* * … **Pourquoi :** …

## 5. Contraintes d'intégrité

| Table | Contrainte | Type (PK, FK, NOT NULL, UNIQUE, DEFAULT, CHECK) | Règle de gestion |
|---|---|---|---|
| | | | RG-… |

**Suppression d'un véhicule référencé :** *refusée ou en cascade ? Quelle règle, pourquoi ?*

## 6. Nettoyage des données brutes

| Fichier | Anomalie repérée | Décision (corrigée / écartée) | Justification |
|---|---|---|---|
| | | | |

## 7. Jeu d'essai

| Table | Nombre de lignes |
|---|---|
| client | |
| vehicule | |
| reservation | |
| paiement | |
| entretien | |

**Tests d'erreur provoqués :**
- Insertion d'une immatriculation en double → *message d'erreur obtenu + capture*
- Suppression d'une ligne référencée → *comportement obtenu + capture*

## 8. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | |
| 2 | Réservations d'un client (modèle, immatriculation) | |
| 3 | Chiffre d'affaires par mois | |
| 4 | Clients sans réservation | LEFT JOIN |
| 5 | Véhicules au-dessus du prix moyen | |
| 6 | Réservations par statut | GROUP BY |
| 7 | Clients avec plus de 2 réservations | HAVING |
| 8 | Total encaissé par véhicule | |
| 9 | Entretiens prévus dans 30 jours | |
| 10 | Top 3 des véhicules les plus loués | LIMIT |

## 9. Difficultés rencontrées

*Problème → recherche effectuée → solution.*

## 10. Captures

*Résultats de requêtes, messages d'erreur, ERD.*