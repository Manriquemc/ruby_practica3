# frozen_string_literal: true

require_relative 'dice'

class Monster
  INITIAL_HEALTH = 5

  def initialize(name, intelligence, strength)
    @name = name
    @intelligence = intelligence
    @strength = strength
    @health = INITIAL_HEALTH
    @row = nil
    @col = nil
  end

  def dead
    @health == 0
  end

  def attack
    Dice.intensity(@strength)
  end

  def set_pos(row, col)
    @row = row
    @col = col
  end

  def to_s
    "Monster: #{@name}, intelligence: #{@intelligence}, strength: #{@strength}\n"
  end

  def got_wounded
    @health -= 1 if @health > 0
  end

  def defend(received_attack)
    isDead = dead
    if !isDead
      defensiveEnergy = Dice.intensity(@intelligence)
      if defensiveEnergy < received_attack
        got_wounded
        isDead = dead
      end
    end
  end
end

