require_relative '../../dominio/carrito'

describe Carrito do
  it 'deberia arrancar sin items' do
    carrito = described_class.new(1)

    expect(carrito.cantidad_de_items).to eq(0)
  end

  it 'deberia sumar las unidades de los productos agregados' do
    carrito = described_class.new(1)

    carrito.agregar('Gaseosa', 2)
    carrito.agregar('Cereal', 3)

    expect(carrito.cantidad_de_items).to eq(5)
  end
end
