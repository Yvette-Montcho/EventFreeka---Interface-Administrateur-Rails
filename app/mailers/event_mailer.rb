# app/mailers/event_mailer.rb
# Mailer responsable de l'envoi des e-mails de notification aux utilisateurs
# concernant la validation ou le refus de leurs événements soumis
# Hérite de ApplicationMailer (lui-même hérite de ActionMailer::Base)

class EventMailer < ApplicationMailer
  # Adresse d'expédition par défaut pour tous les e-mails de ce mailer
  # Peut être surchargée dans chaque méthode si nécessaire
  default from: "noreply@eventfreeka.com"

  # Méthode : envoie un e-mail de confirmation à l'utilisateur quand son événement est validé
  # Appelée dans EventSubmissionsController#update quand validated? == true
  # Exemple d'appel : EventMailer.event_validated(@event).deliver_later
  def event_validated(event)
    # Stocke l'événement dans une variable d'instance pour l'utiliser dans la vue e-mail
    @event = event

    # Stocke l'utilisateur créateur de l'événement pour personnaliser l'e-mail
    @user = event.user

    # Prépare l'URL de l'événement pour inclure un lien direct dans l'e-mail
    # url_for génère l'URL absolue (avec le domaine) nécessaire pour les e-mails
    @event_url = event_url(@event)

    # Envoie l'e-mail à l'adresse de l'utilisateur créateur de l'événement
    # subject : objet de l'e-mail affiché dans la boîte de réception
    mail(
      to: @user.email,
      subject: "🎉 Votre événement \"#{@event.title}\" a été validé !"
    )
    # La vue correspondante est app/views/event_mailer/event_validated.html.erb
  end

  # Méthode : envoie un e-mail de notification à l'utilisateur quand son événement est refusé
  # Appelée dans EventSubmissionsController#update quand validated? == false
  # Exemple d'appel : EventMailer.event_rejected(@event).deliver_later
  def event_rejected(event)
    # Stocke l'événement dans une variable d'instance pour l'utiliser dans la vue e-mail
    @event = event

    # Stocke l'utilisateur créateur de l'événement
    @user = event.user

    # Envoie l'e-mail de refus à l'utilisateur
    mail(
      to: @user.email,
      subject: "❌ Votre événement \"#{@event.title}\" n'a pas été validé"
    )
    # La vue correspondante est app/views/event_mailer/event_rejected.html.erb
  end
end
