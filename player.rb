# frozen_string_literal: true

require_relative 'dice'
require_relative 'weapon'
require_relative 'shield'

class Player
  @@MAX_WEAPONS = 2
  @@MAX_SHIELDS = 3
  @@INITIAL_HEALTH = 10
  @@HITS2LOSE = 3

  def initialize(number, intelligence, strength)
    @number = number
    @intelligence = intelligence
    @strength = strength
    @row = nil
    @col = nil
    @consecutive_hits = 0
    @health = 0
    @weapons = []
    @shields = []
  end

  def getRow
    @row
  end
  def getCol
    @col
  end

  def resurrect
    @weapons = []
    @shields = []
    @health = @@INITIAL_HEALTH
    @consecutive_hits = 0
  end

  def set_pos(row, col)
    @row = row
    @col = col
  end

  def dead
    @health == 0
  end

  def attack
    @strength + sum_weapons
  end

  def sum_shields
    suma = 0.0
    for i in 0...@shields.size
      suma += @shields[i].protect
    end
    return suma
  end

  def defend(received_attack)
    manage_hit(received_attack)
  end

  def to_s
    "P[" + @number.to_s + ", " + @intelligence.to_s + ", " + @strength.to_s + "]"
  end

  def new_weapon
    power = Dice.weaponPower
    uses = Dice.usesLeft
    Weapon.new(power, uses)
  end

  def new_shield
    protection = Dice.shieldPower
    uses = Dice.usesLeft
    Shield.new(protection, uses)
  end

  def defensive_energy
    @intelligence + sum_shields
  end

  def sum_shields
    suma = 0.0
    for s in @shields
      suma += s.protect
    end
    return suma
  end

  def reset_hits
    @consecutive_hits = 0
  end

  def got_wounded
    if @health > 0
      @health -= 1
    end
  end

  def inc_consecutive_hits
    @consecutive_hits += 1
  end

  def move(direction, valid_moves)
    contained = valid_moves.include?(direction)
    if !valid_moves.empty? && !contained then
      return valid_moves[0]
    end
    return direction
  end

  def receive_reward
    wreward = Dice.weaponsReward
    sreward = Dice.shieldsReward
    for i in 0..sreward
      wnew = new_weapon
      receive_weapon(wnew)
    end
    for i in 0..wreward
      snew = new_shield
      receive_shield(snew)
    end
  end

  def receive_weapon(w)
    for i in 0..@weapons.size
      wi = @weapons[i]
      discard = wi.discard
      if discard then
        @weapons.delete_at(i)
        i-= 1
      end
      if @weapons.size > @@MAX_SHIELDS then
        @weapons << w
      end
    end
  end

  def receive_shield(s)
    for i in 0..@shields.size
      si = @shields[i]
      discard = si.discard
      if discard
        @shields.delete_at(i)
        i-= 1
      end
      if @shields.size > @@MAX_SHIELDS
        @shields << si
      end
    end
  end

  def manage_hit(received_attack)
    defense = defensive_energy
    if defense < received_attack
      got_wounded
      inc_consecutive_hits
    else
      reset_hits
    end
    if ((@consecutive_hits == @@HITS2LOSE) || (dead))
      reset_hits
      return true
    else
      return false
    end
  end
end
