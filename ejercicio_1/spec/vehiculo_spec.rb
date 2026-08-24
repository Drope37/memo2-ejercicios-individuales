require 'spec_helper'

describe Vehiculo do
    it 'no se puede crear un vehiculo con una cilindrada que no sea 1000, 1600 o 2000' do
        expect { Vehiculo.new(3000, 0) }.to raise_error(CilindradaInvalidaError)
    end
end
