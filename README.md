# 🎓 OpenMinds

**OpenMinds** est une plateforme de formation en ligne développée pour l'association **France Bénévolat**. 
Ce projet s'inscrit dans le cadre de la **SAÉ S4 (Développement d'une application complexe)** du BUT Informatique.

L'objectif est d'offrir aux bénévoles un outil moderne pour monter en compétences, tout en garantissant une infrastructure robuste et sécurisée.

---

## 📝 Contexte & Enjeux

Le milieu associatif repose sur la transmission de savoirs. **OpenMinds** répond à trois défis majeurs pour France Bénévolat :

*   **Centralisation** : Regrouper toutes les ressources pédagogiques sur un seul support.
*   **Suivi** : Permettre aux responsables d'accompagner l'évolution des bénévoles.
*   **Modernisation** : Proposer une expérience utilisateur fluide, inspirée des meilleurs LMS (*Learning Management Systems*).

---

## 🛠️ Stack Technique (Full-Stack Dart)

Pour ce projet, nous avons fait le choix d'une architecture cohérente utilisant le langage **Dart** de bout en bout, garantissant une meilleure synergie entre le client et le serveur.

### 📱 Application Mobile/Web (Client) : **Flutter**
*   Interface réactive et multi-plateforme.
*   Gestion d'état asynchrone pour une expérience sans latence.

### ⚙️ API / Backend (Serveur) : **Dart Server**
*   Serveur HTTP gérant la logique métier et la sécurité.
*   Découplage total entre l'interface et les données.

### 🗄️ Base de Données : **MariaDB**
*   Gestion rigoureuse des données via des **requêtes préparées** (équivalent PDO en PHP) pour prévenir les injections SQL.
*   Stockage des utilisateurs, des cours, et des suivis de formation.

---

## 🏗️ Architecture du Projet

L'application respecte une architecture en couches pour répondre aux critères de complexité du semestre 4 :

1.  **Couche Présentation (Flutter)** : Widgets et logique d'UI.
2.  **Couche Service (API Dart)** : Traitement des requêtes HTTP, validation des jetons d'accès (JWT).
3.  **Couche Data (MariaDB)** : Persistance des données et intégrité relationnelle.

---

## ✨ Fonctionnalités Clés

*   **👤 Espace Apprenant** : Navigation dans le catalogue, lecture de modules, et validation par quiz.
*   **📊 Suivi de Progression** : Indicateurs visuels sur l'état d'avancement des formations.
*   **🔒 Sécurité** : Authentification sécurisée et accès restreint aux données sensibles.
*   **🛠️ Administration** : Interface dédiée à la gestion des contenus pédagogiques.

---

## 🚀 Installation rapide

1. **Backend** : 
   ```bash
   cd backend
   dart pub get
   dart run bin/server.dart
