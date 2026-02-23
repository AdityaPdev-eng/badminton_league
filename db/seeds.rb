players = [
  { name: 'John Smith', email: 'john@example.com' },
  { name: 'Jane Doe', email: 'jane@example.com' },
  { name: 'Bob Johnson', email: 'bob@example.com' },
  { name: 'Alice Williams', email: 'alice@example.com' },
  { name: 'Mike Brown', email: 'mike@example.com' }
]

puts "Creating players..."
players.each do |player_attrs|
  Player.find_or_create_by(name: player_attrs[:name]) do |p|
    p.email = player_attrs[:email]
    print "."
  end
end
puts "\n#{Player.count} players created."

if Player.count >= 2
  puts "Creating sample matches..."
  players_list = Player.all.to_a
  
  20.times do |i|
    winner, loser = players_list.sample(2)
    match = Match.create(
      winner: winner,
      loser: loser,
      played_at: rand(30.days.ago..Time.now)
    )
    print "." if match.persisted?
  rescue ActiveRecord::RecordInvalid
    print "x"
  end
  puts "\n#{Match.count} matches created."
end

puts "Seed data loaded successfully!"
