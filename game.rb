# frozen_string_literal: true

require_relative 'player'
require_relative 'monster'
require_relative 'labyrinth'
require_relative 'game_state'
require_relative 'dice'

class Game

  @@MAX_ROUNDS = 10

  def initialize(n_players)
    @players = []
    @monsters = []
    @labyrinth = Labyrinth.new(10, 10, 6, 7)
    @log = ""
    @current_player_index = Dice.whoStarts(n_players)

    for i in 0...n_players
      number = ('A'.ord + i).chr
      intelligence = Dice.randomIntelligence
      strength = Dice.randomStrength
      p = Player.new(number, intelligence, strength)
      @players << p
    end
    @current_player = @players[@current_player_index]

  end

  def finished
    return @labyrinth.have_a_winner
  end

  def get_game_state
    return GameState.new(
      @labyrinth.to_s,
      @players.to_s,
      @monsters.to_s,
      @current_player_index,
      finished,
      @log
    )
  end

  def next_player
    if @players.size > 0
      @current_player_index = (@current_player_index + 1) % @players.size
    end
  end

  def log_player_won
    @log += "El jugador ha ganado el combate.\n"
  end

  def log_monster_won
    @log += "El monstruo ha ganado el combate.\n"
  end

  def log_resurrected
    @log += "El jugador ha resucitado.\n"
  end

  def log_player_skip_turn
    @log += "El jugador ha perdido el turno por estar muerto.\n"
  end

  def log_player_no_orders
    @log += "El jugador no ha seguido las instrucciones del jugador humano.\n"
  end

  def log_no_monster
    @log += "El jugador se ha movido a una celda vacía o no ha sido posible moverse.\n"
  end

  def log_rounds(rounds, max)
    @log += "Se han producido " + rounds.to_s + " de " + max.to_s + " rondas de combate.\n"
  end

  def next_step(preferred_direction)
    log = ""
    dead = @current_player.dead


  end

  def actual_direction(preferred_direction)
    def actual_direction(preferred_direction)
      current_row = @current_player.row
      current_col = @current_player.col
      valid_moves = @labyrinth.void_moves(current_row, current_col)
      output = @current_player.move(preferred_direction, valid_moves)
      return output
    end
  end

  def combat(monster)
    rounds = 0
    winner = :PLAYER
    player_attack = @current_player.attack
    lose = monster.defend(player_attack)

    while (!lose && rounds < MAX_ROUNDS)
      winner = :MONSTER
      rounds += 1
      monster_attack = monster.attack
      lose = @current_player.defend(monster_attack)

      if !lose
        player_attack = @current_player.attack
        winner = :PLAYER
      else
        lose = monster.defend(player_attack)
      end
    end
    log_rounds(rounds, MAX_ROUNDS)
    return winner
  end

  def manage_reward(winner)
    if winner == :PLAYER
      @current_player.receive_reward
      log_player_won
    else
      log_monster_won
    end
  end

  def manage_resurrection
    resurrect = Dice.resurrect_player
    if resurrect
      @current_player.resurrect
      log_resurrected
    else
      log_player_skip_turn
    end
  end
end

