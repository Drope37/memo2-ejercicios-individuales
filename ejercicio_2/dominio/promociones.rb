class Promociones
  def initialize(promociones)
    @promociones = promociones
  end

  def monto_de(item, metodo_de_pago, fecha)
    promocion = @promociones.find { |una_promocion| una_promocion.producto == item.producto }
    return item.subtotal if promocion.nil?

    promocion.aplicar(item, metodo_de_pago, fecha)
  end
end
