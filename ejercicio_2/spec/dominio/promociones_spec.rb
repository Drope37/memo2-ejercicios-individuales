require 'date'
require_relative '../../dominio/promociones'
require_relative '../../dominio/producto'
require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/dos_por_uno'
require_relative '../../dominio/descuento_con_tarjeta'
require_relative '../../dominio/pago'

describe Promociones do
  let(:en_efectivo) { Pago.new('efectivo', Date.new(2020, 5, 4)) }

  it 'deberia cobrar el subtotal cuando no hay promociones' do
    gaseosa = Producto.new('Gaseosa', 10)
    promociones = described_class.new([])

    expect(promociones.monto_de(ItemDeCompra.new(gaseosa, 2), en_efectivo)).to eq(20)
  end

  it 'deberia aplicar la promocion del producto cuando hay una' do
    gaseosa = Producto.new('Gaseosa', 10)
    promociones = described_class.new([DosPorUno.new(gaseosa)])

    expect(promociones.monto_de(ItemDeCompra.new(gaseosa, 2), en_efectivo)).to eq(10)
  end

  it 'deberia cobrar el subtotal cuando la promocion es de otro producto' do
    gaseosa = Producto.new('Gaseosa', 10)
    cereal = Producto.new('Cereal', 5)
    promociones = described_class.new([DosPorUno.new(gaseosa)])

    expect(promociones.monto_de(ItemDeCompra.new(cereal, 2), en_efectivo)).to eq(10)
  end

  it 'deberia usar la siguiente promocion cuando la primera no corresponde al pago' do
    gaseosa = Producto.new('Gaseosa', 10)
    con_tarjeta = DescuentoConTarjeta.new(gaseosa, 70)
    promociones = described_class.new([con_tarjeta, DosPorUno.new(gaseosa)])
    item = ItemDeCompra.new(gaseosa, 2)

    expect(promociones.monto_de(item, en_efectivo)).to eq(10)
  end
end
