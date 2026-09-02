require_relative './errores'

class DescuentoConTarjeta
  attr_reader :producto, :descuento

  def initialize(producto, descuento)
    raise DescuentoInvalido, "el descuento #{descuento} es invalido" unless descuento.positive?

    @producto = producto
    @descuento = descuento
  end
end
