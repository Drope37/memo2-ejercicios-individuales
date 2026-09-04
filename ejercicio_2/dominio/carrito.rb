require_relative './item_de_compra'
require_relative './promociones'

class Carrito
  attr_reader :identificador

  def initialize(identificador)
    @identificador = identificador
    @items = []
  end

  def agregar(producto, cantidad)
    item = @items.find { |un_item| un_item.producto == producto }
    return item.sumar(cantidad) unless item.nil?

    @items << ItemDeCompra.new(producto, cantidad)
  end

  def cantidad_de_items
    @items.sum(&:cantidad)
  end

  def cada_item(&bloque)
    @items.each(&bloque)
  end

  def monto_a_pagar(promociones, metodo_de_pago, fecha)
    @items.sum { |item| promociones.monto_de(item, metodo_de_pago, fecha) }
  end

  def vaciar
    @items = []
  end
end
