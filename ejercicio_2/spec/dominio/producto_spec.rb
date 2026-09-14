require_relative '../../dominio/producto'

describe Producto do
  it 'deberia exponer su nombre y precio' do
    producto = described_class.new('Gaseosa', 10)

    expect(producto.nombre).to eq('Gaseosa')
    expect(producto.precio).to eq(10)
  end

  it 'deberia rechazar un producto sin nombre' do
    expect { described_class.new(nil, 10) }.to raise_error(NombreInvalido)
  end

  it 'deberia rechazar un producto con el nombre vacio' do
    expect { described_class.new('', 10) }.to raise_error(NombreInvalido)
  end

  it 'deberia rechazar un precio negativo' do
    expect { described_class.new('Gaseosa', -10) }.to raise_error(PrecioInvalido)
  end

  it 'deberia rechazar un precio 0' do
    expect { described_class.new('Gaseosa', 0) }.to raise_error(PrecioInvalido)
  end

  it 'deberia ser igual a otro producto con el mismo nombre' do
    expect(described_class.new('Gaseosa', 10)).to eq(described_class.new('Gaseosa', 20))
  end

  it 'deberia ser igual a otro producto con el mismo nombre en otra capitalizacion' do
    expect(described_class.new('Gaseosa', 10)).to eq(described_class.new('gaseosa', 10))
  end

  it 'no deberia ser igual a algo que no es un producto' do
    expect(described_class.new('Gaseosa', 10)).not_to eq(nil)
  end
end
