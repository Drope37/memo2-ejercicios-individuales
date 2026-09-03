require 'integration_helper'
require_relative '../../dominio/carrito'
require_relative '../../persistencia/repositorio_carritos'

describe RepositorioCarritos, :integration do
  it 'deberia guardar un carrito y recuperarlo con sus items' do
    repositorio = described_class.new
    carrito = Carrito.new(1)
    carrito.agregar('Gaseosa', 2)
    carrito.agregar('Cereal', 3)

    repositorio.guardar(carrito)

    expect(repositorio.buscar_por_identificador(1).cantidad_de_items).to eq(5)
  end

  it 'deberia devolver un carrito vacio si nunca se uso ese identificador' do
    expect(described_class.new.buscar_por_identificador(99).cantidad_de_items).to eq(0)
  end
end
