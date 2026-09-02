class DescuentoConTarjeta
  attr_reader :producto, :descuento

  def initialize(producto, descuento)
    @producto = producto
    @descuento = descuento
  end
end
