class PlayersController < ApplicationController
  def create
    result = CreatePlayer.call(name: player_params[:name],
                               email: player_params[:email],
                               password: player_params[:password],
                               password_confirmation: player_params[:password_confirmation])

    if result.success?
      render json: result.player, status: :created
    else
      render json: { errors: result.error || result.player&.errors&.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def player_params
    params.require(:player).permit(:name, :email, :password, :password_confirmation)
  end
end
