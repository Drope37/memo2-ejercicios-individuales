class Promociones
  def initialize(promociones)
    @promociones = promociones
  end

  def monto_de(item, pago)
    promocion = @promociones.find do |una_promocion|
      una_promocion.producto == item.producto && una_promocion.aplica_a?(item, pago)
    end
    return item.subtotal if promocion.nil?

    promocion.aplicar(item)
  end
end
