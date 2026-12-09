# Ejercicios DML de Juegos

Trabaja en **Juegos** con los [datos iniciales cargados](1_introducci.md). Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios. Guarda las sentencias y las comprobaciones en `03_juegos_dml.sql`.

![Modelo entidad-relación de Juegos](../juegos_er.png)

## Insertar filas { #insertar-filas }

<!-- --8<-- [start:insertar] -->

Ejecuta `BEGIN;`. Resuelve los ejercicios 1 a 6 en la misma conexión y en la misma transacción. Usa `RETURNING` para recuperar los códigos generados.

**Ejercicio 1.** Inserta en `categorias` dos filas en una sola sentencia. Usa las descripciones **Realidad virtual** y **Streaming**.

**Ejercicio 2.** Inserta estos productos en `productos`. Usa los identificadores de las categorías del ejercicio 1.

| nombre | precio | stock | stock_minimo | Categoría |
| --- | ---: | ---: | ---: | --- |
| Visor VR | 249.90 | 5 | 1 | Realidad virtual |
| Mando VR | 39.90 | 8 | `NULL` | Realidad virtual |
| Micrófono Stream USB | 79.90 | 8 | 2 | Streaming |
| Luz para streaming | 24.90 | 12 | 3 | Streaming |

**Ejercicio 3.** Inserta estos jugadores. Busca primero el identificador de cada ciudad en `ciudades`. Guarda los códigos de los jugadores para las compras.

| nombre | direccion | codigo_postal | Ciudad |
| --- | --- | --- | --- |
| Alex Torres | Calle Sol 10 | `28001` | Madrid |
| Berta Gil | `NULL` | `08001` | Barcelona |
| Clara Roca | Calle Mayor 7 | `NULL` | Castellón de la Plana |

**Ejercicio 4.** Registra una compra de Alex Torres atendida por el vendedor 2, con fecha actual, IVA 21 % y descuento 10 %. Añade la línea 1 con dos unidades de **Mando VR**, su precio del ejercicio 2 y un descuento de línea del 25 %.

**Ejercicio 5.** Registra una segunda compra, esta vez de Clara Roca, atendida por el vendedor 3, con fecha actual, IVA 21 % y descuento 0 %. Añade dos líneas con estos datos. Usa el código que acaba de generar la compra.

| num_linea | Producto | cantidad | precio_unitario | descuento_linea |
| ---: | --- | ---: | ---: | --- |
| 1 | Micrófono Stream USB | 1 | 79.90 | `NULL` |
| 2 | Luz para streaming | 2 | 24.90 | 20 |

<!-- --8<-- [end:insertar] -->

## Eliminar filas { #eliminar-filas }

<!-- --8<-- [start:eliminar] -->

**Ejercicio 6.** Borra la compra del ejercicio 5. Comprueba que sus dos líneas se han eliminado en cascada, que la compra del ejercicio 4 conserva su línea y que siguen existiendo la jugadora y los productos. Ejecuta `ROLLBACK;` para revertir el bloque de los ejercicios 1 a 6.

**Ejercicio 7.** En una nueva transacción, localiza los productos con `stock_minimo IS NULL` y comprueba si alguna línea de compra los referencia. Intenta borrarlos con ese mismo filtro, explica el resultado y ejecuta `ROLLBACK;` tras el intento.

<!-- --8<-- [end:eliminar] -->

## Modificar filas { #modificar-filas }

<!-- --8<-- [start:modificar] -->

Abre una transacción para cada ejercicio, comprueba los resultados y ejecuta `ROLLBACK;`.

**Ejercicio 8.** Quita los códigos postales de todos los jugadores. Comprueba que se conservan las filas y que `codigo_postal` queda a `NULL`.

**Ejercicio 9.** Sube un 5 % los precios de los productos de **Periféricos** y redondea a dos decimales. Obtén el código de la categoría, comprueba con un `SELECT` qué productos cambiarán y muestra los valores antes y después.

**Ejercicio 10.** Cambia el jefe del vendedor 3 al vendedor 2. Comprueba la jerarquía. Explica si una FK reflexiva por sí sola puede impedir ciclos.

**Ejercicio 11.** Cambia a cero los valores nulos de `descuento_linea`. Comprueba cuántas filas cambian.

<!-- --8<-- [end:modificar] -->

## Transacciones { #transacciones }

<!-- --8<-- [start:transacciones] -->

**Ejercicio 12.** Dentro de una transacción, inserta una compra para el jugador 1 atendida por el vendedor 2, una línea con un producto existente y otra con un código de producto que hayas comprobado que no existe. Ejecuta `ROLLBACK;` tras el error y verifica que la compra y su primera línea no se conservaron.

Después de revertir todos los bloques, deben quedar las **12 compras** y **28 líneas** de la carga inicial.

<!-- --8<-- [end:transacciones] -->
