require 'integration_helper'
require_relative '../../dominio/producto'
require_relative '../../dominio/descuento_con_tarjeta'
require_relative '../../persistencia/repositorio_productos'
require_relative '../../persistencia/repositorio_promociones'

describe RepositorioPromociones, :integration do
  it 'deberia guardar una promo y recuperarla con su tipo' do
    repositorio_productos = RepositorioProductos.new
    gaseosa = Producto.new('Gaseosa', 10)
    repositorio_productos.save(gaseosa)
    repositorio = described_class.new(repositorio_productos)

    repositorio.save(DescuentoConTarjeta.new(gaseosa, 10))

    recuperada = repositorio.all.first
    expect(recuperada).to be_a(DescuentoConTarjeta)
    expect(recuperada.producto.nombre).to eq('Gaseosa')
    expect(recuperada.descuento).to eq(10)
  end

  it 'deberia encontrar una promo por su tipo y producto' do
    repositorio_productos = RepositorioProductos.new
    gaseosa = Producto.new('Gaseosa', 10)
    repositorio_productos.save(gaseosa)
    repositorio = described_class.new(repositorio_productos)
    repositorio.save(DescuentoConTarjeta.new(gaseosa, 10))

    encontrada = repositorio.buscar_por_tipo_y_producto('tarjeta', 'Gaseosa')

    expect(encontrada).to be_a(DescuentoConTarjeta)
  end

  it 'deberia devolver nil si no hay una promo de ese tipo para ese producto' do
    repositorio = described_class.new(RepositorioProductos.new)

    expect(repositorio.buscar_por_tipo_y_producto('tarjeta', 'Gaseosa')).to be_nil
  end
end
