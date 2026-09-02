require_relative '../../dominio/fabrica_de_promociones'

describe FabricaDePromociones do
  it 'deberia crear una promocion dos por uno' do
    promo = described_class.crear('2x1', 'Gaseosa', nil)

    expect(promo).to be_a(DosPorUno)
  end
end
