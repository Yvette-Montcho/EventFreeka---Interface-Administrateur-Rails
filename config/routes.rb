# config/routes.rb — Définit toutes les routes de l'application EventFreeka
# Ce fichier fait le lien entre les URLs et les controllers/actions correspondants

Rails.application.routes.draw do
  # ─────────────────────────────────────────────
  # Routes Devise pour l'authentification des utilisateurs
  # Génère automatiquement : /users/sign_in, /users/sign_up, /users/sign_out, etc.
  devise_for :users

  # ─────────────────────────────────────────────
  # Routes pour la partie publique du site (interface normale)
  # ─────────────────────────────────────────────

  # Définit la page d'accueil du site (root) qui pointe vers events#index
  root "events#index"

  # Ressources events : CRUD complet pour les événements visibles au public
  # Seuls les événements validés seront affichés (filtré dans le controller)
  resources :events, only: [:index, :show, :new, :create, :edit, :update, :destroy]

  # ─────────────────────────────────────────────
  # Namespace "admin" — Regroupe toutes les routes de l'interface administrateur
  # Toutes ces routes seront préfixées par /admin (ex: /admin/users, /admin/events)
  # Les controllers correspondants sont dans app/controllers/admin/
  # ─────────────────────────────────────────────
  namespace :admin do
    # Page d'accueil du dashboard admin : GET /admin → admin/dashboard#index
    root "dashboard#index"

    # CRUD complet des utilisateurs dans l'espace admin
    # Permet à l'admin de voir, modifier et supprimer n'importe quel utilisateur
    resources :users, only: [:index, :show, :edit, :update, :destroy]

    # CRUD complet des événements dans l'espace admin
    # L'admin peut voir, modifier et supprimer tous les événements (validés ou non)
    resources :events, only: [:index, :show, :edit, :update, :destroy]

    # Ressource pour la validation des événements en attente
    # event_submissions représente les événements "soumis" mais pas encore validés
    # Cette ressource fictive utilise le controller Admin::EventSubmissionsController
    resources :event_submissions, only: [:index, :show, :edit, :update]
  end
end
