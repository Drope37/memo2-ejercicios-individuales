require_relative './dos_por_uno'
require_relative './descuento_con_tarjeta'
require_relative './descuento_de_fin_de_semana'

class FabricaDePromociones
  TIPOS = {
    '2x1' => DosPorUno,
    'tarjeta' => DescuentoConTarjeta,
    'finde' => DescuentoDeFinDeSemana
  }.freeze

  def self.crear(tipo, producto, descuento)
    TIPOS.fetch(tipo).crear(producto, descuento)
  end

  def self.tipo_de(promocion)
    TIPOS.key(promocion.class)
  end
end
