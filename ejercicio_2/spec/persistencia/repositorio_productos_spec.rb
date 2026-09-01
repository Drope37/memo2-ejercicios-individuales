require 'integration_helper'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioProductos, :integration do
  it 'deberia guardar y asignar id si el producto es nuevo' do
    gaseosa = Producto.new('Gaseosa', 10)

    described_class.new.save(gaseosa)

    expect(gaseosa.id).not_to be_nil
  end
end
