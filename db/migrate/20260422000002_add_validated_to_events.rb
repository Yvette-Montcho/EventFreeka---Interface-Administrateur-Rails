# db/migrate/20260422000002_add_validated_to_events.rb
# Migration : ajoute les colonnes de validation à la table events
# Stratégie choisie : deux colonnes booléennes (validated + reviewed)
# Exécuter avec : rails db:migrate

class AddValidatedToEvents < ActiveRecord::Migration[7.1]
  def change
    # Colonne "validated" : indique si l'événement est approuvé par l'administrateur
    # default: false → tout nouvel événement commence en attente de validation
    # null: false → doit toujours avoir une valeur (jamais nil)
    add_column :events, :validated, :boolean, default: false, null: false

    # Colonne "reviewed" : indique si l'admin a déjà examiné cet événement
    # default: false → l'événement n'a pas encore été examiné à sa création
    # null: false → doit toujours avoir une valeur (jamais nil)
    # Utilité : permet de distinguer "en attente" (false/false) de "refusé" (false/true)
    add_column :events, :reviewed, :boolean, default: false, null: false
  end
end
