require 'date'
require_relative '../../dominio/carrito'
require_relative '../../dominio/producto'
require_relative '../../dominio/dos_por_uno'
require_relative '../../dominio/pago'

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

    expect(carrito.monto_a_pagar(Promociones.new([]),
                                 Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(35)
  end

  it 'deberia quedar vacio luego de vaciarlo' do
    carrito = described_class.new(1)
    carrito.agregar(Producto.new('Gaseosa', 10), 2)

    carrito.vaciar

    expect(carrito.cantidad_de_items).to eq(0)
  end

  it 'deberia consolidar las unidades cuando se agrega dos veces el mismo producto' do
    carrito = described_class.new(1)
    gaseosa = Producto.new('Gaseosa', 10)

    carrito.agregar(gaseosa, 3)
    carrito.agregar(gaseosa, 3)

    expect(carrito.monto_a_pagar(Promociones.new([DosPorUno.new(gaseosa)]),
                                 Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(30)
  end
end
