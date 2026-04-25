# db/migrate/20260422000001_add_is_admin_to_users.rb
# Migration : ajoute l'attribut booléen is_admin à la table users
# Exécuter avec : rails db:migrate

class AddIsAdminToUsers < ActiveRecord::Migration[7.1]
  def change
    # Ajoute une colonne booléenne "is_admin" à la table "users"
    # default: false → un nouvel utilisateur n'est JAMAIS admin par défaut (sécurité)
    # null: false → la colonne ne peut pas être NULL (toujours true ou false)
    add_column :users, :is_admin, :boolean, default: false, null: false
  end
end
