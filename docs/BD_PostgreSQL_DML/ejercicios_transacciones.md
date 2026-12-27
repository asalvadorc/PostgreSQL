# Ejercicios de transacciones en Juegos

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 12: Confirmar una transacción</span></span> {#ejercicio-12}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **CATEGORIAS** (<u>id_categoria</u>, descripcion)

    **Realiza estos pasos**

    1. Inicia una transacción.

    2. Inserta la categoría **Juegos educativos**.

    3. Confirma la operación con `COMMIT;`.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `categorias` y comprueba que **Juegos educativos** se conserva tras el `COMMIT`.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 13: Deshacer una transacción</span></span> {#ejercicio-13}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)

    **Realiza estos pasos**

    1. Inicia una transacción.

    2. Cambia a 0 el precio de **Visor VR**.

    3. Comprueba el cambio en DBeaver desde la misma conexión.

    4. Ejecuta `ROLLBACK;`.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `productos` y comprueba que **Visor VR** ha recuperado su precio anterior.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 14: Recuperar un punto de guardado tras un error</span></span> {#ejercicio-14}

!!! ejercicio "Juegos"

    !!! modelo "Modelo relacional"

        - **COMPRAS** (<u>id_compra</u>, fecha, <mark>id_jugador</mark>, <mark>id_vendedor</mark>, iva, descuento)
        - **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

    **Realiza estos pasos**

    1. Inicia la transacción con `BEGIN;`.

    2. Crea un punto de guardado con `SAVEPOINT antes_de_la_compra;`.

    3. Inserta una compra para **Alex Torres** atendida por **Mateo Vidal**.

    4. Añade una línea con un producto existente.

    5. Intenta añadir otra línea con un código de producto que hayas comprobado que no existe.

    6. Tras el error, ejecuta `ROLLBACK TO SAVEPOINT antes_de_la_compra;`.

    7. En la misma conexión de DBeaver, actualiza **Datos** en `compras` y `lineas_compra`. Comprueba que la compra nueva y su primera línea han desaparecido y que sigue existiendo la compra del ejercicio 4.

    8. Ejecuta `ROLLBACK;` para cerrar la transacción.

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** en `compras` y `lineas_compra`. Comprueba que se conservan los datos de los ejercicios anteriores.

[Ver todos los ejercicios del tema](exercicis_de_tot_el_tema.md).
