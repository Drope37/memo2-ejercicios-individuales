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

    repositorio.guardar(carrito)

    expect(repositorio.buscar_por_identificador(1).cantidad_de_items).to eq(5)
  end

  it 'deberia devolver un carrito vacio si nunca se uso ese identificador' do
    repositorio = described_class.new(RepositorioProductos.new)
    expect(repositorio.buscar_por_identificador(99).cantidad_de_items).to eq(0)
  end
end
