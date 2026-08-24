class Camioneta
  PRECIO_BASE = 1500
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0

  def initialize(cilindrada, kilometros)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (PRECIO_BASE * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  private

  attr_reader :cilindrada
end
