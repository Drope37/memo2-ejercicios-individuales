require_relative '../../dominio/item_de_compra'

describe ItemDeCompra do
  it 'deberia exponer el producto y la cantidad' do
    item = described_class.new('Gaseosa', 2)

    expect(item.producto).to eq('Gaseosa')
    expect(item.cantidad).to eq(2)
  end
end
