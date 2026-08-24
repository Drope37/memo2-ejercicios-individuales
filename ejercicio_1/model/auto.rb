require_relative 'vehiculo'

class Auto < Vehiculo
  PRECIO_BASE = 1000
  DEPRECIACION_POR_KILOMETRO = 0.001

  def valor_de_mercado
    (coeficiente_impositivo * precio_base) / (1 + DEPRECIACION_POR_KILOMETRO * kilometros)
  end

  private

  def precio_base
    PRECIO_BASE
  end
end
