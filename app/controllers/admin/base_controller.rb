# app/controllers/admin/base_controller.rb
# Controller de base pour TOUS les controllers de l'espace administrateur
# Tous les controllers dans app/controllers/admin/ héritent de ce controller
# Garantit que seuls les administrateurs peuvent accéder aux actions admin

class Admin::BaseController < ApplicationController
  # Applique le filtre check_if_admin avant CHAQUE action de chaque controller admin
  # Si l'utilisateur n'est pas admin, il est redirigé (voir ApplicationController)
  before_action :check_if_admin

  # Utilise le layout "admin" (app/views/layouts/admin.html.erb) pour toutes les vues admin
  # Cela permet d'avoir une mise en page différente de celle du site public
  layout "admin"
end
