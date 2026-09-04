require_relative './abstract_repository'
require_relative '../dominio/fabrica_de_promociones'

class RepositorioPromociones < AbstractRepository
  self.table_name = :promociones
  self.model_class = 'Promocion'

  def initialize(repositorio_productos)
    super()
    @repositorio_productos = repositorio_productos
  end

  def buscar_por_tipo_y_producto(tipo, producto)
    fila = dataset.first(tipo: tipo, producto: producto)
    load_object(fila) unless fila.nil?
  end

  def all
    load_collection dataset.order(:id).all
  end

  protected

  def load_object(a_hash)
    producto = @repositorio_productos.buscar_por_nombre(a_hash[:producto])
    promocion = FabricaDePromociones.crear(a_hash[:tipo], producto, a_hash[:descuento])
    promocion.id = a_hash[:id]
    promocion
  end

  def changeset(promocion)
    {
      tipo: FabricaDePromociones.tipo_de(promocion),
      producto: promocion.producto.nombre,
      descuento: promocion.descuento
    }
  end
end
