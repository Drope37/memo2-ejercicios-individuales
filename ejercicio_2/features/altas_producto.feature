# language: es
Característica: Altas de productos

    Regla: un producto se da de alta con su nombre y su precio

        Escenario: PD1 - Alta exitosa de un producto
            Cuando el producto "Gaseosa" que cuesta 10
            Entonces el producto "Gaseosa" queda registrado

    Regla: el alta de un producto acepta una categoria opcional
        Escenario: PD2 - Alta exitosa de un producto con categoria
            Cuando el producto "Gaseosa" que cuesta 10 y pertenece a la categoria "Bebidas"
            Entonces el producto "Gaseosa" queda registrado
    
    Regla: no puede crearse un producto con precio 0
        @wip
        Escenario: PD3 - Producto con precio 0 da error
            Cuando el producto "Gaseosa" que cuesta 0
            Entonces entonces obtengo error

    Regla: el nombre y el precio son obligatorios
        @wip
        Escenario: PD4 - Alta de un producto sin nombre da error
            Cuando doy de alta un producto sin nombre
            Entonces entonces obtengo error
        @wip
        Escenario: PD5 - Alta de un producto sin precio da error
            Cuando doy de alta un producto sin precio
            Entonces entonces obtengo error
