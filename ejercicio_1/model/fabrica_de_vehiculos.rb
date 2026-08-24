require_relative 'auto'
require_relative 'camioneta'

class FabricaDeVehiculos
  TIPOS = { 'auto' => Auto, 'camioneta' => Camioneta }.freeze

  def self.crear(tipo, cilindrada, kilometros)
    TIPOS[tipo].new(cilindrada, kilometros)
  end
end
