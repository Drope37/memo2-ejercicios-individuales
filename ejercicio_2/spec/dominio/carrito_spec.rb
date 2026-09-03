require_relative '../../dominio/carrito'

describe Carrito do
  it 'deberia arrancar sin items' do
    carrito = described_class.new(1)

    expect(carrito.cantidad_de_items).to eq(0)
  end
end
