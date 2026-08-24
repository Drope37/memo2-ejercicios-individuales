class Auto
  PRECIO_BASE = 1000
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0
  DEPRECIACION_POR_KILOMETRO = 0.001

  def initialize(cilindrada, kilometros)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (PRECIO_BASE * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  def valor_de_mercado
    (coeficiente_impositivo * PRECIO_BASE) / (1 + DEPRECIACION_POR_KILOMETRO * kilometros)
  end

  private

  attr_reader :cilindrada, :kilometros
end
