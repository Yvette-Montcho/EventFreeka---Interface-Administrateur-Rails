# app/models/user.rb — Modèle User : représente un utilisateur de l'application
# Ce modèle gère l'authentification via Devise et le statut administrateur

class User < ApplicationRecord
  # Intègre les modules Devise pour gérer l'authentification complète
  # :database_authenticatable → vérifie le mot de passe haché en base de données
  # :registerable          → permet à l'utilisateur de créer/supprimer son compte
  # :recoverable           → réinitialisation du mot de passe par e-mail
  # :rememberable          → option "se souvenir de moi" via cookie
  # :validatable           → valide le format de l'e-mail et la longueur du mot de passe
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  # ─── Associations ───────────────────────────────────────────────────────────

  # Un utilisateur peut créer plusieurs événements
  # dependent: :destroy → si l'utilisateur est supprimé, ses événements le sont aussi
  has_many :events, dependent: :destroy

  # ─── Validations ────────────────────────────────────────────────────────────

  # Le prénom est obligatoire et ne peut pas être vide
  validates :first_name, presence: true

  # Le nom de famille est obligatoire et ne peut pas être vide
  validates :last_name, presence: true

  # ─── Méthodes d'instance ────────────────────────────────────────────────────

  # Retourne le nom complet de l'utilisateur (prénom + nom)
  # Exemple d'utilisation : user.full_name → "Jean Dupont"
  def full_name
    # Concatène le prénom et le nom avec un espace entre les deux
    "#{first_name} #{last_name}"
  end

  # Vérifie si l'utilisateur possède les droits administrateur
  # Encapsule l'attribut booléen is_admin pour une lecture plus expressive
  # Exemple : current_user.admin? → true ou false
  def admin?
    # Retourne la valeur de l'attribut is_admin (true ou false)
    is_admin
  end
end
