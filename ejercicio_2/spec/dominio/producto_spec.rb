require_relative '../../dominio/producto'

describe Producto do
  it 'deberia exponer su nombre y precio' do
    producto = described_class.new('Gaseosa', 10)

    expect(producto.nombre).to eq('Gaseosa')
    expect(producto.precio).to eq(10)
  end
end
