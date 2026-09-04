require 'date'
require_relative '../../dominio/descuento_de_fin_de_semana'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/pago'

describe DescuentoDeFinDeSemana do
  it 'deberia descontar los sabados' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    item = ItemDeCompra.new(gaseosa, 1)

    expect(promo.aplicar(item, Pago.new('efectivo', Date.new(2020, 5, 2)))).to eq(7)
  end

  it 'deberia descontar los domingos' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    item = ItemDeCompra.new(gaseosa, 1)

    expect(promo.aplicar(item, Pago.new('efectivo', Date.new(2020, 5, 3)))).to eq(7)
  end

  it 'deberia cobrar el precio entero los dias de semana' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    item = ItemDeCompra.new(gaseosa, 1)

    expect(promo.aplicar(item, Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(10)
  end
end
