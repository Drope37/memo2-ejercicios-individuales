require 'spec_helper'

describe FabricaDeVehiculos do
    it 'crea un auto cuando el tipo es auto' do
        vehiculo = FabricaDeVehiculos.crear('auto', 1000, 1000)
        expect(vehiculo).to be_a(Auto)
    end

    it 'crea una camioneta cuando el tipo es camioneta' do
        vehiculo = FabricaDeVehiculos.crear('camioneta', 1000, 1000)
        expect(vehiculo).to be_a(Camioneta)
    end
end
