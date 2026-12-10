# Ejercicios DML de Juegos

Trabaja en **Juegos** con las ocho tablas de DDL vacías. Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios. Guarda las sentencias y las comprobaciones en `03_juegos_dml.sql`.

![Modelo entidad-relación de Juegos](../juegos_er.png)

## Insertar filas { #insertar-filas }

<!-- --8<-- [start:insertar] -->

Ejecuta `BEGIN;` y mantén la misma conexión y transacción hasta terminar el ejercicio 12. Consulta los códigos generados en la pestaña **Datos** de DBeaver antes de utilizarlos en otras tablas.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 0</span></span> {#ejercicio-0}

Inserta primero las provincias, después las ciudades y, por último, los vendedores que necesitarás en las compras.

| Provincia | Ciudad |
| --- | --- |
| Madrid | Madrid |
| Barcelona | Barcelona |
| Castellón | Castellón de la Plana |

| Vendedor | Ciudad | Jefe |
| --- | --- | --- |
| Alicia Serra | Madrid | `NULL` |
| Mateo Vidal | Barcelona | Alicia Serra |
| Nora Soler | Castellón de la Plana | Alicia Serra |

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 1</span></span> {#ejercicio-1}

Inserta en `categorias` cuatro filas en una sola sentencia. Utiliza las descripciones **Realidad virtual**, **Streaming**, **Periféricos** y **Merchandising**.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 2</span></span> {#ejercicio-2}

Inserta estos productos en `productos`. Utiliza los identificadores de las categorías del ejercicio 1.

| nombre | precio | stock | stock_minimo | Categoría |
| --- | ---: | ---: | ---: | --- |
| Visor VR | 249.90 | 5 | 1 | Realidad virtual |
| Mando VR | 39.90 | 8 | `NULL` | Realidad virtual |
| Micrófono Stream USB | 79.90 | 8 | 2 | Streaming |
| Luz para streaming | 24.90 | 12 | 3 | Streaming |
| Alfombrilla XL | 12.90 | 10 | `NULL` | Periféricos |
| Figura pixelada | 18.50 | 6 | 2 | Merchandising |

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 3</span></span> {#ejercicio-3}

Inserta estos jugadores. Busca primero el identificador de cada ciudad en `ciudades`. Guarda los códigos de los jugadores para las compras.

| nombre | direccion | codigo_postal | Ciudad |
| --- | --- | --- | --- |
| Alex Torres | Calle Sol 10 | `28001` | Madrid |
| Berta Gil | `NULL` | `08001` | Barcelona |
| Clara Roca | Calle Mayor 7 | `NULL` | Castellón de la Plana |

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 4</span></span> {#ejercicio-4}

Inserta esta compra y su línea. Utiliza el código que genere la compra.

| Fecha | Jugador | Vendedor | IVA (%) | Descuento (%) |
| --- | --- | --- | ---: | ---: |
| Fecha actual | Alex Torres | Mateo Vidal | 21 | 10 |

| num_linea | Producto | cantidad | precio_unitario | descuento_linea |
| ---: | --- | ---: | ---: | --- |
| 1 | Mando VR | 2 | 39.90 | `NULL` |

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 5</span></span> {#ejercicio-5}

Inserta una segunda compra, esta vez con dos líneas. Utiliza el nuevo código en ambas líneas.

| Fecha | Jugador | Vendedor | IVA (%) | Descuento (%) |
| --- | --- | --- | ---: | ---: |
| Fecha actual | Clara Roca | Nora Soler | 21 | 0 |

| num_linea | Producto | cantidad | precio_unitario | descuento_linea |
| ---: | --- | ---: | ---: | --- |
| 1 | Micrófono Stream USB | 1 | 79.90 | `NULL` |
| 2 | Luz para streaming | 2 | 24.90 | 20 |

<!-- --8<-- [end:insertar] -->

## Eliminar filas { #eliminar-filas }

<!-- --8<-- [start:eliminar] -->

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 6</span></span> {#ejercicio-6}

Borra la compra del ejercicio 5. Comprueba que sus dos líneas se han eliminado en cascada, que la compra del ejercicio 4 conserva su línea y que siguen existiendo la jugadora y los productos.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 7</span></span> {#ejercicio-7}

Localiza los productos con `stock_minimo IS NULL` y comprueba si alguna línea de compra los referencia. Ejecuta `SAVEPOINT antes_de_borrar;` e intenta borrarlos con ese mismo filtro. Explica el resultado y ejecuta `ROLLBACK TO SAVEPOINT antes_de_borrar;` para continuar. Después borra únicamente el producto sin stock mínimo que nunca se ha vendido y comprueba que el otro sigue en la tabla.

<!-- --8<-- [end:eliminar] -->

## Modificar filas { #modificar-filas }

<!-- --8<-- [start:modificar] -->

Utiliza los datos que has introducido y comprueba el resultado de cada modificación antes de continuar.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 8</span></span> {#ejercicio-8}

Quita los códigos postales de todos los jugadores. Comprueba que se conservan las filas y que `codigo_postal` queda a `NULL`.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 9</span></span> {#ejercicio-9}

Sube un 5 % los precios de los productos de **Streaming** y redondea a dos decimales. Obtén el código de la categoría, comprueba con un `SELECT` qué productos cambiarán y muestra los valores antes y después.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 10</span></span> {#ejercicio-10}

Cambia la jefatura de **Nora Soler** para que dependa de **Mateo Vidal**. Comprueba la jerarquía. Explica si una FK reflexiva por sí sola puede impedir ciclos.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 11</span></span> {#ejercicio-11}

Cambia a cero los valores nulos de `descuento_linea`. Comprueba cuántas filas cambian.

<!-- --8<-- [end:modificar] -->

## Transacciones { #transacciones }

<!-- --8<-- [start:transacciones] -->

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 12</span></span> {#ejercicio-12}

Ejecuta `SAVEPOINT antes_de_la_compra;`. Inserta una compra para **Alex Torres** atendida por **Mateo Vidal**, una línea con un producto existente y otra con un código de producto que hayas comprobado que no existe. Tras el error, ejecuta `ROLLBACK TO SAVEPOINT antes_de_la_compra;`. Comprueba que la compra nueva y su primera línea han desaparecido y que sigue existiendo la compra del ejercicio 4.

Al terminar, ejecuta `ROLLBACK;` para dejar vacías las ocho tablas de Juegos y poder repetir la práctica.

<!-- --8<-- [end:transacciones] -->
