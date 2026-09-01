class PrecioInvalido < StandardError
end

class Producto
  attr_reader :nombre, :precio

  def initialize(nombre, precio)
    raise PrecioInvalido, "el precio #{precio} es invalido" if precio.negative?

    @nombre = nombre
    @precio = precio
  end
end
