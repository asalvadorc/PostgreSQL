# Ejercicios DML de Juegos

Trabaja en **Juegos** con las ocho tablas de DDL vacías. Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios. Guarda las sentencias y las comprobaciones en `03_juegos_dml.sql`.

![Modelo entidad-relación de Juegos](../juegos_er.png)

## Insertar filas { #insertar-filas }

<!-- --8<-- [start:insertar] -->

!!! note "Cómo averiguar el identificador de una fila"

    En los siguientes ejercicios necesitarás el identificador de una fila de otra tabla para completar una **clave ajena (🔑 FK)**. Por ejemplo, para insertar Alcalá de Henares en `ciudades`, necesitarás el código de la provincia de Madrid. Una vez insertadas las provincias, puedes averiguarlo de dos formas.

    1. **Desde DBeaver**. Abre la tabla `provincias`, selecciona la pestaña **Datos** y busca Madrid. Copia el valor de `id_provincia` y escríbelo a mano en el `INSERT` de la ciudad.

        Por ejemplo, si el código de Madrid es `7`, la sentencia queda así.

        ```sql
        INSERT INTO ciudades (nombre, id_provincia)
        VALUES ('Alcalá de Henares', 7);
        ```

        Sustituye `7` por el código que aparezca en tu base de datos.

    2. **Con un `SELECT` dentro del `INSERT`**. Escribe la consulta entre paréntesis en el lugar que corresponde a `id_provincia`.

        ```sql
        INSERT INTO ciudades (nombre, id_provincia)
        VALUES (
            'Alcalá de Henares',
            (SELECT id_provincia FROM provincias WHERE nombre = 'Madrid')
        );
        ```

        Si el `SELECT` devuelve `7`, PostgreSQL guarda ese número en `id_provincia` sin que tengas que escribirlo a mano.

    Recuerda que PostgreSQL genera automáticamente los identificadores `SERIAL`. Omite esas columnas al insertar una fila nueva.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 0: Insertar datos en tablas relacionadas</span></span> {#ejercicio-0}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **PROVINCIAS** (<u>id_provincia</u>, nombre)
        - **CIUDADES** (<u>id_ciudad</u>, nombre, <mark>id_provincia</mark>)
        - **VENDEDORES** (<u>id_vendedor</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>, <mark>id_jefe</mark>)

    **Realiza estos pasos**

    1. **Provincias**. Inserta en `provincias` una fila por cada `nombre`.

        - Madrid
        - Barcelona
        - Castellón

    2. **Ciudades**. Inserta en `ciudades` los siguientes nombres.

        🔑 Para `id_provincia`, busca el código en `provincias` según la referencia de cada línea.

        - **Alcalá de Henares** → código de la provincia de Madrid.
        - **Terrassa** → código de la provincia de Barcelona.
        - **Vila-real** → código de la provincia de Castellón.

    3. **Vendedores**. Inserta primero a Paula Serra en `vendedores` y consulta su identificador antes de insertar a los demás.

        🔑 Para `id_ciudad`, busca el código en `ciudades`. Para `id_jefe`, busca el `id_vendedor` de la persona que supervisa al vendedor.

        - **Paula Serra** → `id_ciudad` de Alcalá de Henares · `id_jefe` = `NULL`.
        - **Mateo Vidal** → `id_ciudad` de Terrassa · `id_jefe` = código de Paula Serra.
        - **Nora Soler** → `id_ciudad` de Vila-real · `id_jefe` = código de Paula Serra.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `provincias`, `ciudades` y `vendedores`. Revisa los códigos de provincia, ciudad y jefe.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 1: Insertar varias filas en una sentencia</span></span> {#ejercicio-1}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **CATEGORIAS** (<u>id_categoria</u>, descripcion)

    **Enunciado**

    Inserta cuatro filas en `categorias` con una sola sentencia. Introduce en `descripcion` estos textos.

    - Realidad virtual
    - Streaming
    - Periféricos
    - Merchandising

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `categorias` y consulta los cuatro identificadores generados para el ejercicio siguiente.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 2: Insertar filas con una clave ajena</span></span> {#ejercicio-2}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **CATEGORIAS** (<u>id_categoria</u>, descripcion)
        - **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)

    **Enunciado**

    Inserta seis filas en `productos`. El texto en negrita es el `nombre` del producto.

    🔑 Busca cada categoría en `categorias` por su descripción. Utiliza su **código** en `id_categoria` para todos los productos del grupo.

    - **🔑 `id_categoria` de Realidad virtual**

        - **Visor VR** · `precio` = 249.90 · `stock` = 5 · `stock_minimo` = 1
        - **Mando VR** · `precio` = 39.90 · `stock` = 8 · `stock_minimo` = `NULL`

    - **🔑 `id_categoria` de Streaming**

        - **Micrófono Stream USB** · `precio` = 79.90 · `stock` = 8 · `stock_minimo` = 2
        - **Luz para streaming** · `precio` = 24.90 · `stock` = 12 · `stock_minimo` = 3

    - **🔑 `id_categoria` de Periféricos**

        - **Alfombrilla XL** · `precio` = 12.90 · `stock` = 10 · `stock_minimo` = `NULL`

    - **🔑 `id_categoria` de Merchandising**

        - **Figura pixelada** · `precio` = 18.50 · `stock` = 6 · `stock_minimo` = 2

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `productos` y comprueba que cada uno de los seis productos tiene el código de su categoría.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 3: Insertar filas con valores nulos</span></span> {#ejercicio-3}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **CIUDADES** (<u>id_ciudad</u>, nombre, <mark>id_provincia</mark>)
        - **JUGADORES** (<u>id_jugador</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>)

    **Enunciado**

    Inserta estas tres filas en `jugadores`. Conserva los códigos postales como texto para mantener los ceros iniciales.

    - **Alex Torres** · `direccion` = Calle Sol 10 · `codigo_postal` = `28801`

        🔑 `id_ciudad` → código de Alcalá de Henares en `ciudades`.

    - **Berta Gil** · `direccion` = `NULL` · `codigo_postal` = `08221`

        🔑 `id_ciudad` → código de Terrassa en `ciudades`.

    - **Clara Roca** · `direccion` = Calle Mayor 7 · `codigo_postal` = `NULL`

        🔑 `id_ciudad` → código de Vila-real en `ciudades`.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `jugadores` y consulta los identificadores que necesitarás en las compras.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 4: Insertar una fila y otra relacionada</span></span> {#ejercicio-4}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **COMPRAS** (<u>id_compra</u>, fecha, <mark>id_jugador</mark>, <mark>id_vendedor</mark>, iva, descuento)
        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Realiza estos pasos**

    1. **Inserta la primera compra** en `compras`.

        - `fecha` = fecha actual · `iva` = 21 · `descuento` = 10
        - 🔑 `id_jugador` → código de Alex Torres en `jugadores`.
        - 🔑 `id_vendedor` → código de Mateo Vidal en `vendedores`.

    2. **Consulta el `id_compra`** que acaba de generar PostgreSQL.

    3. **Inserta una línea** en `lineas_compra`.

        🔑 Utiliza el `id_compra` del paso anterior en esta línea. Busca el `id_producto` en `productos`.

        - **`num_linea` = 1** · `cantidad` = 2 · `precio_unitario` = 39.90 · `descuento_linea` = `NULL`

            🔑 `id_producto` → código de Mando VR.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `compras` y `lineas_compra`. Comprueba que la línea del Mando VR tiene el código de la compra de Alex Torres.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 5: Insertar varias filas con la misma clave ajena</span></span> {#ejercicio-5}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **COMPRAS** (<u>id_compra</u>, fecha, <mark>id_jugador</mark>, <mark>id_vendedor</mark>, iva, descuento)
        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Realiza estos pasos**

    1. **Inserta la segunda compra** en `compras`.

        - `fecha` = fecha actual · `iva` = 21 · `descuento` = 0
        - 🔑 `id_jugador` → código de Clara Roca en `jugadores`.
        - 🔑 `id_vendedor` → código de Nora Soler en `vendedores`.

    2. **Consulta el `id_compra`** que acaba de generar PostgreSQL.

    3. **Inserta dos líneas** en `lineas_compra`.

        🔑 Utiliza el `id_compra` del paso anterior en ambas líneas. Busca el `id_producto` en `productos`.

        - **`num_linea` = 1** · `cantidad` = 1 · `precio_unitario` = 79.90 · `descuento_linea` = `NULL`

            🔑 `id_producto` → código de Micrófono Stream USB.

        - **`num_linea` = 2** · `cantidad` = 2 · `precio_unitario` = 24.90 · `descuento_linea` = 20

            🔑 `id_producto` → código de Luz para streaming.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `compras` y `lineas_compra`. Comprueba que las dos líneas tienen el código de la compra de Clara Roca.

<!-- --8<-- [end:insertar] -->

## Eliminar filas { #eliminar-filas }

<!-- --8<-- [start:eliminar] -->

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 6: Eliminar filas en cascada</span></span> {#ejercicio-6}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **COMPRAS** (<u>id_compra</u>, fecha, <mark>id_jugador</mark>, <mark>id_vendedor</mark>, iva, descuento)
        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Enunciado**

    Borra la compra del ejercicio 5.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza la pestaña **Datos** de `compras` y `lineas_compra`. Revisa qué ha ocurrido con las líneas de las compras de los ejercicios 4 y 5. Comprueba también si se conservan la jugadora y los productos.

    **Reflexiona**. ¿Por qué han desaparecido las dos líneas de la compra del ejercicio 5 si solo has ejecutado un `DELETE` sobre `compras`?

    ??? success "Ver solución"

        La clave ajena `id_compra` de `lineas_compra` se definió con `ON DELETE CASCADE`. Al borrar una compra, PostgreSQL elimina automáticamente las líneas que apuntan a ella. La línea del ejercicio 4 se conserva porque pertenece a otra compra. El borrado tampoco afecta a la jugadora ni a los productos.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 7: Eliminar filas con referencias en otras tablas</span></span> {#ejercicio-7}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)
        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Realiza estos pasos**

    1. Intenta eliminar con **una sola sentencia** `DELETE` todos los productos cuyo `stock_minimo` sea `NULL`. Utiliza la condición `stock_minimo IS NULL`.

    2. Lee el mensaje de error de PostgreSQL. Actualiza la pestaña **Datos** de `productos` en DBeaver y comprueba si se ha eliminado alguno de los dos productos.

    3. En DBeaver, busca los identificadores de ambos productos en la pestaña **Datos** de `lineas_compra`. ¿Cuál aparece en la compra del ejercicio 4?

    4. **Reflexiona**. ¿Por qué falla el borrado? ¿Por qué se conservan los dos productos si solo uno aparece en una línea de compra?

        ??? success "Ver solución"

            **Mando VR** y **Alfombrilla XL** tienen el stock mínimo a `NULL`. La línea de la compra del ejercicio 4 sigue haciendo referencia a **Mando VR** mediante `id_producto`. La clave ajena utiliza `NO ACTION`, por lo que PostgreSQL impide borrar ese producto mientras exista la referencia.

            El `DELETE` se ejecuta como una sola operación. Si falla al eliminar uno de los productos, se anula la sentencia completa. Por eso también se conserva **Alfombrilla XL**.

    5. Elimina únicamente el producto sin stock mínimo que nunca se ha vendido.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `productos` y comprueba que el otro producto con stock mínimo nulo sigue en la tabla.

<!-- --8<-- [end:eliminar] -->

## Modificar filas { #modificar-filas }

<!-- --8<-- [start:modificar] -->

Utiliza los datos que has introducido y comprueba el resultado de cada modificación antes de continuar.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 8: Asignar NULL a una columna en todas las filas</span></span> {#ejercicio-8}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **JUGADORES** (<u>id_jugador</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>)

    **Enunciado**

    Quita los códigos postales de todos los jugadores.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `jugadores` y comprueba que se conservan todas las filas con `codigo_postal` a `NULL`.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 9: Actualizar valores mediante un cálculo</span></span> {#ejercicio-9}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **CATEGORIAS** (<u>id_categoria</u>, descripcion)
        - **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)

    **Realiza estos pasos**

    1. En DBeaver, abre **Datos** en `categorias` y busca el `id_categoria` de **Streaming**.

    2. Abre **Datos** en `productos`. Localiza las filas con ese código y anota sus precios actuales.

    3. Sube un 5 % los precios de los productos de la categoría **Streaming** y redondea los nuevos precios a dos decimales.

    💡 **Pista**. La función `ROUND(valor, decimales)` redondea un número a la cantidad de decimales indicada. Por ejemplo, `ROUND(12.347, 2)` devuelve `12.35`.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `productos` y compara los precios de los productos de la categoría **Streaming** con los valores anteriores.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 10: Modificar una clave ajena reflexiva</span></span> {#ejercicio-10}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **VENDEDORES** (<u>id_vendedor</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>, <mark>id_jefe</mark>)

    **Enunciado**

    Cambia la jefatura de **Nora Soler** para que dependa de **Mateo Vidal**.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `vendedores` y comprueba que el `id_jefe` de Nora coincide con el `id_vendedor` de Mateo.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 11: Sustituir valores nulos por cero</span></span> {#ejercicio-11}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Enunciado**

    Cambia a cero los valores nulos de `descuento_linea`.

    🦫 **Comprueba los resultados en DBeaver**. Comprueba cuántas filas se han modificado y actualiza **Datos** en `lineas_compra` para revisar los descuentos.

<!-- --8<-- [end:modificar] -->
