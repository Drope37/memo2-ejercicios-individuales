Cotizador
=========

Esta aplicación expone una API HTTP que, a partir de las especificaciones de un vehículo, calcula su coeficiente impositivo (ci) y su valor de mercado (vm).

    curl "localhost:4567/cotizar?tipo=auto&cilindrada=1000&kilometros=1000"
    {"ci":1.0,"vm":500.0}

Parámetros de entrada:

* tipo: auto | camioneta | camion
* cilindrada: 1000 | 1600 | 2000
* kilometros: número natural o cero

Ambos valores se calculan sin redondear y se redondean a un decimal al general la respuesta.

Si algún parámetro es invalido o no llega, la respuesta es un 400 con el detalle del error:

    curl "localhost:4567/cotizar?tipo=auto&cilindrada=3000&kilometros=1000"
    {"error":"la cilindrada 3000 no es valida"}
