class Match < ApplicationRecord
  belongs_to :winner, class_name: 'Player'
  belongs_to :loser, class_name: 'Player'
  
  validates :winner_id, presence: true
  validates :loser_id, presence: true
  validate :different_players
  
  scope :recent, -> { order(played_at: :desc).limit(10) }
  
  private
  
  def different_players
    if winner_id == loser_id
      errors.add(:base, "Winner and loser must be different players")
    end
  end
end