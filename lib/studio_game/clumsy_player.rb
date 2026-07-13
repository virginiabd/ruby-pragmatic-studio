require_relative "player"

module StudioGame
  class ClumsyPlayer < Player

    def initialize(name, health = 100, boost_factor = 1)
      super(name, health)
      @boost_factor = boost_factor
    end

    def found_treasure(name, points)
      points = points / 2
      super(name, points)
    end

    def boost
      @boost_factor.times { super }
    end

  end

  if __FILE__ == $0
    clumsy = ClumsyPlayer.new("klutz", 105, 3)

    clumsy.found_treasure("flute", 50)
    clumsy.found_treasure("flute", 50)
    clumsy.found_treasure("flute", 50)
    clumsy.found_treasure("star", 100)

    clumsy.found_treasures.each do |name, points|
      puts "#{name}: #{points} points"
    end
    puts "#{clumsy.points} total points"
  end
end
