require_relative '../../dominio/dos_por_uno'

describe DosPorUno do
  it 'deberia exponer el producto sobre el que aplica' do
    promo = described_class.new('Gaseosa')

    expect(promo.producto).to eq('Gaseosa')
  end
end
