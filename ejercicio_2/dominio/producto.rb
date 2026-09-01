class PrecioInvalido < StandardError
end

class Producto
  attr_reader :nombre, :precio, :updated_on, :created_on
  attr_accessor :id

  def initialize(nombre, precio, id = nil)
    raise PrecioInvalido, "el precio #{precio} es invalido" unless precio.positive?

    @nombre = nombre
    @precio = precio
    @id = id
  end
end
