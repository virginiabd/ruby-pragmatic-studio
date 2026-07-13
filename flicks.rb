# NÃO POR A EXTENSÃO ".rb"
require_relative "lib/flicks/movie"
require_relative "lib/flicks/movie3d"
require_relative "lib/flicks/playlist"

playlist_1 = Flicks::Playlist.new("Kermit")

movies_file = File.join(__dir__, "movies.csv")

playlist_1.load(ARGV.shift || movies_file)

movie3d = Flicks::Movie3D.new("godzilla", 7, 10)

playlist_1.add_movie(movie3d)

loop do
  print "\n How many viewings? ('Quit' or 'exit' to exit). "

  answer = gets.chomp.downcase

  case answer
  when /^\d+$/
    playlist_1.play(answer.to_i)
  when "quit", "exit"
    playlist_1.print_stats
    break
  else
    puts "Please enter a number or 'Quit/exit'. "
  end
end

playlist_1.save
