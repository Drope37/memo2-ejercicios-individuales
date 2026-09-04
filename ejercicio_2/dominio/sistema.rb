require_relative './errores'
require_relative './fabrica_de_promociones'

class Sistema
  def initialize(repositorio_carritos, repositorio_productos, repositorio_promociones)
    @repositorio_carritos = repositorio_carritos
    @repositorio_productos = repositorio_productos
    @repositorio_promociones = repositorio_promociones
  end

  def crear_producto(nombre, precio)
    producto = Producto.new(nombre, precio)
    if @repositorio_productos.buscar_por_nombre(nombre)
      raise ProductoRepetido, "el producto #{nombre} ya se encuentra cargado"
    end

    @repositorio_productos.save(producto)
    producto
  end

  def crear_promocion(tipo, producto, descuento)
    promocion = FabricaDePromociones.crear(tipo, producto, descuento)
    unless @repositorio_productos.buscar_por_nombre(producto)
      raise ProductoInexistente, "el producto #{producto} no existe"
    end

    if @repositorio_promociones.buscar_por_tipo_y_producto(tipo, producto)
      raise PromocionDuplicada, "ya existe la promocion #{tipo} para #{producto}"
    end

    @repositorio_promociones.save(promocion)
    promocion
  end

  def agregar_al_carrito(identificador, producto, cantidad)
    unless @repositorio_productos.buscar_por_nombre(producto)
      raise ProductoInexistente, "el producto #{producto} no existe"
    end

    carrito = @repositorio_carritos.buscar_por_identificador(identificador)
    carrito.agregar(producto, cantidad)
    @repositorio_carritos.guardar(carrito)
    carrito
  end

  def reset
    @repositorio_carritos.delete_all
    @repositorio_productos.delete_all
    @repositorio_promociones.delete_all
  end
end
