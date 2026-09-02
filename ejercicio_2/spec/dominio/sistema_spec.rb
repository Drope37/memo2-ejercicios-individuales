require_relative '../../dominio/sistema'
require_relative '../../dominio/producto'

describe Sistema do
  it 'deberia rechazar un producto con un nombre que ya existe' do
    gaseosa = Producto.new('Gaseosa', 10)
    repositorio_productos = double('RepositorioProductos', buscar_por_nombre: gaseosa)
    repositorio_promociones = double('RepositorioPromociones')
    sistema = described_class.new(repositorio_productos, repositorio_promociones)

    expect { sistema.crear_producto('Gaseosa', 20) }.to raise_error(ProductoRepetido)
  end

  it 'deberia rechazar una promo sobre un producto que no existe' do
    repositorio_productos = double('RepositorioProductos', buscar_por_nombre: nil)
    repositorio_promociones = double('RepositorioPromociones')
    sistema = described_class.new(repositorio_productos, repositorio_promociones)

    expect { sistema.crear_promocion('tarjeta', 'Gaseosa', 10) }.to raise_error(ProductoInexistente)
  end
end
