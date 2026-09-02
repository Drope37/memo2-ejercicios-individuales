class DosPorUno
  attr_reader :producto, :descuento, :created_on, :updated_on
  attr_accessor :id

  def initialize(producto)
    @producto = producto
  end

  def self.crear(producto, _descuento)
    new(producto)
  end
end
