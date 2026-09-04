require_relative '../../dominio/item_de_compra'
require_relative '../../dominio/producto'

describe ItemDeCompra do
  it 'deberia exponer el producto y la cantidad' do
    gaseosa = Producto.new('Gaseosa', 10)
    item = described_class.new(gaseosa, 2)

    expect(item.producto).to eq(gaseosa)
    expect(item.cantidad).to eq(2)
  end

  it 'deberia calcular su subtotal a partir del precio y la cantidad' do
    item = described_class.new(Producto.new('Gaseosa', 10), 2)

    expect(item.subtotal).to eq(20)
  end
end
