require_relative '../../dominio/promocion_con_descuento'

describe PromocionConDescuento do
  it 'deberia exponer el producto sobre el que aplica y su descuento' do
    gaseosa = Producto.new('Gaseosa', 10)
    promo = described_class.new(gaseosa, 10)

    expect(promo.producto).to eq(gaseosa)
    expect(promo.descuento).to eq(10)
  end

  it 'deberia rechazar un descuento del 0%' do
    expect { described_class.new(Producto.new('Gaseosa', 10), 0) }.to raise_error(DescuentoInvalido)
  end

  it 'deberia rechazar un descuento del 150%' do
    expect do
      described_class.new(Producto.new('Gaseosa', 10), 150)
    end.to raise_error(DescuentoInvalido)
  end

  it 'deberia aceptar un descuento del 100%' do
    promo = described_class.new(Producto.new('Gaseosa', 10), 100)

    expect(promo.descuento).to eq(100)
  end
end
