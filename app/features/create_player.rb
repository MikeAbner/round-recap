class CreatePlayer
  include Interactor

  def call
    context.fail!(error: "Name is required") if context.name.blank?
    context.fail!(error: "Email is required") if context.email.blank?
    context.fail!(error: "Password is required") if context.password.blank?
    context.fail!(error: "Password Confirmation is required") if context.password_confirmation.blank?
    context.fail!(error: "Password and Password Confirmation do not match") if context.password != context.password_confirmation

    player = Player.new(
      name: context.name,
      email: context.email,
      password: context.password,
      password_confirmation: context.password_confirmation
    )

    if player.save
      context.player = player
    else
      context.fail!(error: player.errors.full_messages.to_sentence)
    end
  end
end
