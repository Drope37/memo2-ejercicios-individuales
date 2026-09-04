require_relative './promocion_con_descuento'

class DescuentoConTarjeta < PromocionConDescuento
  PAGO_CON_TARJETA = 'tarjeta'.freeze

  def aplicar(item, metodo_de_pago, _fecha)
    return item.subtotal unless metodo_de_pago == PAGO_CON_TARJETA

    con_descuento(item)
  end
end
