require_relative './errores'

class DescuentoDeFinDeSemana
  DESCUENTO_MAXIMO = 100

  attr_reader :producto, :descuento

  def initialize(producto, descuento)
    unless descuento.positive? && descuento <= DESCUENTO_MAXIMO
      raise DescuentoInvalido, "el descuento #{descuento} es invalido"
    end

    @producto = producto
    @descuento = descuento
  end
end
