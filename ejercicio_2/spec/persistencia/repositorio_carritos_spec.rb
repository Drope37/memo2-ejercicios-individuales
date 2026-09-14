require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_carritos'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioCarritos, :integration do
  it 'deberia guardar un carrito y recuperarlo con sus items' do
    repositorio_productos = RepositorioProductos.new
    gaseosa = Producto.new('Gaseosa', 10)
    cereal = Producto.new('Cereal', 5)
    repositorio_productos.save(gaseosa)
    repositorio_productos.save(cereal)
    repositorio = described_class.new(repositorio_productos)
    carrito = Carrito.new(1)
    carrito.agregar(gaseosa, 2)
    carrito.agregar(cereal, 3)

    repositorio.save(carrito)

    expect(repositorio.buscar_por_identificador(1).cantidad_de_items).to eq(5)
  end

  it 'no deberia encontrar un carrito que nunca se uso' do
    repositorio = described_class.new(RepositorioProductos.new)

    expect(repositorio.buscar_por_identificador(99)).to be_nil
  end
end
