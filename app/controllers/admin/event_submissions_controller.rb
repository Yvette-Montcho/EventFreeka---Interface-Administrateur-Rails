# app/controllers/admin/event_submissions_controller.rb
# Controller pour la validation des événements soumis par les utilisateurs
# "EventSubmissions" est une ressource fictive : pas de modèle EventSubmission
# Elle représente les événements en attente de validation (reviewed: false)
# Route prefix : /admin/event_submissions

class Admin::EventSubmissionsController < Admin::BaseController
  # Filtre : charge l'événement ciblé avant les actions show, edit et update
  before_action :set_event, only: [:show, :edit, :update]

  # Action index : liste tous les événements en attente de validation
  # Route : GET /admin/event_submissions
  def index
    # Récupère les événements non encore examinés (reviewed: false) triés par date de création
    # L'admin voit en priorité les plus anciens (order ascending) pour traiter dans l'ordre
    @pending_events = Event.pending.order(created_at: :asc).includes(:user)

    # Récupère aussi les événements déjà traités (validés ou refusés) pour l'historique
    @reviewed_events = Event.where(reviewed: true).order(updated_at: :desc).includes(:user).limit(10)
  end

  # Action show : affiche le détail d'un événement en attente pour que l'admin puisse le lire
  # Route : GET /admin/event_submissions/:id
  def show
    # @event est déjà chargé par le before_action :set_event
    # La vue affiche tous les détails de l'événement pour que l'admin puisse décider
  end

  # Action edit : affiche le formulaire de validation/refus d'un événement
  # Route : GET /admin/event_submissions/:id/edit
  def edit
    # @event est déjà chargé par le before_action :set_event
    # Le formulaire propose deux boutons : "Valider" et "Refuser"
  end

  # Action update : enregistre la décision de l'admin (validation ou refus)
  # Route : PATCH/PUT /admin/event_submissions/:id
  def update
    # Marque l'événement comme examiné dans tous les cas (reviewed: true)
    # Cela retire l'événement de la liste "en attente" quel que soit le verdict
    @event.reviewed = true

    # Applique la décision de l'admin : validated = true (accepté) ou false (refusé)
    # params[:event][:validated] vient du formulaire (radio button ou checkbox)
    @event.validated = submission_params[:validated] == "true"

    # Sauvegarde les modifications en base de données
    if @event.save
      # Envoie un e-mail de notification à l'utilisateur pour l'informer de la décision
      if @event.validated?
        # L'événement est approuvé : envoie un e-mail de validation
        # deliver_later utilise Active Job pour envoyer l'e-mail en arrière-plan
        EventMailer.event_validated(@event).deliver_later
      else
        # L'événement est refusé : envoie un e-mail de refus avec les raisons éventuelles
        EventMailer.event_rejected(@event).deliver_later
      end

      # Affiche un message de succès avec le statut appliqué
      status_label = @event.validated? ? "validé" : "refusé"
      flash[:notice] = "L'événement \"#{@event.title}\" a été #{status_label} avec succès."

      # Redirige vers la liste des événements en attente pour traiter le suivant
      redirect_to admin_event_submissions_path
    else
      # En cas d'erreur inattendue, réaffiche le formulaire
      flash.now[:alert] = "Une erreur est survenue lors de la validation."
      render :edit, status: :unprocessable_entity
    end
  end

  # ─── Méthodes privées ───────────────────────────────────────────────────────
  private

  # Charge l'événement depuis la base de données via l'ID dans l'URL
  def set_event
    # Cherche parmi TOUS les événements (pas seulement les "pending")
    # Car l'admin peut vouloir voir un événement déjà traité via show
    @event = Event.find(params[:id])
  end

  # Filtre les paramètres autorisés pour la validation d'un événement
  # Seul le champ "validated" est autorisé (l'admin ne modifie pas le contenu de l'événement)
  def submission_params
    # Autorise uniquement le champ validated pour la décision de validation
    params.require(:event).permit(:validated)
  end
end
