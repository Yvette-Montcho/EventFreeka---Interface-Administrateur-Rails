# app/controllers/admin/users_controller.rb
# Controller admin pour la gestion CRUD des utilisateurs
# Accessible uniquement aux administrateurs via /admin/users
# Permet de voir, modifier et supprimer n'importe quel utilisateur

class Admin::UsersController < Admin::BaseController
  # Filtre exécuté avant les actions show, edit, update et destroy
  # Charge l'utilisateur depuis la base de données via l'ID dans l'URL
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  # Action index : liste tous les utilisateurs inscrits sur la plateforme
  # Route : GET /admin/users
  def index
    # Récupère tous les utilisateurs triés par date d'inscription (le plus récent en premier)
    # paginate(page:) de Kaminari permet de découper la liste en pages de 20 utilisateurs
    @users = User.order(created_at: :desc).paginate(page: params[:page], per_page: 20)
  end

  # Action show : affiche le profil détaillé d'un utilisateur
  # Route : GET /admin/users/:id
  def show
    # @user est déjà chargé par le before_action :set_user
    # Récupère les événements de cet utilisateur pour les afficher dans sa fiche
    @events = @user.events.order(created_at: :desc)
  end

  # Action edit : affiche le formulaire de modification d'un utilisateur
  # Route : GET /admin/users/:id/edit
  def edit
    # @user est déjà chargé par le before_action :set_user
    # La vue affiche le formulaire pré-rempli avec les données actuelles
  end

  # Action update : enregistre les modifications apportées à un utilisateur
  # Route : PATCH/PUT /admin/users/:id
  def update
    # Tente de mettre à jour l'utilisateur avec les paramètres filtrés
    if @user.update(user_params)
      # Succès : affiche un message de confirmation et redirige vers la liste
      flash[:notice] = "L'utilisateur #{@user.full_name} a été mis à jour avec succès."

      # Redirige vers la page de détail de l'utilisateur modifié
      redirect_to admin_user_path(@user)
    else
      # Échec : réaffiche le formulaire d'édition avec les erreurs de validation
      flash.now[:alert] = "Une erreur est survenue lors de la mise à jour."

      # Recharge la vue edit sans créer de nouvelle requête HTTP
      render :edit, status: :unprocessable_entity
    end
  end

  # Action destroy : supprime définitivement un utilisateur et ses événements
  # Route : DELETE /admin/users/:id
  def destroy
    # Sauvegarde le nom de l'utilisateur avant suppression pour l'afficher dans le message
    user_name = @user.full_name

    # Supprime l'utilisateur (et ses événements grâce à dependent: :destroy sur le modèle)
    @user.destroy

    # Affiche un message de confirmation de suppression
    flash[:notice] = "L'utilisateur #{user_name} a été supprimé avec succès."

    # Redirige vers la liste de tous les utilisateurs
    redirect_to admin_users_path
  end

  # ─── Méthodes privées ───────────────────────────────────────────────────────
  private

  # Charge l'utilisateur depuis la base de données via l'ID passé dans l'URL
  # Utilisée par before_action pour éviter la répétition dans chaque action
  def set_user
    # find() lève une exception ActiveRecord::RecordNotFound si l'ID n'existe pas
    @user = User.find(params[:id])
  end

  # Filtre les paramètres autorisés pour la mise à jour d'un utilisateur
  # Strong Parameters : protège contre l'injection de champs non autorisés (mass assignment)
  def user_params
    # Autorise uniquement ces attributs à être modifiés par l'admin
    # is_admin permet à l'admin de promouvoir/rétrograder un utilisateur
    params.require(:user).permit(:first_name, :last_name, :email, :is_admin)
  end
end
