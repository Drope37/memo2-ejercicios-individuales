require_relative './dos_por_uno'

class FabricaDePromociones
  TIPOS = {
    '2x1' => DosPorUno
  }.freeze

  def self.crear(tipo, producto, descuento)
    TIPOS.fetch(tipo).crear(producto, descuento)
  end
end
