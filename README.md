# TickUp-Scan

> Application mobile développée avec Flutter permettant le contrôle et la validation des tickets lors des événements.

---

# Présentation

**TickUp-Scan** est une application mobile destinée aux organisateurs et aux agents de contrôle.

Elle permet de scanner les QR Codes présents sur les billets achetés via **TickUp App** afin de vérifier leur validité et d'autoriser l'accès aux événements.

L'application offre un processus de contrôle rapide, sécurisé et fiable, limitant les risques de fraude et de duplication des tickets.

---

# Fonctionnalités

* Authentification sécurisée des agents de contrôle
* Consultation des événements assignés
* Scan des QR Codes des tickets
* Vérification instantanée de la validité des tickets
* Validation de l'entrée des participants
* Détection des tickets déjà utilisés
* Affichage des informations du participant
* Historique des tickets contrôlés

---

# Stack technique

| Élément                    | Technologie                     |
| -------------------------- | ------------------------------- |
| Framework                  | Flutter 3.x                     |
| Langage                    | Dart                            |
| Architecture               | MVVM (Model - View - ViewModel) |
| State Management           | Provider                        |
| Client HTTP                | Dio                             |
| QR Code                    | Mobile Scanner                  |
| Gestion de la connectivité | connectivity_plus               |
| Journalisation             | Logger                          |
| Typographie                | Montserrat                      |

---

# Dépendances principales

* provider
* dio
* mobile_scanner
* connectivity_plus
* intl
* logger

---

# Prérequis

Avant de lancer le projet, assurez-vous de disposer des éléments suivants :

* Flutter SDK 3.x ou supérieur
* Dart SDK
* Android Studio ou Visual Studio Code
* Android SDK ou Xcode (pour iOS)
* Un appareil physique ou un émulateur

---

# Installation

```bash
git clone <repository-url>

cd tickup-scan

flutter pub get

flutter run
```

---

# Architecture du projet

Le projet suit une architecture **MVVM** afin de garantir une séparation claire entre la logique métier, les vues et les services.

```text
lib/
├── composants/
│   ├── exception/
│   ├── models/
│   ├── ressources/
│   ├── views/
│   ├── views-models/
│   ├── web-services/
│   └── utils/
└── main.dart
```

---

# Communication avec les services

L'application interagit avec les différents services backend de la plateforme TickUp.

| Service           | Description                                                         |
| ----------------- | ------------------------------------------------------------------- |
| **TickUp-Subs**   | Authentification des agents de contrôle et gestion des utilisateurs |
| **TickUp API**    | Vérification et validation des tickets scannés                      |
| **TickUp-Notify** | Envoi éventuel de notifications liées au contrôle des tickets       |

---

# Cycle de validation d'un ticket

```text
Agent de contrôle
        │
        ▼
Connexion à TickUp-Scan
        │
        ▼
Scan du QR Code
        │
        ▼
Envoi de la demande au serveur
        │
        ▼
Vérification du ticket
        │
        ├───────────────┐
        │               │
        ▼               ▼
 Ticket valide     Ticket invalide
        │               │
        ▼               ▼
Validation       Refus d'accès
de l'entrée
```

---

# Écosystème TickUp

```text
                    TickUp Platform
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
  TickUp App         TickUp-Subs      TickUp-Notify
        │                  ▲
        │                  │
        └──────────────► TickUp-Scan
```

* **TickUp App** permet aux utilisateurs d'acheter et de gérer leurs billets.
* **TickUp-Scan** est utilisé par les agents de contrôle pour valider les tickets.
* **TickUp-Subs** centralise la gestion des utilisateurs et l'authentification.
* **TickUp-Notify** assure l'envoi des emails et des notifications.

---

# Objectif

L'objectif de **TickUp-Scan** est de fournir aux organisateurs une solution performante pour contrôler les accès aux événements en garantissant une validation rapide, sécurisée et fiable des billets numériques.

---

# Auteur

Projet développé dans le cadre de la plateforme **TickUp**.
