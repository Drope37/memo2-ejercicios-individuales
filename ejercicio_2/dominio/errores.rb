class ErrorDeNegocio < StandardError
end

class PrecioInvalido < ErrorDeNegocio
end

class ProductoRepetido < ErrorDeNegocio
end
