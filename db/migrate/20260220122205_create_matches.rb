class CreateMatches < ActiveRecord::Migration[8.0]
  def change
    create_table :matches do |t|
      t.references :winner, foreign_key: { to_table: :players }, null: false
      t.references :loser, foreign_key: { to_table: :players }, null: false
      t.datetime :played_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.timestamps
    end
    
    add_index :matches, [:winner_id, :loser_id]
  end
end
