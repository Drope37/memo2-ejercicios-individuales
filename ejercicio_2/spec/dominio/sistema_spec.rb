require_relative '../../dominio/sistema'
require_relative '../../dominio/producto'
require_relative '../../dominio/descuento_con_tarjeta'

describe Sistema do
  it 'deberia rechazar un producto con un nombre que ya existe' do
    gaseosa = Producto.new('Gaseosa', 10)
    repo_productos = double('RepositorioProductos', buscar_por_nombre: gaseosa)
    repo_promos = double('RepositorioPromociones')
    sistema = described_class.new(carritos: double('Carritos'), productos: repo_productos,
                                  promociones: repo_promos)

    expect { sistema.crear_producto('Gaseosa', 20) }.to raise_error(ProductoRepetido)
  end

  it 'deberia rechazar una promo sobre un producto que no existe' do
    repo_productos = double('RepositorioProductos', buscar_por_nombre: nil)
    repo_promos = double('RepositorioPromociones')
    sistema = described_class.new(carritos: double('Carritos'), productos: repo_productos,
                                  promociones: repo_promos)

    expect { sistema.crear_promocion('tarjeta', 'Gaseosa', 10) }.to raise_error(ProductoInexistente)
  end

  it 'deberia rechazar una promo del mismo tipo sobre el mismo producto' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = DescuentoConTarjeta.new(gaseosa, 10)
    repo_productos = double('RepositorioProductos', buscar_por_nombre: gaseosa)
    repo_promos = double('RepositorioPromociones', buscar_por_tipo_y_producto: promo)
    sistema = described_class.new(carritos: double('Carritos'), productos: repo_productos,
                                  promociones: repo_promos)

    expect { sistema.crear_promocion('tarjeta', 'Gaseosa', 20) }.to raise_error(PromocionDuplicada)
  end

  it 'deberia rechazar agregar al carrito un producto que no existe' do
    repo_productos = double('RepositorioProductos', buscar_por_nombre: nil)
    sistema = described_class.new(carritos: double('Carritos'), productos: repo_productos,
                                  promociones: double('Promos'))

    expect { sistema.agregar_al_carrito(1, 'Gaseosa', 2) }.to raise_error(ProductoInexistente)
  end

  it 'deberia rechazar agregar al carrito una cantidad que no es positiva' do
    gaseosa = Producto.new('Gaseosa', 10)
    repo_productos = double('RepositorioProductos', buscar_por_nombre: gaseosa)
    sistema = described_class.new(carritos: double('Carritos'), productos: repo_productos,
                                  promociones: double('Promos'))

    expect { sistema.agregar_al_carrito(1, 'Gaseosa', 0) }.to raise_error(CantidadInvalida)
  end

  it 'deberia rechazar una fecha invalida' do
    sistema = described_class.new(carritos: double('Carritos'), productos: double('Productos'),
                                  promociones: double('Promos'))

    expect { sistema.establecer_fecha('no-es-una-fecha') }.to raise_error(FechaInvalida)
  end

  it 'deberia rechazar el pago de un carrito que no existe' do
    repo_carritos = double('RepositorioCarritos', buscar_por_identificador: nil)
    sistema = described_class.new(carritos: repo_carritos, productos: double('Productos'),
                                  promociones: double('Promos'))

    expect { sistema.pagar(99, 'efectivo') }.to raise_error(CarritoInexistente)
  end

  it 'deberia rechazar el pago con un identificador de carrito que no es un numero' do
    sistema = described_class.new(carritos: double('Carritos'), productos: double('Productos'),
                                  promociones: double('Promos'))

    expect { sistema.pagar('abc', 'efectivo') }.to raise_error(IdentificadorInvalido)
  end

  it 'deberia rechazar agregar al carrito con un identificador que no es un numero' do
    sistema = described_class.new(carritos: double('Carritos'), productos: double('Productos'),
                                  promociones: double('Promos'))

    expect do
      sistema.agregar_al_carrito('abc', 'Gaseosa', 2)
    end.to raise_error(IdentificadorInvalido)
  end
end
