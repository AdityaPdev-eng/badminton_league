class PlayersController < ApplicationController
  before_action :set_player, only: [:destroy]

  def index
    @players = Player.all.order(:name)
  end

  def new
    @player = Player.new
  end

  def create
    @player = Player.new(player_params)
    
    if @player.save
      redirect_to players_path, notice: 'Player was successfully added.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    if @player.matches_played.zero?
      @player.destroy
      redirect_to players_path, notice: 'Player was successfully removed.'
    else
      redirect_to players_path, alert: 'Cannot remove player who has played matches.'
    end
  end

  private

  def set_player
    @player = Player.find(params[:id])
  end

  def player_params
    params.require(:player).permit(:name, :email)
  end
end
