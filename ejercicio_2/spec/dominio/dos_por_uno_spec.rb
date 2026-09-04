require_relative '../../dominio/dos_por_uno'
require_relative '../../dominio/producto'

describe DosPorUno do
  it 'deberia exponer el producto sobre el que aplica' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa)

    expect(promo.producto).to eq(gaseosa)
  end
end
