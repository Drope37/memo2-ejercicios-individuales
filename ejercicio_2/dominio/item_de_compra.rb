class ItemDeCompra
  attr_reader :producto, :cantidad

  def initialize(producto, cantidad)
    @producto = producto
    @cantidad = cantidad
  end

  def subtotal
    @producto.precio * @cantidad
  end

  def sumar(cantidad)
    @cantidad += cantidad
  end
end
