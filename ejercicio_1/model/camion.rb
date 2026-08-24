require_relative 'vehiculo'

class Camion < Vehiculo
  PRECIO_BASE = 2000
  COEFICIENTE_DE_DESGASTE = 0.2

  def valor_de_mercado
    (coeficiente_impositivo * precio_base) / desgaste
  end

  private

  def precio_base
    PRECIO_BASE
  end

  def desgaste
    (kilometros + cilindrada) * COEFICIENTE_DE_DESGASTE
  end
end
