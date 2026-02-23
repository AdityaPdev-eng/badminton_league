class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:winner, :loser).order(played_at: :desc).limit(50)
  end

  def new
    @match = Match.new
    @players = Player.all.order(:name)
  end

  def create
    @match = Match.new(match_params)
    
    if @match.save
      redirect_to matches_path, notice: 'Match result was successfully recorded.'
    else
      @players = Player.all.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id, :played_at)
  end
end
