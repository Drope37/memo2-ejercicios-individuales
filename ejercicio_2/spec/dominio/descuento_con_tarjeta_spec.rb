require_relative '../../dominio/descuento_con_tarjeta'

describe DescuentoConTarjeta do
  it 'deberia exponer el producto sobre el que aplica y su descuento' do
    promo = described_class.new('Gaseosa', 10)

    expect(promo.producto).to eq('Gaseosa')
    expect(promo.descuento).to eq(10)
  end
end
