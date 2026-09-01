class Sistema
  def initialize(repositorio_productos)
    @repositorio_productos = repositorio_productos
  end

  def crear_producto(nombre, precio)
    Producto.new(nombre, precio)
  end
end
