# language: es
Característica: Altas de promos

    Antecedentes:
        Dado el producto "Gaseosa" que cuesta 10

    Regla: se puede dar de alta una promo de cada tipo

        Escenario: PM1 - Alta exitosa de una promo 2x1
            Cuando la promo DosPorUno para el producto "Gaseosa"
            Entonces la promo queda registrada

        Escenario: PM2 - Alta exitosa de una promo Tarjeta
            Cuando la promo Tarjeta para el producto "Gaseosa" con 10 %
            Entonces la promo queda registrada

        Escenario: PM3 - Alta exitosa de una promo Fin de Semana
            Cuando la promo FinDeSemana para el producto "Gaseosa" con 10 %
            Entonces la promo queda registrada

    Regla: una promo solo puede darse de alta sobre un producto que existe

        Escenario: PM4 - Promo sobre un producto que no existe da error
            Cuando la promo DosPorUno para el producto "Agua"
            Entonces entonces obtengo error
    
    Regla: el descuento tiene que ser mayor a 0 y menor o igual a 100

        Escenario: PM5 - Promo Tarjeta con 0% de descuento da error
            Cuando la promo Tarjeta para el producto "Gaseosa" con 0 %
            Entonces entonces obtengo error
        
        Escenario: PM6 - Promo Tarjeta con 100% de descuento se acepta
            Cuando la promo Tarjeta para el producto "Gaseosa" con 100 %
            Entonces la promo queda registrada

        Escenario: PM7 - Promo Tarjeta con 150% de descuento da error
            Cuando la promo Tarjeta para el producto "Gaseosa" con 150 %
            Entonces entonces obtengo error

        Escenario: PM8 - Promo Tarjeta con -10% de descuento da error
            Cuando la promo Tarjeta para el producto "Gaseosa" con -10 %
            Entonces entonces obtengo error

    Escenario: PM9 - Promo con un tipo que no existe da error
        Cuando la promo "3x4" para el producto "Gaseosa"
        Entonces entonces obtengo error
