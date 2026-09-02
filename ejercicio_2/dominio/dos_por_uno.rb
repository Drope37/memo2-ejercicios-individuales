class DosPorUno
  attr_reader :producto

  def initialize(producto)
    @producto = producto
  end

  def self.crear(producto, _descuento)
    new(producto)
  end
end
