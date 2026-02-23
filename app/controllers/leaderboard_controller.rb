class LeaderboardController < ApplicationController
  def index
    @players = Player.all.includes(:won_matches, :lost_matches)
    @ranked_players = @players.sort_by { |p| [-p.wins_count, p.losses_count, p.name] }
  end
end
