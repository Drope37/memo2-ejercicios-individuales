require_relative 'cilindrada_invalida_error'

class Vehiculo
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0
  CILINDRADAS_VALIDAS = [1000, 1600, 2000].freeze

  def initialize(cilindrada, kilometros)
    validar_cilindrada(cilindrada)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (precio_base * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  private

  attr_reader :cilindrada, :kilometros

  def validar_cilindrada(cilindrada)
    return if CILINDRADAS_VALIDAS.include?(cilindrada)

    raise CilindradaInvalidaError, "la cilindrada #{cilindrada} no es valida"
  end
end
