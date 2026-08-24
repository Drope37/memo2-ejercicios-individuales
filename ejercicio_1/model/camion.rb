require_relative 'vehiculo'

class Camion < Vehiculo
  PRECIO_BASE = 2000

  private

  def precio_base
    PRECIO_BASE
  end
end
