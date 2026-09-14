require_relative './abstract_repository'

class RepositorioProductos < AbstractRepository
  self.table_name = :productos
  self.model_class = 'Producto'

  def buscar_por_nombre(nombre)
    fila = dataset.first(Sequel.function(:lower, :nombre) => nombre.downcase)
    load_object(fila) unless fila.nil?
  end

  protected

  def load_object(a_hash)
    producto = Producto.new(a_hash[:nombre], a_hash[:precio])
    producto.id = a_hash[:id]
    producto
  end

  def changeset(producto)
    {
      nombre: producto.nombre,
      precio: producto.precio
    }
  end
end
