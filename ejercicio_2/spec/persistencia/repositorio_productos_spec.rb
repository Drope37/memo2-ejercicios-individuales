require 'integration_helper'
require_relative '../../dominio/producto'
require_relative '../../persistencia/repositorio_productos'

describe RepositorioProductos, :integration do
  it 'deberia guardar y asignar id si el producto es nuevo' do
    gaseosa = Producto.new('Gaseosa', 10)

    described_class.new.save(gaseosa)

    expect(gaseosa.id).not_to be_nil
  end

  it 'deberia encontrar un producto por su nombre' do
    repositorio = described_class.new
    repositorio.save(Producto.new('Gaseosa', 10))

    encontrado = repositorio.buscar_por_nombre('Gaseosa')

    expect(encontrado.nombre).to eq('Gaseosa')
  end

  it 'deberia encontrar un producto sin importar su capitalizacion del nombre' do
    repositorio = described_class.new
    repositorio.save(Producto.new('Gaseosa', 10))

    expect(repositorio.buscar_por_nombre('gaseosa').nombre).to eq('Gaseosa')
  end

  it 'deberia devolver nil si no existe un producto con ese nombre' do
    expect(described_class.new.buscar_por_nombre('Gaseosa')).to be_nil
  end
end
