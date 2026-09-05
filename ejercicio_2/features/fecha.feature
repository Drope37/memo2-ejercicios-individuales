#language: es
Característica: Fecha del sistema

Escenario: F1 - Setear una fecha valida se acepta
    Cuando es "2020-05-02"
    Entonces la fecha queda registrada

Escenario: F2 - Setear una fecha invalida da error
    Cuando es "no-es-una-fecha"
    Entonces entonces obtengo error
