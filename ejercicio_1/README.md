Cotizador
========

Esta aplicación expone una API HTTP que, a partir de las especificaciones de un vehículo, calcula su coeficiente impositivo y su valor de mercado.

    curl "localhost:4567/cotizar?tipo=auto&cilindrada=1000&kilometros=1000"
    { "ci":1.0, "vm":500.0 }

Parametros de entrada:

* tipo: auto | camioneta | camion
* cilindrada: 1000 | 1600 | 2000
* kilometros: número natural o cero
