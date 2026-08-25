require 'spec_helper'

describe Camion do
    it 'el coeficiente impositivo de un camion de 1000 cilindradas es 2.0' do
        camion = Camion.new(1000, 1000)
        expect(camion.coeficiente_impositivo).to eq(2.0)
    end

    it 'el valor de mercado de un camion de 1000 cilindradas y 1000 kilometros es 10.0' do
        camion = Camion.new(1000, 1000)
        expect(camion.valor_de_mercado).to eq(10.0)
    end

    it 'el valor de mercado de un camion de 1000 cilindradas y 3000 kilometros es 5.0' do
        camion = Camion.new(1000, 3000)
        expect(camion.valor_de_mercado).to eq(5.0)
    end
end