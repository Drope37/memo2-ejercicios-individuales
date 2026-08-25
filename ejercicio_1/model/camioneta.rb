require_relative 'vehiculo'

class Camioneta < Vehiculo
  PRECIO_BASE = 1500
  MULTIPLICADOR_VALOR_DE_MERCADO = 3
  COEFICIENTE_DE_DESGASTE = 0.3

  private_constant :PRECIO_BASE, :MULTIPLICADOR_VALOR_DE_MERCADO, :COEFICIENTE_DE_DESGASTE

  def valor_de_mercado
    (MULTIPLICADOR_VALOR_DE_MERCADO * coeficiente_impositivo * precio_base) / desgaste
  end

  private

  def precio_base
    PRECIO_BASE
  end

  def desgaste
    (kilometros + cilindrada) * COEFICIENTE_DE_DESGASTE
  end
end
