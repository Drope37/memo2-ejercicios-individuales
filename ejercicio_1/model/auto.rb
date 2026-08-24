class Auto
  PRECIO_BASE = 1000
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0

  def initialize(cilindrada, kilometros)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (PRECIO_BASE * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  def valor_de_mercado
    500.0
  end

  private

  attr_reader :cilindrada
end
