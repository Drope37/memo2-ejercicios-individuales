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
end

