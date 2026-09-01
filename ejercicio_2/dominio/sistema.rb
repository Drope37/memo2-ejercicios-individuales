class ProductoRepetido < StandardError
end

class Sistema
  def initialize(repositorio_productos)
    @repositorio_productos = repositorio_productos
  end

  def crear_producto(nombre, precio)
    producto = Producto.new(nombre, precio)
    if @repositorio_productos.buscar_por_nombre(nombre)
      raise ProductoRepetido, "el producto #{nombre} ya se encuentra cargado"
    end

    @repositorio_productos.save(producto)
    producto
  end

  def reset
    @repositorio_productos.delete_all
  end
end
