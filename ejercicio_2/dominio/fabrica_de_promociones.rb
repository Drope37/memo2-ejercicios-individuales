require_relative './dos_por_uno'
require_relative './descuento_con_tarjeta'
require_relative './descuento_de_fin_de_semana'
require_relative './errores'

class FabricaDePromociones
  TIPOS = {
    '2x1' => DosPorUno,
    'tarjeta' => DescuentoConTarjeta,
    'finde' => DescuentoDeFinDeSemana
  }.freeze

  def self.crear(tipo, producto, descuento)
    clase = TIPOS[tipo]
    raise TipoDePromocionInvalido, "la promocion #{tipo} no existe" if clase.nil?

    clase.crear(producto, descuento)
  end

  def self.tipo_de(promocion)
    TIPOS.key(promocion.class)
  end
end
