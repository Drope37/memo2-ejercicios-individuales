require_relative './errores'

class Producto
  attr_reader :nombre, :precio, :updated_on, :created_on
  attr_accessor :id

  def initialize(nombre, precio)
    raise NombreInvalido, "el nombre #{nombre} es invalido" if nombre.to_s.empty?
    raise PrecioInvalido, "el precio #{precio} es invalido" unless precio&.positive?

    @nombre = nombre
    @precio = precio
  end

  def ==(other)
    other.is_a?(Producto) && nombre.casecmp?(other.nombre)
  end
end
