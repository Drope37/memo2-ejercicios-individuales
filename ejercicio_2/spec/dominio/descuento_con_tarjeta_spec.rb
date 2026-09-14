require 'date'
require_relative '../../dominio/descuento_con_tarjeta'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/pago'

describe DescuentoConTarjeta do
  it 'deberia aplicar cuando se paga con tarjeta' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 70)
    pago = Pago.new('tarjeta', Date.new(2020, 5, 4))

    expect(promo.aplica_a?(ItemDeCompra.new(gaseosa, 1), pago)).to be true
  end

  it 'no deberia aplicar cuando se paga con efectivo' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 70)
    pago = Pago.new('efectivo', Date.new(2020, 5, 4))

    expect(promo.aplica_a?(ItemDeCompra.new(gaseosa, 1), pago)).to be false
  end

  it 'deberia descontar el porcentaje sobre el subtotal' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 70)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 1))).to eq(3)
  end
end
