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
end
