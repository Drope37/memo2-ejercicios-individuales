require 'spec_helper'

describe Camioneta do
    it 'el coeficiente impositivo de una camioneta de 1000 cilindradas es 1.5' do
        camioneta = Camioneta.new(1000, 1000)
        expect(camioneta.coeficiente_impositivo).to eq(1.5)
    end
end
