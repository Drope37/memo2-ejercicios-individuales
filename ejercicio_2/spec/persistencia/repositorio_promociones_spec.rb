require 'integration_helper'
require_relative '../../dominio/descuento_con_tarjeta'
require_relative '../../persistencia/repositorio_promociones'

describe RepositorioPromociones, :integration do
  it 'deberia guardar una promo y recuperarla con su tipo' do
    repositorio = described_class.new
    repositorio.save(DescuentoConTarjeta.new('Gaseosa', 10))

    recuperada = repositorio.all.first

    expect(recuperada).to be_a(DescuentoConTarjeta)
    expect(recuperada.producto).to eq('Gaseosa')
    expect(recuperada.descuento).to eq(10)
  end

  it 'deberia encontrar una promo por su tipo y producto' do
    repositorio = described_class.new
    repositorio.save(DescuentoConTarjeta.new('Gaseosa', 10))

    encontrada = repositorio.buscar_por_tipo_y_producto('tarjeta', 'Gaseosa')

    expect(encontrada).to be_a(DescuentoConTarjeta)
  end

  it 'deberia devolver nil si no hay una promo de ese tipo para ese producto' do
    expect(described_class.new.buscar_por_tipo_y_producto('tarjeta', 'Gaseosa')).to be_nil
  end
end
