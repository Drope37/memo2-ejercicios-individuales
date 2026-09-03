require_relative '../dominio/carrito'

class RepositorioCarritos
  def guardar(carrito)
    dataset.where(carrito: carrito.identificador).delete
    carrito.cada_item do |item|
      dataset.insert(carrito: carrito.identificador, producto: item.producto,
                     cantidad: item.cantidad, created_on: Date.today, updated_on: Date.today)
    end
  end

  def buscar_por_identificador(identificador)
    carrito = Carrito.new(identificador)
    dataset.where(carrito: identificador).each do |fila|
      carrito.agregar(fila[:producto], fila[:cantidad])
    end
    carrito
  end

  def delete_all
    dataset.delete
  end

  private

  def dataset
    DB[:items]
  end
end
