require_relative 'auto'
require_relative 'camioneta'
require_relative 'camion'

class FabricaDeVehiculos
  TIPOS = { 'auto' => Auto, 'camioneta' => Camioneta, 'camion' => Camion }.freeze

  def self.crear(tipo, cilindrada, kilometros)
    TIPOS[tipo].new(cilindrada, kilometros)
  end
end
