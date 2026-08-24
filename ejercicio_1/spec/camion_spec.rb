require 'spec_helper'

describe Camion do
    it 'el coeficiente impositivo de un camion de 1000 cilindradas es 2.0' do
        camion = Camion.new(1000, 1000)
        expect(camion.coeficiente_impositivo).to eq(2.0)
    end
end