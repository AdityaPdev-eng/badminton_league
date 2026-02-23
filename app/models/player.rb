class Player < ApplicationRecord
  has_many :won_matches, class_name: 'Match', foreign_key: 'winner_id', dependent: :destroy
  has_many :lost_matches, class_name: 'Match', foreign_key: 'loser_id', dependent: :destroy
  
  validates :name, presence: true, uniqueness: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  
  def wins_count
    won_matches.count
  end
  
  def losses_count
    lost_matches.count
  end
  
  def matches_played
    wins_count + losses_count
  end
  
  def win_percentage
    return 0 if matches_played.zero?
    (wins_count.to_f / matches_played * 100).round(1)
  end
  
  def self.ranked
    left_joins(:won_matches)
      .group(:id)
      .order('COUNT(matches.id) DESC, players.name ASC')
  end
end
