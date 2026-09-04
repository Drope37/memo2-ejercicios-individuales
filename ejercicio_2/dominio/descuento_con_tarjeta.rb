require_relative './promocion_con_descuento'

class DescuentoConTarjeta < PromocionConDescuento
  PAGO_CON_TARJETA = 'tarjeta'.freeze

  def aplicar(item, pago)
    return item.subtotal unless pago.con_tarjeta?

    con_descuento(item)
  end
end
