# language: es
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

    Regla: agregar el mismo producto dos veces acumula sus unidades
    
        Escenario: C3 - El 2x1 aplica sobre el total de unidades del producto
            Dado la promo DosPorUno para el producto "Gaseosa"
            Cuando compro 3 unidades del producto "Gaseosa"
            Y compro 3 unidades del producto "Gaseosa"
            Y pago con "efectivo"
            Entonces el monto a pagar es 30.0

    Regla: agregar un producto al carrito devuelve la cantidad de items

        Escenario: C4 - Agregar productos devuelve la cantidad de items del carrito
            Cuando compro 2 unidades del producto "Gaseosa"
            Y compro 3 unidades del producto "Cereal"
            Entonces el carrito tiene 5 items
    
    Regla: el carrito se vacia despues del checkout

        Escenario: C5 - Despues de pagar, el carrito arranca de nuevo
            Cuando compro 2 unidades del producto "Gaseosa"
            Y pago con "efectivo"
            Y compro 1 unidad del producto "Cereal"
            Y pago con "efectivo"
            Entonces el monto a pagar es 5.0

    Escenario: C6 - Comprar una cantidad que no es positiva da error
        Cuando intento comprar 0 unidades del producto "Gaseosa"
        Entonces entonces obtengo error

    Escenario: C7 - Pagar un carrito que no existe da error
        Cuando intento pagar el carrito 99 con "efectivo"
        Entonces entonces obtengo error

    Escenario: C8 - Pagar con un identificador de carrito invalido da error
        Cuando intento pagar el carrito "abc" con "efectivo"
        Entonces entonces obtengo error
    
    Escenario: C9 - Agregar a un carrito con identificador invalido da error
        Cuando intento comprar 2 unidades del producto "Gaseosa" en el carrito "abc"
        Entonces entonces obtengo error
