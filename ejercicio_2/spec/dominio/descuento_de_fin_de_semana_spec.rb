require 'date'
require_relative '../../dominio/descuento_de_fin_de_semana'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/pago'

describe DescuentoDeFinDeSemana do
  it 'deberia aplicar los sabados' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    pago = Pago.new('efectivo', Date.new(2020, 5, 2))

    expect(promo.aplica_a?(ItemDeCompra.new(gaseosa, 1), pago)).to be true
  end

  it 'deberia aplicar los domingos' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    pago = Pago.new('efectivo', Date.new(2020, 5, 3))

    expect(promo.aplica_a?(ItemDeCompra.new(gaseosa, 1), pago)).to be true
  end

  it 'no deberia aplicar los dias de semana' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)
    pago = Pago.new('efectivo', Date.new(2020, 5, 4))

    expect(promo.aplica_a?(ItemDeCompra.new(gaseosa, 1), pago)).to be false
  end

  it 'deberia descontar el porcentaje sobre el subtotal' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 30)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 1))).to eq(7)
  end
end
