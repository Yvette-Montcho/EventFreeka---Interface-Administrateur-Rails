# Gemfile — Déclare toutes les dépendances (gems) du projet EventFreeka
# Exécuter "bundle install" après chaque modification de ce fichier

# Indique la source officielle depuis laquelle RubyGems télécharge les gems
source "https://rubygems.org"

# Définit la version de Ruby requise pour ce projet
ruby "3.2.2"

# Framework principal : Ruby on Rails version 7.1
gem "rails", "~> 7.1"

# Adaptateur de base de données PostgreSQL pour la production (Heroku, etc.)
gem "pg", "~> 1.5"

# Serveur web Puma, utilisé par défaut avec Rails en développement et production
gem "puma", "~> 6.4"

# Gestion de la compilation des assets CSS/JS (pipeline)
gem "sprockets-rails"

# Gem Bootstrap 5 pour le CSS de l'interface d'administration et du site
gem "bootstrap", "~> 5.3"

# Gem Devise pour l'authentification des utilisateurs (connexion, inscription, etc.)
gem "devise", "~> 4.9"

# Gem pour l'envoi d'e-mails en production via SMTP (ex. SendGrid, Mailjet)
gem "letter_opener", group: :development  # Ouvre les e-mails dans le navigateur en dev

# Gem pour paginer les listes (événements, utilisateurs) dans le dashboard admin
gem "kaminari", "~> 1.2"

# Gem pour gérer les variables d'environnement secrètes (.env)
gem "dotenv-rails", groups: [:development, :test]

# Gem pour optimiser les images attachées aux événements
gem "image_processing", "~> 1.12"

# Active Storage : gestion des fichiers uploadés (images des événements)
gem "activestorage"

# Action Mailer : envoi d'e-mails (notifications de validation/refus d'événement)
gem "actionmailer"

# Groupe de gems utilisées uniquement en développement et en test
group :development, :test do
  # Debugger interactif pour stopper l'exécution et inspecter les variables
  gem "debug", ">= 1.0.0"

  # Gem pour générer des données de test réalistes (utilisateurs, événements)
  gem "faker", "~> 3.2"
end

# Groupe de gems utilisées uniquement en développement
group :development do
  # Web console : console Rails dans le navigateur lors d'une erreur
  gem "web-console"

  # Améliore les messages d'erreur et les logs pour une meilleure lisibilité
  gem "better_errors"
  gem "binding_of_caller"
end

# Groupe de gems utilisées uniquement en production
group :production do
  # Adaptateur pour Heroku : gère les logs et le comportement de production
  gem "rails_12factor"
end
