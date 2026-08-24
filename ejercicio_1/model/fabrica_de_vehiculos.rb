require_relative 'auto'

class FabricaDeVehiculos
  def self.crear(_tipo, cilindrada, kilometros)
    Auto.new(cilindrada, kilometros)
  end
end
