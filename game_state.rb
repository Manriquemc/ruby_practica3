# frozen_string_literal: true

class GameState

  def initialize(labyrinth, players, monsters, currentPlayer, winner, log)
    @labyrinth = labyrinth.to_s
    @players = players.to_s
    @monsters = monsters.to_s
    @currentPlayer = currentPlayer.to_i
    @winner = !!winner
    @log = log.to_s
  end

  attr_reader :labyrinth, :players, :monsters, :currentPlayer, :winner, :log

end
