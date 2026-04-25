# 🎪 EventFreeka - Interface Administrateur Rails

> Application Ruby on Rails avec un dashboard administrateur complet pour gérer les utilisateurs et valider les événements avant leur publication.

---

## 📋 Table des matières

- [Présentation du projet](#présentation-du-projet)
- [Fonctionnalités](#fonctionnalités)
- [Architecture technique](#architecture-technique)
- [Prérequis](#prérequis)
- [Extensions VS Code recommandées](#extensions-vs-code-recommandées)
- [Installation et exécution avec VS Code](#installation-et-exécution-avec-vs-code)
- [Structure du projet](#structure-du-projet)
- [Flux de validation des événements](#flux-de-validation-des-événements)
- [Contribuer](#contribuer)

---

## 🎯 Présentation du projet

**EventFreeka** est une application web de gestion d'événements construite avec **Ruby on Rails 7**. Ce projet implémente un **dashboard administrateur codé à la main** (sans gem externe comme ActiveAdmin), permettant à un super-utilisateur de :

- Gérer tous les comptes utilisateurs de la plateforme
- Valider ou refuser les événements soumis par les utilisateurs
- Notifier automatiquement les créateurs d'événements par e-mail

L'interface d'administration est protégée par un système de rôles (`is_admin`) et utilise un **namespace Rails** (`/admin`) pour séparer proprement le code administrateur du code public.

---

## ✨ Fonctionnalités

### Interface publique

| Fonctionnalité | Description |
|---|---|
| 🎫 Liste des événements | Affiche uniquement les événements validés par l'admin |
| 📝 Création d'événement | Soumet un événement en attente de validation |
| ✏️ Modification | Remet l'événement en attente de re-validation |
| 🔐 Authentification | Connexion / Inscription via Devise |

### Dashboard Administrateur (`/admin`)

| Fonctionnalité | Description |
|---|---|
| 📊 Tableau de bord | Statistiques clés (utilisateurs, événements, en attente) |
| 👥 Gestion des utilisateurs | CRUD complet : voir, modifier, supprimer, promouvoir admin |
| ⏳ File de validation | Liste des événements en attente de décision |
| ✅ Validation / ❌ Refus | L'admin valide ou refuse chaque événement un par un |
| 📧 Notifications e-mail | E-mail automatique envoyé au créateur après décision |
| 📅 Gestion des événements | CRUD complet de tous les événements (tous statuts) |

---

## 🏗️ Architecture technique

```
EventFreeka
├── Ruby on Rails 7.1          # Framework MVC
├── PostgreSQL                  # Base de données relationnelle
├── Devise                      # Authentification (login/signup)
├── Bootstrap 5                 # Framework CSS (interface admin + public)
├── Kaminari                    # Pagination des listes
├── Action Mailer               # Envoi d'e-mails (validation/refus)
└── Active Job                  # Traitement asynchrone des e-mails
```

### Choix d'architecture : `is_admin` vs modèle `Admin` séparé

Ce projet utilise un **attribut booléen `is_admin`** sur le modèle `User` plutôt qu'un modèle `Admin` séparé, car :
- ✅ Plus rapide à implémenter
- ✅ Les administrateurs sont aussi des utilisateurs de la plateforme
- ✅ Une seule session Devise à gérer

---

## 🔧 Prérequis

Avant de lancer le projet, assurez-vous d'avoir installé :

| Outil | Version recommandée | Vérification |
|---|---|---|
| **Ruby** | 3.2.2+ | `ruby -v` |
| **Rails** | 7.1+ | `rails -v` |
| **PostgreSQL** | 14+ | `psql --version` |
| **Bundler** | 2.4+ | `bundler -v` |
| **Node.js** | 18+ | `node -v` |
| **Git** | 2.40+ | `git --version` |

---

## 🧩 Extensions VS Code recommandées

Installez ces extensions dans VS Code avant de commencer à travailler sur le projet :

### Extensions indispensables

| Extension | ID | Utilité |
|---|---|---|
| **Ruby LSP** | `Shopify.ruby-lsp` | Autocomplétion, goto definition, diagnostics Ruby |
| **ERB Formatter/Beautify** | `aliariff.vscode-erb-beautify` | Formatage des fichiers `.html.erb` |
| **Rails** | `bung87.rails` | Navigation rapide entre models/controllers/views |
| **Rails DB Schema** | `aki77.rails-db-schema` | Autocomplétion des colonnes de base de données |
| **GitLens** | `eamodio.gitlens` | Visualisation avancée de l'historique Git |

### Extensions très utiles

| Extension | ID | Utilité |
|---|---|---|
| **Endwise** | `kaiwood.endwise` | Fermeture automatique des blocs `do...end` Ruby |
| **Auto Close Tag** | `formulahendry.auto-close-tag` | Fermeture automatique des balises HTML/ERB |
| **Bracket Pair Colorizer** | `CoenraadS.bracket-pair-colorizer-2` | Colorise les parenthèses/crochets imbriqués |
| **DotENV** | `mikestead.dotenv` | Coloration syntaxique des fichiers `.env` |
| **Prettier** | `esbenp.prettier-vscode` | Formatage du code HTML/CSS/JS |
| **Bootstrap 5 Snippets** | `AnbuselvanRocky.bootstrap5-vscode` | Snippets Bootstrap 5 pour les vues ERB |
| **Thunder Client** | `rangav.vscode-thunder-client` | Tester les routes Rails directement dans VS Code |

### Comment installer ces extensions

**Méthode 1 — Via l'interface VS Code :**
1. Ouvrir VS Code
2. Appuyer sur `Ctrl+Shift+X` pour ouvrir le panneau Extensions
3. Rechercher le nom de l'extension et cliquer sur **Installer**

**Méthode 2 — Via le terminal intégré VS Code :**
```bash
# Installer toutes les extensions d'un coup avec la commande code
code --install-extension Shopify.ruby-lsp
code --install-extension aliariff.vscode-erb-beautify
code --install-extension bung87.rails
code --install-extension aki77.rails-db-schema
code --install-extension eamodio.gitlens
code --install-extension kaiwood.endwise
code --install-extension mikestead.dotenv
code --install-extension AnbuselvanRocky.bootstrap5-vscode
```

---

## 🚀 Installation et exécution avec VS Code

### Étape 1 — Cloner le dépôt

```bash
# Cloner le projet depuis GitHub
git clone https://github.com/VOTRE_USERNAME/eventfreeka-admin-dashboard.git

# Naviguer dans le dossier du projet
cd eventfreeka-admin-dashboard
```

### Étape 2 — Ouvrir dans VS Code

```bash
# Ouvrir le dossier dans VS Code directement depuis le terminal
code .
```

> VS Code détecte automatiquement le projet Rails grâce à l'extension Ruby LSP.

### Étape 3 — Ouvrir le terminal intégré VS Code

Utilisez le raccourci **`Ctrl+` `` ` ``** (backtick) pour ouvrir le terminal intégré, ou allez dans **Terminal → Nouveau terminal**.

### Étape 4 — Installer les dépendances Ruby

```bash
# Installe toutes les gems listées dans le Gemfile
bundle install
```

### Étape 5 — Configurer la base de données

```bash
# Crée la base de données PostgreSQL
rails db:create

# Exécute toutes les migrations (crée les tables)
rails db:migrate

# (Optionnel) Charge des données de test
rails db:seed
```

### Étape 6 — Créer un administrateur

Dans la console Rails, promouvez un utilisateur en admin :

```bash
# Ouvrir la console Rails
rails console

# Dans la console, créer un admin ou promouvoir un utilisateur existant
User.create!(
  first_name: "Admin",
  last_name: "EventFreeka",
  email: "admin@eventfreeka.com",
  password: "password123",
  password_confirmation: "password123",
  is_admin: true
)
```

### Étape 7 — Lancer le serveur Rails

```bash
# Démarrer le serveur de développement Rails (port 3000 par défaut)
rails server
```

> Ou avec le raccourci : `rails s`

### Étape 8 — Accéder à l'application

Ouvrez votre navigateur et accédez aux URLs suivantes :

| URL | Description |
|---|---|
| `http://localhost:3000` | Site public (liste des événements validés) |
| `http://localhost:3000/admin` | Dashboard administrateur |
| `http://localhost:3000/users/sign_in` | Page de connexion |
| `http://localhost:3000/users/sign_up` | Page d'inscription |

---

## 📁 Structure du projet

```
eventfreeka/
│
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb    # Controller parent (auth + check_if_admin)
│   │   ├── events_controller.rb         # CRUD événements publics
│   │   └── admin/
│   │       ├── base_controller.rb           # Base admin (before_action + layout)
│   │       ├── dashboard_controller.rb      # Page d'accueil du dashboard
│   │       ├── users_controller.rb          # CRUD utilisateurs (admin)
│   │       ├── events_controller.rb         # CRUD événements (admin)
│   │       └── event_submissions_controller.rb  # Validation des événements
│   │
│   ├── models/
│   │   ├── user.rb                      # Modèle User (Devise + is_admin)
│   │   └── event.rb                     # Modèle Event (scopes + statut)
│   │
│   ├── mailers/
│   │   └── event_mailer.rb              # E-mails de validation/refus
│   │
│   └── views/
│       ├── layouts/
│       │   └── admin.html.erb           # Layout dédié à l'espace admin
│       ├── admin/
│       │   ├── dashboard/index.html.erb
│       │   ├── users/                   # index, show, edit
│       │   ├── events/                  # index, show, edit
│       │   └── event_submissions/       # index, show, edit
│       └── event_mailer/
│           ├── event_validated.html.erb # E-mail de validation
│           └── event_rejected.html.erb  # E-mail de refus
│
├── config/
│   └── routes.rb                        # Routes (namespace admin)
│
└── db/
    └── migrate/
        ├── ..._add_is_admin_to_users.rb     # Colonne is_admin sur users
        └── ..._add_validated_to_events.rb   # Colonnes validated + reviewed sur events
```

---

## 🔄 Flux de validation des événements

```
Utilisateur crée un événement
         │
         ▼
  [validated: false]
  [reviewed:  false]   ← "En attente"
         │
         ▼
  Admin examine dans /admin/event_submissions
         │
    ┌────┴────┐
    │         │
    ▼         ▼
[validated: true]   [validated: false]
[reviewed:  true]   [reviewed:  true]
    │                    │
    ▼                    ▼
📧 E-mail           📧 E-mail
"Validé !"         "Refusé"
    │                    │
    ▼                    ▼
Visible           Non visible
sur le site       sur le site
```

---

## 🤝 Contribuer

1. Forker le projet
2. Créer une branche : `git checkout -b feature/ma-fonctionnalite`
3. Commiter les changements : `git commit -m "feat: ajoute ma fonctionnalité"`
4. Pousser la branche : `git push origin feature/ma-fonctionnalite`
5. Ouvrir une Pull Request

---

## 📄 Licence

Ce projet est réalisé dans le cadre de la formation **The Hacking Project (THP)** — Semaine 7, Jour 5.

---

*Fait avec ❤️ et Ruby on Rails*
