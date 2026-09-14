require_relative './abstract_repository'
require_relative '../dominio/carrito'

class RepositorioCarritos < AbstractRepository
  self.table_name = :carritos
  self.model_class = 'Carrito'

  def initialize(repositorio_productos)
    super()
    @repositorio_productos = repositorio_productos
  end

  def save(carrito)
    super
    guardar_items(carrito)
    carrito
  end

  def buscar_por_identificador(identificador)
    fila = dataset.first(identificador: identificador)
    load_object(fila) unless fila.nil?
  end

  def delete_all
    items.delete
    super
  end

  protected

  def load_object(a_hash)
    carrito = Carrito.new(a_hash[:identificador])
    carrito.id = a_hash[:id]
    items.where(carrito_id: carrito.id).each do |fila|
      carrito.agregar(@repositorio_productos.buscar_por_nombre(fila[:producto]), fila[:cantidad])
    end
    carrito
  end

  def changeset(carrito)
    { identificador: carrito.identificador }
  end

  private

  def guardar_items(carrito)
    items.where(carrito_id: carrito.id).delete
    carrito.cada_item do |item|
      items.insert(carrito_id: carrito.id, producto: item.producto.nombre, cantidad: item.cantidad,
                   created_on: Date.today, updated_on: Date.today)
    end
  end

  def items
    DB[:items]
  end
end
