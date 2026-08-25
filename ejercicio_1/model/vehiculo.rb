require_relative 'errores'

class Vehiculo
  DIVISOR_COEFICIENTE_IMPOSITIVO = 1_000_000.0
  CILINDRADAS_VALIDAS = [1000, 1600, 2000].freeze
  KILOMETRAJE_MINIMO = 0

  private_constant :DIVISOR_COEFICIENTE_IMPOSITIVO, :CILINDRADAS_VALIDAS, :KILOMETRAJE_MINIMO

  def initialize(cilindrada, kilometros)
    validar_cilindrada(cilindrada)
    validar_kilometros(kilometros)
    @cilindrada = cilindrada
    @kilometros = kilometros
  end

  def coeficiente_impositivo
    (precio_base * cilindrada) / DIVISOR_COEFICIENTE_IMPOSITIVO
  end

  private

  attr_reader :cilindrada, :kilometros

  def precio_base
    raise NotImplementedError, 'cada tipo de vehiculo define su precio base'
  end

  def validar_cilindrada(cilindrada)
    return if CILINDRADAS_VALIDAS.include?(cilindrada)

    raise CilindradaInvalidaError, "la cilindrada #{cilindrada} no es valida"
  end

  def validar_kilometros(kilometros)
    return if kilometros.is_a?(Integer) && kilometros >= KILOMETRAJE_MINIMO

    raise KilometrajeInvalidoError, "el kilometraje #{kilometros} no es valido"
  end
end
