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

  def aplicar(item, _metodo_de_pago, _fecha)
    gratis = item.cantidad / UNIDADES_POR_GRUPO
    (item.cantidad - gratis) * item.producto.precio
  end
end
