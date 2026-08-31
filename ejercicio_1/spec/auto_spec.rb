require 'spec_helper'

describe Auto do
    it 'el coeficiente impositivo de un auto de 1000 cilindradas es 1.0' do
        auto = Auto.new(1000, 1000)
        expect(auto.coeficiente_impositivo).to eq(1.0)
    end

    it 'el coeficiente impositivo de un auto de 1600 cilindradas es 1.6' do
        auto = Auto.new(1600, 1000)
        expect(auto.coeficiente_impositivo).to eq(1.6)
    end

    it 'el coeficiente impositivo de un auto de 2000 cilindradas es 2.0' do
        auto = Auto.new(2000, 1000)
        expect(auto.coeficiente_impositivo).to eq(2.0)
    end

    it 'el valor de mercado de un auto de 1000 cilindradas y 1000 kilometros es 500.0' do
        auto = Auto.new(1000, 1000)
        expect(auto.valor_de_mercado).to eq(500.0)
    end

    it 'el valor de mercado de un auto de 1000 cilindradas y 0 kilometros es 1000.0' do
        auto = Auto.new(1000, 0)
        expect(auto.valor_de_mercado).to eq(1000.0)
    end
end

