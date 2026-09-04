class Promociones
  def initialize(promociones)
    @promociones = promociones
  end

  def monto_de(item)
    promocion = @promociones.find do |una_promocion|
      una_promocion.producto.nombre == item.producto.nombre
    end
    return item.subtotal if promocion.nil?

    promocion.aplicar(item)
  end
end
