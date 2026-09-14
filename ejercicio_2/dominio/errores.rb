class ErrorDeNegocio < StandardError
end

class ProductoInexistente < ErrorDeNegocio
end

class ProductoRepetido < ErrorDeNegocio
end

class NombreInvalido < ErrorDeNegocio
end

class PrecioInvalido < ErrorDeNegocio
end

class CantidadInvalida < ErrorDeNegocio
end

class DescuentoInvalido < ErrorDeNegocio
end

class TipoDePromocionInvalido < ErrorDeNegocio
end

class PromocionDuplicada < ErrorDeNegocio
end

class FechaInvalida < ErrorDeNegocio
end

class CarritoInexistente < ErrorDeNegocio
end

class IdentificadorInvalido < ErrorDeNegocio
end
