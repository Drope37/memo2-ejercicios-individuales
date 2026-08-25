require 'spec_helper'

describe Vehiculo do
    it 'no se puede crear un vehiculo con una cilindrada que no sea 1000, 1600 o 2000' do
        expect { Vehiculo.new(3000, 0) }.to raise_error(CilindradaInvalidaError)
    end

    it 'no se puede crear un vehiculo con kilometros negativos' do
        expect { Vehiculo.new(1000, -1) }.to raise_error(KilometrajeInvalidoError)
    end

    it 'no se puede crear un vehiculo con un kilometraje que no sea entero' do
        expect { Vehiculo.new(1000, 1000.5) }.to raise_error(KilometrajeInvalidoError)
    end

    it 'un vehiculo generico no sabe calcular su coeficiente porque no define un precio base' do
        vehiculo = Vehiculo.new(1000, 0)

        expect { vehiculo.coeficiente_impositivo }.to raise_error(NotImplementedError)
    end
end
