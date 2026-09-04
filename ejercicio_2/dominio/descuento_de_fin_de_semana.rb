require 'date'
require_relative './promocion_con_descuento'

class DescuentoDeFinDeSemana < PromocionConDescuento
  def aplicar(item, _metodo_de_pago, fecha)
    return item.subtotal unless fecha.saturday? || fecha.sunday?

    con_descuento(item)
  end
end
