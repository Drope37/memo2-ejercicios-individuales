require 'date'
require_relative '../../dominio/dos_por_uno'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/pago'

describe DosPorUno do
  it 'deberia exponer el producto sobre el que aplica' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa)

    expect(promo.producto).to eq(gaseosa)
  end

  it 'deberia cobrar una sola unidad por cada par' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 2),
                         Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(10)
  end

  it 'deberia cobrar la unidad suelta cuando la cantidad es impar' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 3),
                         Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(20)
  end
end
