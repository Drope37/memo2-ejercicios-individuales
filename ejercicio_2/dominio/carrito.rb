require_relative './item_de_compra'

class Carrito
  attr_reader :identificador

  def initialize(identificador)
    @identificador = identificador
    @items = []
  end

  def agregar(producto, cantidad)
    @items << ItemDeCompra.new(producto, cantidad)
  end

  def cantidad_de_items
    @items.sum(&:cantidad)
  end

  def cada_item(&bloque)
    @items.each(&bloque)
  end

  def monto_a_pagar
    @items.sum(&:subtotal)
  end

  def vaciar
    @items = []
  end
end
