require_relative './errores'

class Producto
  attr_reader :nombre, :precio, :updated_on, :created_on
  attr_accessor :id

  def initialize(nombre, precio)
    raise PrecioInvalido, "el precio #{precio} es invalido" unless precio.positive?

    @nombre = nombre
    @precio = precio
  end
end
