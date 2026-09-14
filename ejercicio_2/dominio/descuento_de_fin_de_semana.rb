require_relative './promocion_con_descuento'

class DescuentoDeFinDeSemana < PromocionConDescuento
  def aplica_a?(_item, pago)
    pago.en_fin_de_semana?
  end
end
