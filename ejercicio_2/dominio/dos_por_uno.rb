class DosPorUno
  attr_reader :producto, :descuento, :created_on, :updated_on
  attr_accessor :id

  UNIDADES_POR_GRUPO = 2

  def initialize(producto)
    @producto = producto
  end

  def self.crear(producto, _descuento)
    new(producto)
  end

  def aplica_a?(item, _pago)
    item.cantidad >= UNIDADES_POR_GRUPO
  end

  def aplicar(item)
    gratis = item.cantidad / UNIDADES_POR_GRUPO
    (item.cantidad - gratis) * item.producto.precio
  end
end
