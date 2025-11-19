# frozen_string_literal: true

# frozen_string_literal: true

require_relative '../game'
require_relative 'text_ui'
require_relative 'controller'

class Main
  def self.main
    num_jugadores = 2
    juego = Game.new(num_jugadores)
    vista = TextUI.new
    controlador = Controller.new(juego, vista)
    controlador.play
  end
end

# Ejecutar el método main automáticamente
Main.main