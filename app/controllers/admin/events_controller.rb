# app/controllers/admin/events_controller.rb
# Controller admin pour la gestion CRUD des événements (tous statuts)
# Accessible uniquement aux administrateurs via /admin/events
# Permet à l'admin de voir, modifier et supprimer n'importe quel événement

class Admin::EventsController < Admin::BaseController
  # Filtre : charge l'événement avant les actions show, edit, update, destroy
  before_action :set_event, only: [:show, :edit, :update, :destroy]

  # Action index : liste TOUS les événements (validés, en attente, refusés)
  # Route : GET /admin/events
  def index
    # Récupère tous les événements avec leurs créateurs (includes évite le N+1 problem)
    # N+1 problem : sans includes, chaque affichage de l'auteur ferait une requête SQL séparée
    @events = Event.order(created_at: :desc).includes(:user)
  end

  # Action show : affiche le détail complet d'un événement dans l'espace admin
  # Route : GET /admin/events/:id
  def show
    # @event est déjà chargé par le before_action :set_event
  end

  # Action edit : affiche le formulaire de modification d'un événement
  # Route : GET /admin/events/:id/edit
  def edit
    # @event est déjà chargé par le before_action :set_event
  end

  # Action update : enregistre les modifications apportées à un événement par l'admin
  # Route : PATCH/PUT /admin/events/:id
  def update
    # Tente de mettre à jour l'événement avec les paramètres filtrés
    if @event.update(event_params)
      # Succès : message de confirmation et redirection
      flash[:notice] = "L'événement \"#{@event.title}\" a été mis à jour avec succès."
      redirect_to admin_event_path(@event)
    else
      # Échec : réaffichage du formulaire avec les erreurs
      flash.now[:alert] = "Une erreur est survenue lors de la modification."
      render :edit, status: :unprocessable_entity
    end
  end

  # Action destroy : supprime définitivement un événement
  # Route : DELETE /admin/events/:id
  def destroy
    # Sauvegarde le titre avant suppression pour l'afficher dans le message flash
    event_title = @event.title

    # Supprime l'événement de la base de données
    @event.destroy

    # Message de confirmation de la suppression
    flash[:notice] = "L'événement \"#{event_title}\" a été supprimé avec succès."

    # Redirige vers la liste de tous les événements admin
    redirect_to admin_events_path
  end

  # ─── Méthodes privées ───────────────────────────────────────────────────────
  private

  # Charge l'événement depuis la base de données via l'ID dans l'URL
  def set_event
    # find() lève une exception si l'ID est introuvable (Rails affiche une page 404)
    @event = Event.find(params[:id])
  end

  # Filtre les paramètres autorisés pour la mise à jour d'un événement par l'admin
  # L'admin peut modifier le contenu ET le statut de validation d'un événement
  def event_params
    # Permet de modifier les champs de contenu ainsi que les champs de validation
    params.require(:event).permit(:title, :description, :date, :location, :validated, :reviewed)
  end
end
