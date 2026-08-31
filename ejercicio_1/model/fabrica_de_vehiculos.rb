require_relative 'auto'
require_relative 'camioneta'
require_relative 'camion'
require_relative 'errores'

class FabricaDeVehiculos
  TIPOS = { 'auto' => Auto, 'camioneta' => Camioneta, 'camion' => Camion }.freeze

  private_constant :TIPOS

  def self.crear(tipo, cilindrada, kilometros)
    clase = TIPOS.fetch(tipo) do
      raise TipoDeVehiculoInvalidoError, "el tipo de vehiculo #{tipo} no es valido"
    end

    clase.new(cilindrada, kilometros)
  end
end
