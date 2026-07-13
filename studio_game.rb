require_relative "lib/studio_game/berserk_player"
require_relative "lib/studio_game/clumsy_player"
require_relative "lib/studio_game/player"
require_relative "lib/studio_game/game"

player_1 = StudioGame::Player.new("finn", health = 60)
player_2 = StudioGame::Player.new("lucy", health = 90)
player_3 = StudioGame::Player.new("jase")
player_4 = StudioGame::Player.new("alex", health = 125)

game = StudioGame::Game.new("Winner Takes All")

players_file = File.join(__dir__, "players.csv")

game.load_players(ARGV.shift || players_file)

clumsy = StudioGame::ClumsyPlayer.new("klutz", 105, 3)
game.add_player(clumsy)

berserker = StudioGame::BerserkPlayer.new("berserker", 50)
game.add_player(berserker)

loop do
  print"\n How many game rounds? ('Quit/exit' to exit). "
  answer = gets.chomp.downcase

  case answer
  when /^\d+$/
    game.play(answer.to_i)
  when "quit", "exit"
    game.print_stats
    break
  else
    puts "Please enter a number or 'quit/exit'."
  end
end

game.save_high_scores

# game.play(3)
# game.print_stats

# player_5 = Player.new("alvin")
# player_6 = Player.new("simon")
# player_7 = Player.new("theodore")

# game_2 = Game.new("Chipmunks")
# game_2.add_player(player_5)
# game_2.add_player(player_6)
# game_2.add_player(player_7)
# game_2.play
# game_2.print_stats
