require 'date'
require_relative './errores'
require_relative './fabrica_de_promociones'
require_relative './pago'

class Sistema
  def initialize(carritos:, productos:, promociones:)
    @repositorio_carritos = carritos
    @repositorio_productos = productos
    @repositorio_promociones = promociones
    @fecha = Date.today
  end

  def establecer_fecha(fecha)
    @fecha = Date.parse(fecha.to_s)
  rescue ArgumentError, TypeError
    raise FechaInvalida, "la fecha #{fecha} es invalida"
  end

  def crear_producto(nombre, precio)
    producto = Producto.new(nombre, precio)
    if @repositorio_productos.buscar_por_nombre(nombre)
      raise ProductoRepetido, "el producto #{nombre} ya se encuentra cargado"
    end

    @repositorio_productos.save(producto)
    producto
  end

  def crear_promocion(tipo, nombre_producto, descuento)
    producto = buscar_producto(nombre_producto)
    promocion = FabricaDePromociones.crear(tipo, producto, descuento)

    if @repositorio_promociones.buscar_por_tipo_y_producto(tipo, producto.nombre)
      raise PromocionDuplicada, "ya existe la promocion #{tipo} para #{nombre_producto}"
    end

    @repositorio_promociones.save(promocion)
    promocion
  end

  def agregar_al_carrito(identificador, nombre_producto, cantidad)
    raise CantidadInvalida, "la cantidad #{cantidad} es invalida" unless cantidad.to_i.positive?

    numero = numero_de_carrito(identificador)
    producto = buscar_producto(nombre_producto)
    carrito = @repositorio_carritos.buscar_por_identificador(numero) || Carrito.new(numero)
    carrito.agregar(producto, cantidad)
    @repositorio_carritos.save(carrito)
    carrito
  end

  def pagar(identificador, metodo_de_pago)
    carrito = buscar_carrito(numero_de_carrito(identificador))
    promociones = Promociones.new(@repositorio_promociones.all)
    monto = carrito.monto_a_pagar(promociones, Pago.new(metodo_de_pago, @fecha))
    carrito.vaciar
    @repositorio_carritos.save(carrito)
    monto
  end

  def reset
    @repositorio_carritos.delete_all
    @repositorio_productos.delete_all
    @repositorio_promociones.delete_all
    @fecha = Date.today
  end

  private

  def buscar_producto(nombre)
    producto = @repositorio_productos.buscar_por_nombre(nombre)
    raise ProductoInexistente, "el producto #{nombre} no existe" if producto.nil?

    producto
  end

  def buscar_carrito(identificador)
    carrito = @repositorio_carritos.buscar_por_identificador(identificador)
    raise CarritoInexistente, "el carrito #{identificador} no existe" if carrito.nil?

    carrito
  end

  def numero_de_carrito(identificador)
    Integer(identificador)
  rescue ArgumentError, TypeError
    raise IdentificadorInvalido, "el identificador de carrito #{identificador} es invalido"
  end
end
