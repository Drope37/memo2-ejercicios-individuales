require 'date'

class Pago
  PAGO_CON_TARJETA = 'tarjeta'.freeze

  def initialize(metodo, fecha)
    @metodo = metodo
    @fecha = fecha
  end

  def con_tarjeta?
    @metodo == PAGO_CON_TARJETA
  end

  def en_fin_de_semana?
    @fecha.saturday? || @fecha.sunday?
  end
end
