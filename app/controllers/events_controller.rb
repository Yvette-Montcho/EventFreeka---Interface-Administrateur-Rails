# app/controllers/events_controller.rb
# Controller public pour les événements visibles par tous les utilisateurs
# Seuls les événements VALIDÉS par l'admin sont affichés dans la partie publique
# Les utilisateurs peuvent créer, modifier et supprimer leurs propres événements

class EventsController < ApplicationController
  # Exclut l'authentification pour les actions publiques (index et show)
  # N'importe qui (connecté ou non) peut consulter la liste et le détail des événements
  skip_before_action :authenticate_user!, only: [:index, :show]

  # Filtre : charge l'événement avant les actions show, edit, update, destroy
  before_action :set_event, only: [:show, :edit, :update, :destroy]

  # Filtre : vérifie que l'utilisateur est le créateur de l'événement avant edition/suppression
  before_action :check_owner, only: [:edit, :update, :destroy]

  # Action index : affiche la liste publique des événements validés
  # Route : GET /events (ou root "/" car c'est la root de l'application)
  def index
    # Ne récupère que les événements validés par l'admin (scope :validated du modèle Event)
    # Les événements en attente ou refusés sont invisibles pour le public
    @events = Event.validated.order(date: :asc).includes(:user)
  end

  # Action show : affiche le détail d'un événement validé
  # Route : GET /events/:id
  def show
    # Si l'événement n'est pas validé, on redirige l'utilisateur avec un message
    unless @event.validated?
      # Affiche un message d'information expliquant pourquoi l'événement est inaccessible
      flash[:alert] = "Cet événement est en cours de validation et n'est pas encore disponible."

      # Redirige vers la liste publique des événements
      redirect_to events_path
    end
  end

  # Action new : affiche le formulaire de création d'un nouvel événement
  # Route : GET /events/new
  def new
    # Initialise un nouvel événement vide pour le formulaire de création
    @event = Event.new
  end

  # Action create : enregistre un nouvel événement soumis par l'utilisateur
  # Route : POST /events
  def create
    # Crée un nouvel événement associé à l'utilisateur connecté
    @event = current_user.events.build(event_params)

    # Le nouvel événement est automatiquement en attente (validated: false, reviewed: false)
    # Ces valeurs par défaut sont définies dans la migration de la base de données

    if @event.save
      # Succès : informe l'utilisateur que son événement est en cours de validation
      flash[:notice] = "Votre événement a été soumis et est en attente de validation par un administrateur."

      # Redirige vers la liste des événements publics
      redirect_to events_path
    else
      # Échec : réaffiche le formulaire avec les erreurs de validation du modèle
      render :new, status: :unprocessable_entity
    end
  end

  # Action edit : affiche le formulaire de modification d'un événement existant
  # Route : GET /events/:id/edit
  def edit
    # @event est chargé par set_event, l'appartenance vérifiée par check_owner
    # Quand un événement modifié est re-soumis, il repasse en attente de validation
    @event.validated = false
    @event.reviewed = false
  end

  # Action update : enregistre les modifications d'un événement par son créateur
  # Route : PATCH/PUT /events/:id
  def update
    # Réinitialise le statut de validation : l'événement modifié doit être re-validé
    @event.validated = false
    @event.reviewed = false

    # Tente de mettre à jour l'événement avec les nouveaux paramètres
    if @event.update(event_params)
      # Succès : informe l'utilisateur que l'événement est de nouveau en attente
      flash[:notice] = "Votre événement a été modifié et est de nouveau en attente de validation."
      redirect_to events_path
    else
      # Échec : réaffiche le formulaire d'édition avec les erreurs
      render :edit, status: :unprocessable_entity
    end
  end

  # Action destroy : supprime définitivement un événement (par son créateur)
  # Route : DELETE /events/:id
  def destroy
    # Sauvegarde le titre pour l'afficher dans le message de confirmation
    event_title = @event.title

    # Supprime l'événement de la base de données
    @event.destroy

    # Affiche un message de confirmation de suppression
    flash[:notice] = "L'événement \"#{event_title}\" a été supprimé."

    # Redirige vers la liste publique des événements
    redirect_to events_path
  end

  # ─── Méthodes privées ───────────────────────────────────────────────────────
  private

  # Charge l'événement depuis la base de données via l'ID passé dans l'URL
  def set_event
    # find() lève une exception si l'événement n'existe pas
    @event = Event.find(params[:id])
  end

  # Vérifie que l'utilisateur connecté est bien le créateur de l'événement
  # Empêche un utilisateur de modifier ou supprimer l'événement d'un autre
  def check_owner
    # Si l'utilisateur n'est pas le créateur ET pas admin, on refuse l'accès
    unless @event.user == current_user || current_user.admin?
      # Message d'erreur pour l'utilisateur non autorisé
      flash[:alert] = "Vous ne pouvez modifier que vos propres événements."

      # Redirige vers la liste des événements publics
      redirect_to events_path
    end
  end

  # Filtre les paramètres autorisés pour créer ou modifier un événement
  # Strong Parameters : protège contre les modifications non autorisées des champs
  def event_params
    # L'utilisateur peut modifier uniquement le contenu de l'événement, pas son statut
    params.require(:event).permit(:title, :description, :date, :location)
  end
end
