require_relative './abstract_repository'
require_relative '../dominio/fabrica_de_promociones'

class RepositorioPromociones < AbstractRepository
  self.table_name = :promociones
  self.model_class = 'Promocion'

  protected

  def load_object(a_hash)
    promocion = FabricaDePromociones.crear(a_hash[:tipo], a_hash[:producto], a_hash[:descuento])
    promocion.id = a_hash[:id]
    promocion
  end

  def changeset(promocion)
    {
      tipo: FabricaDePromociones.tipo_de(promocion),
      producto: promocion.producto,
      descuento: promocion.descuento
    }
  end
end
