# app/models/event.rb — Modèle Event : représente un événement créé par un utilisateur
# Les événements passent par un processus de validation avant d'être visibles publiquement

class Event < ApplicationRecord
  # ─── Associations ───────────────────────────────────────────────────────────

  # Chaque événement appartient à un utilisateur (son créateur)
  # Un événement ne peut pas exister sans utilisateur associé
  belongs_to :user

  # ─── Validations ────────────────────────────────────────────────────────────

  # Le titre de l'événement est obligatoire
  validates :title, presence: true

  # La description est obligatoire et doit contenir au moins 20 caractères
  validates :description, presence: true, length: { minimum: 20 }

  # La date de l'événement est obligatoire
  validates :date, presence: true

  # Le lieu de l'événement est obligatoire
  validates :location, presence: true

  # ─── Scopes ─────────────────────────────────────────────────────────────────

  # Scope "validated" : retourne uniquement les événements approuvés par l'admin
  # Utilisé dans la partie publique du site pour n'afficher que les événements valides
  # Exemple : Event.validated → [event1, event2, ...]
  scope :validated, -> { where(validated: true) }

  # Scope "pending" : retourne les événements en attente de validation
  # Un événement est "pending" s'il n'a pas encore été examiné (reviewed: false)
  # Utilisé dans le dashboard admin pour lister les événements à traiter
  # Exemple : Event.pending → [event3, event4, ...]
  scope :pending, -> { where(reviewed: false) }

  # Scope "rejected" : retourne les événements examinés mais refusés
  # Un événement est "rejected" s'il a été revu (reviewed: true) mais non validé (validated: false)
  scope :rejected, -> { where(reviewed: true, validated: false) }

  # ─── Méthodes d'instance ────────────────────────────────────────────────────

  # Retourne le statut de l'événement sous forme de chaîne lisible
  # Utilisé dans les vues pour afficher le statut avec un badge Bootstrap
  def status
    # Si l'événement est validé, retourne "Validé"
    return "Validé" if validated

    # Si l'événement a été examiné mais refusé, retourne "Refusé"
    return "Refusé" if reviewed

    # Sinon l'événement est en attente d'examen, retourne "En attente"
    "En attente"
  end

  # Retourne la classe CSS Bootstrap correspondant au statut de l'événement
  # Permet d'afficher des badges colorés dans les vues (vert, rouge, jaune)
  def status_badge_class
    # Badge vert pour les événements validés
    return "success" if validated

    # Badge rouge pour les événements refusés
    return "danger" if reviewed

    # Badge jaune/orange pour les événements en attente
    "warning"
  end
end
