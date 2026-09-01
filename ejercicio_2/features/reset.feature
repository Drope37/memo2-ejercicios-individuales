# language: es
@wip
Característica: Reset del estado

    Regla: el reset borra el estado de la aplicacion

        Escenario: R1 - Despues de resetear se puede volver a crear el mismo producto
            Dado el producto "Gaseosa" que cuesta 10
            Cuando reseteo el estado
            Y creo otro producto "Gaseosa"
            Entonces el producto "Gaseosa" queda registrado
