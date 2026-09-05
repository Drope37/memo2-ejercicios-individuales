# Pendientes y decisiones

## Pendientes conocidos

- **Restricciones de integridad en la base**: no se agregaron `UNIQUE` ni `NOT NULL`. Las validaciones viven en el dominio

## Decisiones tomadas

- **El carrito es una entidad persistida**: la tabla `carritos` tiene su propio `id` autogenerado como clave primaria, y el identificador de carrito se guarda como un dato de negocio más. Los ítems referencian al carrito por `carrito_id`, no por el identificador de negocio. Un carrito se crea la primera vez que se le agrega un producto, y pagar uno que no existe es un error de negocio
- **Nombres de producto sin distinguir mayúsculas**: "Gaseosa" y "gaseosa" son el mismo producto, tanto para el alta como para la búsqueda
- **Colisión de promociones**: se aplica la primera promoción cargada que *efectivamente* corresponde al pago, no simplemente la primera cargada. Por eso `Promociones` pregunta `aplica_a?` antes de elegir, y `RepositorioPromociones#all` ordena por `id` para que el orden de alta sea el que decide
- **2x1 con una sola unidad**: no aplica, y la búsqueda continúa con la promoción siguiente
- **Unidades del mismo producto**: se acumulan en un único ítem del carrito
- **Fecha del sistema**: vive en memoria en `Sistema`, la fija `POST /date` y `POST /reset` la vuelve al día de hoy.
- **Errores de negocio**: todos heredan de `ErrorDeNegocio` y un único handler en `app.rb` los traduce a 400 con `{"error": mensaje}`.
`show_exceptions` está en `:after_handler` para que eso valga también fuera del modo test
