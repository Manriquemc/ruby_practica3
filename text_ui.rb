# frozen_string_literal: true

# frozen_string_literal: true

require_relative '../directions'
require_relative '../game_state'

class TextUI

  def read_char
    s = gets.chomp
    s[0]
  end

  def next_move
    print "Where? "

    direction = Directions::DOWN
    got_input = false

    while !got_input
      c = read_char
      case c
      when 'w'
        print " UP\n"
        direction = Directions::UP
        got_input = true
      when 's'
        print " DOWN\n"
        direction = Directions::DOWN
        got_input = true
      when 'd'
        print " RIGHT\n"
        direction = Directions::RIGHT
        got_input = true
      when 'a'
        print " LEFT\n"
        direction = Directions::LEFT
        got_input = true
      end
    end

    return direction
  end

  def show_game(game_state)
    puts game_state.labyrinth
    puts game_state.players
    puts game_state.monsters
    puts game_state.currentPlayer
    puts game_state.winner
    puts game_state.log
  end

end
