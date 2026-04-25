# app/controllers/admin/dashboard_controller.rb
# Controller du tableau de bord administrateur (page d'accueil de l'espace admin)
# Accessible uniquement aux administrateurs via /admin

class Admin::DashboardController < Admin::BaseController
  # Action index : affiche la page d'accueil du dashboard admin
  # Route : GET /admin → admin/dashboard#index
  def index
    # Compte le nombre total d'utilisateurs inscrits sur la plateforme
    @total_users = User.count

    # Compte le nombre total d'événements (tous statuts confondus)
    @total_events = Event.count

    # Compte les événements en attente de validation (reviewed: false)
    @pending_events = Event.pending.count

    # Compte les événements déjà validés et visibles sur le site
    @validated_events = Event.validated.count

    # Récupère les 5 derniers utilisateurs inscrits pour les afficher en aperçu
    @recent_users = User.order(created_at: :desc).limit(5)

    # Récupère les 5 derniers événements soumis (en attente ou validés)
    @recent_events = Event.order(created_at: :desc).limit(5)
  end
end
