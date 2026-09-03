class Carrito
  attr_reader :identificador

  def initialize(identificador)
    @identificador = identificador
  end

  def cantidad_de_items
    0
  end
end
