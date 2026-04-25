# app/controllers/application_controller.rb
# Controller parent dont héritent TOUS les autres controllers de l'application
# Contient les méthodes et filtres communs à toute l'application

class ApplicationController < ActionController::Base
  # Protège contre les attaques CSRF (Cross-Site Request Forgery) sur toutes les actions
  # Rails génère un token unique par session et le vérifie à chaque requête non-GET
  protect_from_forgery with: :exception

  # before_action appliqué sur toutes les actions : force l'authentification
  # Redirige vers la page de connexion si l'utilisateur n'est pas connecté
  before_action :authenticate_user!

  # ─── Méthodes privées ───────────────────────────────────────────────────────
  private

  # Méthode utilitaire : vérifie si l'utilisateur connecté est administrateur
  # Utilisée comme before_action dans les controllers admin
  # Redirige vers la page d'accueil avec un message d'erreur si l'accès est refusé
  def check_if_admin
    # Vérifie que l'utilisateur est connecté ET qu'il possède le statut admin
    unless current_user&.admin?
      # Affiche un message d'alerte en cas d'accès non autorisé
      flash[:alert] = "Accès refusé. Vous devez être administrateur pour accéder à cette page."

      # Redirige l'intrus vers la page d'accueil publique
      redirect_to root_path
    end
  end
end
