# language: es
Característica: Altas de productos

    Regla: un producto se da de alta con su nombre y su precio

        Escenario: PD1 - Alta exitosa de un producto
            Cuando el producto "Gaseosa" que cuesta 10
            Entonces el producto queda registrado
    
    Regla: no puede crearse un producto con precio 0
    
        Escenario: PD2 - Producto con precio 0 da error
            Cuando el producto "Gaseosa" que cuesta 0
            Entonces entonces obtengo error

    Regla: el nombre y el precio son obligatorios

        Escenario: PD4 - Alta de un producto sin nombre da error
            Cuando doy de alta un producto sin nombre
            Entonces entonces obtengo error

        Escenario: PD5 - Alta de un producto sin precio da error
            Cuando doy de alta un producto sin precio
            Entonces entonces obtengo error

    Escenario: PD6 - Alta de un producto con el mismo nombre en otra capitalizacion da error
        Dado el producto "Gaseosa" que cuesta 10
        Cuando creo otro producto "gaseosa"
        Entonces entonces obtengo error

    Escenario: PD7 - Alta de un producto con el nombre vacio da error
        Cuando el producto "" que cuesta 10
        Entonces entonces obtengo error