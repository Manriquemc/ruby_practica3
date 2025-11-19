# frozen_string_literal: true

class Weapon

  def initialize(power, uses)
    @power = power.to_f
    @uses = uses.to_i
  end

  def attack
    if @uses > 0
      @uses -= 1
      @power

    else
      0.0
    end
  end

  def to_s
    "W[" + @power.to_s + ", " + @uses.to_s + "]"
  end

  def discard
    Dice.discardElement(@uses)
  end
end
