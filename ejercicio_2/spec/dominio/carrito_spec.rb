require_relative '../../dominio/carrito'
require_relative '../../dominio/producto'

describe Carrito do
  it 'deberia arrancar sin items' do
    carrito = described_class.new(1)

    expect(carrito.cantidad_de_items).to eq(0)
  end

  it 'deberia sumar las unidades de los productos agregados' do
    carrito = described_class.new(1)

    carrito.agregar(Producto.new('Gaseosa', 10), 2)
    carrito.agregar(Producto.new('Cereal', 5), 3)

    expect(carrito.cantidad_de_items).to eq(5)
  end

  it 'deberia calcular el monto a pagar sumando sus items' do
    carrito = described_class.new(1)

    carrito.agregar(Producto.new('Gaseosa', 10), 2)
    carrito.agregar(Producto.new('Cereal', 5), 3)

    expect(carrito.monto_a_pagar(Promociones.new([]))).to eq(35)
  end

  it 'deberia quedar vacio luego de vaciarlo' do
    carrito = described_class.new(1)
    carrito.agregar(Producto.new('Gaseosa', 10), 2)

    carrito.vaciar

    expect(carrito.cantidad_de_items).to eq(0)
  end
end
