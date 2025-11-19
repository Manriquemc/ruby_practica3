# frozen_string_literal: true

class Shield

  def initialize(protection, uses)
    @protection = protection.to_f
    @uses = uses.to_f
  end

  def protect
    if @uses > 0
      @uses -= 1
      @protection

    else
      0.0
    end

  end

  def to_s
    "S[" + @protection.to_s + ", " + @uses.to_s + "]"
  end

  def discard
    Dice.discardElement(@uses)
  end

end
