require_relative '../../dominio/descuento_de_fin_de_semana'

describe DescuentoDeFinDeSemana do
  it 'deberia exponer el producto sobre el que aplica y su descuento' do
    promo = described_class.new('Gaseosa', 10)

    expect(promo.producto).to eq('Gaseosa')
    expect(promo.descuento).to eq(10)
  end

  it 'deberia rechazar un descuento del 0%' do
    expect { described_class.new('Gaseosa', 0) }.to raise_error(DescuentoInvalido)
  end

  it 'deberia rechazar un descuento del 150%' do
    expect { described_class.new('Gaseosa', 150) }.to raise_error(DescuentoInvalido)
  end

  it 'deberia aceptar un descuento del 100%' do
    promo = described_class.new('Gaseosa', 100)

    expect(promo.producto).to eq('Gaseosa')
    expect(promo.descuento).to eq(100)
  end
end
