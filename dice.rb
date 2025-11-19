# frozen_string_literal: true
class Dice
  @@MAX_USES = 5
  @@MAX_INTELLIGENCE = 10.0
  @@MAX_STRENGTH = 10.0
  @@RESURRECT_PROB = 0.3
  @@WEAPONS_REWARD = 2
  @@SHIELDS_REWARD = 3
  @@HEALTH_REWARD = 5
  @@MAX_ATTACK = 3
  @@MAX_SHIELD = 2
  @@generator = Random.new

  def self.randomPos(max)
    @@generator.rand(0...max)
  end

  def self.whoStarts(nplayers)
    @@generator.rand(0...nplayers)
  end

  def self.randomIntelligence
    @@generator.rand * @@MAX_INTELLIGENCE
  end

  def self.randomStrength
    @@generator.rand * @@MAX_STRENGTH
  end

  def self.resurrectPlayer
    @@generator.rand < @@RESURRECT_PROB
  end

  def self.weaponsReward
    @@generator.rand(0..@@WEAPONS_REWARD)   # entero
  end

  def self.shieldsReward
    @@generator.rand(0..@@SHIELDS_REWARD)   # entero
  end

  def self.healthReward
    @@generator.rand(0..@@HEALTH_REWARD)    # entero
  end

  def self.weaponPower
    @@generator.rand * @@MAX_ATTACK         # float
  end

  def self.shieldPower
    @@generator.rand * @@MAX_SHIELD         # float
  end

  def self.usesLeft
    @@generator.rand(0..@@MAX_USES)         # entero
  end

  def self.intensity(competence)
    @@generator.rand * competence           # float
  end

  def self.discardElement(uses_left)
    probabilidad = (@@MAX_USES - uses_left).to_f / @@MAX_USES
    numero = @@generator.rand               # 0.0...1.0
    numero > probabilidad
  end
end
