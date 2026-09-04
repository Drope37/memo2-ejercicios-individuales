require_relative './errores'

class PromocionConDescuento
  DESCUENTO_MAXIMO = 100

  attr_reader :producto, :descuento, :created_on, :updated_on
  attr_accessor :id

  def initialize(producto, descuento)
    unless descuento.positive? && descuento <= DESCUENTO_MAXIMO
      raise DescuentoInvalido, "el descuento #{descuento} es invalido"
    end

    @producto = producto
    @descuento = descuento
  end

  def self.crear(producto, descuento)
    new(producto, descuento)
  end

  def aplicar(item, _metodo_de_pago, _fecha)
    item.subtotal
  end

  protected

  def con_descuento(item)
    item.subtotal * (DESCUENTO_MAXIMO - descuento) / DESCUENTO_MAXIMO
  end
end
