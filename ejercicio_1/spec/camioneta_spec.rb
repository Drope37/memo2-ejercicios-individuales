require 'spec_helper'

describe Camioneta do
    it 'el coeficiente impositivo de una camioneta de 1000 cilindradas es 1.5' do
        camioneta = Camioneta.new(1000, 1000)
        expect(camioneta.coeficiente_impositivo).to eq(1.5)
    end

    it 'el valor de mercado de una camioneta de 1000 cilindradas y 1000 kilometros es 11.25' do
        camioneta = Camioneta.new(1000, 1000)
        expect(camioneta.valor_de_mercado).to eq(11.25)
    end

    it 'el valor de mercado de una camioneta de 1000 cilindradas y 2000 kilometros es 7.5' do
        camioneta = Camioneta.new(1000, 2000)
        expect(camioneta.valor_de_mercado).to eq(7.5)
    end
end
