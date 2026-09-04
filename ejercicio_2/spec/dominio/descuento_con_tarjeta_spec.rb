require 'date'
require_relative '../../dominio/descuento_con_tarjeta'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/pago'

describe DescuentoConTarjeta do
  it 'deberia descontar cuando se paga con tarjeta' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 70)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 1),
                         Pago.new('tarjeta', Date.new(2020, 5, 4)))).to eq(3)
  end

  it 'deberia cobrar el precio entero cuando se paga con efectivo' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 70)

    expect(promo.aplicar(ItemDeCompra.new(gaseosa, 1),
                         Pago.new('efectivo', Date.new(2020, 5, 4)))).to eq(10)
  end
end
