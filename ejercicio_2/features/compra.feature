# language: es
@wip
Característica: Compra

    Antecedentes:
        Dado el producto "Gaseosa" que cuesta 10
        Y el producto "Cereal" que cuesta 5

    Regla: el monto es la suma del precio por la cantidad de cada producto

        Escenario: C1 - Compra de un solo producto
            Cuando compro 1 unidad del producto "Gaseosa"
            Y pago con "efectivo"
            Entonces el monto a pagar es 10.0

        Escenario: C2 - Compra de varios productos con cantidades
            Cuando compro 2 unidades del producto "Gaseosa"
            Y compro 3 unidades del producto "Cereal"
            Y pago con "efectivo"
            Entonces el monto a pagar es 35.0
