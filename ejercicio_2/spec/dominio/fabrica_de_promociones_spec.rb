require_relative '../../dominio/fabrica_de_promociones'

describe FabricaDePromociones do
  it 'deberia crear una promocion dos por uno' do
    promo = described_class.crear('2x1', Producto.new('Gaseosa', 10), nil)

    expect(promo).to be_a(DosPorUno)
  end

  it 'deberia crear una promocion tarjeta' do
    promo = described_class.crear('tarjeta', Producto.new('Gaseosa', 10), 10)

    expect(promo).to be_a(DescuentoConTarjeta)
  end

  it 'deberia crear una promocion finde' do
    promo = described_class.crear('finde', Producto.new('Gaseosa', 10), 10)

    expect(promo).to be_a(DescuentoDeFinDeSemana)
  end

  it 'deberia rechazar un tipo de promocion que no existe' do
    expect do
      described_class.crear('3x4', Producto.new('Gaseosa', 10), nil)
    end.to raise_error(TipoDePromocionInvalido)
  end
end
