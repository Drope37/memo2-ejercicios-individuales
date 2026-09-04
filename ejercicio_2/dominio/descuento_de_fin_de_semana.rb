require 'date'
require_relative './promocion_con_descuento'

class DescuentoDeFinDeSemana < PromocionConDescuento
  def aplicar(item, pago)
    return item.subtotal unless pago.en_fin_de_semana?

    con_descuento(item)
  end
end
