require_relative './promocion_con_descuento'

class DescuentoConTarjeta < PromocionConDescuento
  def aplica_a?(_item, pago)
    pago.con_tarjeta?
  end
end
