class ErrorDeNegocio < StandardError
end

class PrecioInvalido < ErrorDeNegocio
end

class ProductoRepetido < ErrorDeNegocio
end

class DescuentoInvalido < ErrorDeNegocio
end

class ProductoInexistente < ErrorDeNegocio
end

class PromocionDuplicada < ErrorDeNegocio
end
