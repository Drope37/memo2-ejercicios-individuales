class Camioneta
  PRECIO_BASE = 1500
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0
  MULTIPLICADOR_VALOR_DE_MERCADO = 3
  COEFICIENTE_DE_DESGASTE = 0.3

  def initialize(cilindrada, kilometros)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (PRECIO_BASE * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  def valor_de_mercado
    (MULTIPLICADOR_VALOR_DE_MERCADO * coeficiente_impositivo * PRECIO_BASE) / desgaste
  end

  private

  attr_reader :cilindrada, :kilometros

  def desgaste
    (kilometros + cilindrada) * COEFICIENTE_DE_DESGASTE
  end
end
