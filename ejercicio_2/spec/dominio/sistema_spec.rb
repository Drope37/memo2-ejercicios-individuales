require_relative '../../dominio/sistema'
require_relative '../../dominio/producto'

describe Sistema do
  it 'deberia rechazar un producto con un nombre que ya existe' do
    repositorio = double('RepositorioProductos', buscar_por_nombre: Producto.new('Gaseosa', 10))
    sistema = described_class.new(repositorio)

    expect { sistema.crear_producto('Gaseosa', 20) }.to raise_error(ProductoRepetido)
  end
end
