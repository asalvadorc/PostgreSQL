<a id="ejercicios-juegos"></a>

# Ejercicios: Dominios y tipos

Realiza estos ejercicios de ampliación después de estudiar CREATE TABLE, restricciones, dominios y tipos enumerados. Realiza los **ejercicios 14–20** en **Juegos** con tablas auxiliares.

Consulta el [anexo de expresiones regulares y patrones](../anexo_patrones.md) para escribir los `CHECK` que validan formatos de texto.

🦫 **DBeaver — Comprobaciones gráficas (14–20).** Abre la pestaña **Datos**, añade una fila y deja sin rellenar el identificador `SERIAL`. Guarda cada prueba por separado y descarta los cambios si se rechaza la fila.

Si el desplegable del enumerado solo ofrece las etiquetas válidas, comprueba ahí que la etiqueta incorrecta no está disponible. Si el editor permite escribirla, intenta guardar la fila y comprueba el rechazo.

En los ejercicios 19 y 20, abre el editor de valores de la celda compuesta. Si DBeaver muestra el valor como texto, escribe los atributos entre paréntesis, separados por comas y en el orden del tipo. Para probar un atributo nulo, deja vacía su posición, como en `(,RPG01,Activa)`. Para probar un valor nulo en una columna simple, usa la opción del editor para establecer `NULL`.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 14: Combinar dominio, tipo y restricciones</span></span> {#ejercicio-14-combinar-dominio-tipo-y-restricciones}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones.

    **Modelo relacional**

    **PRODUCTOS_DEMO** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, codigo_barras, estado)

    - PK: (id_producto)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_barras`**, basado en `VARCHAR(13)`, para admitir únicamente textos formados por exactamente 13 dígitos.

    2. **Crea el tipo enumerado `tipo_estado_producto`**, con los valores `Disponible`, `Agotado` y `En espera`.

    3. **Crea los dominios reutilizables.** Define `dom_importe_positivo` sobre `NUMERIC(10,2)` y `dom_entero_positivo` sobre `INTEGER`. En ambos, usa un `CHECK` que exija un valor mayor que cero. Aplica el primero a `precio` y conserva los dos para los ejercicios siguientes.

    4. **Crea la tabla `productos_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_producto` y decláralo como clave primaria. Aplica el dominio de código de barras a `codigo_barras` y el tipo enumerado a `estado`.

    5. **Añade las validaciones de stock.** El stock y el stock mínimo deben ser no negativos. Define además `stock >= stock_minimo` como **restricción de tabla con nombre**.

    6. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos**, añadiendo una fila válida y varias que deban rechazarse. Guarda cada fila por separado y descarta los cambios de las filas rechazadas.

    7. **Reflexiona**: explica por qué en un inventario real puede ser útil permitir que el stock esté por debajo del mínimo.

    8. **Elimina los objetos de demostración.** Elimina la tabla, el enumerado y el dominio del código de barras. Conserva `dom_importe_positivo` y `dom_entero_positivo` hasta el final del ejercicio 20.

    El dominio solo comprueba el formato de 13 dígitos: no verifica el dígito de control del código de barras ni indica el país de fabricación.

Guarda las sentencias de los ejercicios **14–20** en `juegos.sql` y conserva las ocho tablas definitivas de la tienda.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 15: Dominios y tipos para jugadores</span></span> {#ejercicio-15-dominios-y-tipos-para-jugadores}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **JUGADORES_DEMO** (<u>id_jugador</u>, nombre, codigo_postal, nivel, fecha_alta)

    - PK: (id_jugador)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_postal`**, basado en `VARCHAR(5)`, para admitir únicamente códigos postales españoles formados por exactamente cinco dígitos.

    2. **Crea el tipo enumerado `tipo_nivel_jugador`**, con los valores `Principiante`, `Intermedio` y `Experto`.

    3. **Crea la tabla `jugadores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_jugador` y decláralo como clave primaria. Aplica el dominio a `codigo_postal` y el tipo enumerado a `nivel`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - `fecha_alta` no puede ser posterior a la fecha actual.

    💡 **Pista:** `CURRENT_DATE` devuelve la fecha actual; se escribe con guion bajo, sin paréntesis y sin comillas. Para introducir una fecha, utiliza el formato `AAAA-MM-DD`, por ejemplo `2026-01-15`. En una sentencia SQL, una fecha literal se escribe entre comillas simples (`'2026-01-15'`); en el editor de datos de DBeaver, utiliza el selector de fecha o escribe el valor sin las comillas SQL.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos**, añadiendo una fila válida y, por separado, un jugador con un código postal incorrecto, otro con un nivel inexistente y otro con una fecha futura.

    6. **Guarda cada fila por separado y descarta los cambios de las filas rechazadas.**

    7. **Reflexiona:** explica por qué el uso de un tipo enumerado puede ser más adecuado que almacenar el nivel como texto libre.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 16: Dominios y tipos para compras</span></span> {#ejercicio-16-dominios-y-tipos-para-compras}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **COMPRAS_DEMO** (<u>id_compra</u>, fecha, importe_total, metodo_pago, referencia_pago)

    - PK: (id_compra)

    Realiza estos pasos:

    1. **Crea el dominio `dom_referencia_pago`**, basado en `VARCHAR(12)`, para admitir únicamente textos que comiencen por las letras `PG` seguidas de exactamente 10 dígitos. Ejemplos válidos: `PG1234567890` y `PG0000000001`.

    2. **Crea el tipo enumerado `tipo_metodo_pago`**, con los valores `Tarjeta`, `Efectivo` y `Transferencia`.

    3. **Crea la tabla `compras_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_compra` y decláralo como clave primaria. Aplica el dominio a `referencia_pago` y el tipo enumerado a `metodo_pago`.

    4. **Añade las validaciones:**

        - Reutiliza `dom_importe_positivo`, creado en el ejercicio 14, en `importe_total`.
        - `fecha` no puede ser posterior a la fecha actual.

    💡 **Pista:** `CURRENT_DATE` devuelve la fecha actual; se escribe con guion bajo, sin paréntesis y sin comillas. Para introducir una fecha, utiliza el formato `AAAA-MM-DD`, por ejemplo `2026-01-15`. En una sentencia SQL, una fecha literal se escribe entre comillas simples (`'2026-01-15'`); en el editor de datos de DBeaver, utiliza el selector de fecha o escribe el valor sin las comillas SQL.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos**, añadiendo una fila válida y filas que deban rechazarse por una referencia de pago incorrecta, un método de pago inexistente, un importe negativo y una fecha futura.

    6. **Guarda cada fila por separado y descarta los cambios de las filas rechazadas.**

    7. **Reflexiona:** explica qué ventajas aporta un dominio frente a repetir la misma restricción `CHECK` en varias tablas.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 17: Dominios y tipos para líneas de compra</span></span> {#ejercicio-17-dominios-y-tipos-para-lineas-de-compra}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **LINEAS_COMPRA_DEMO** (<u>id_compra, num_linea</u>, id_producto, cantidad, precio_unitario, descuento_linea, estado_linea, observacion)

    - PK: (id_compra, num_linea)

    Realiza estos pasos:

    1. **Crea el dominio `dom_observacion_linea`**, basado en `VARCHAR(100)`, para admitir únicamente textos de entre 10 y 100 caracteres.

    💡 **Pista:** `char_length()` cuenta los caracteres de un texto. En el `CHECK` del dominio, usa `char_length(VALUE)` para obtener la longitud de la observación.

    2. **Crea el tipo enumerado `tipo_estado_linea`**, con los valores `Pendiente`, `Preparada`, `Entregada` y `Cancelada`.

    3. **Crea la tabla `lineas_compra_demo`** con los campos del modelo y su clave primaria compuesta. Utiliza el dominio en `observacion` y el tipo enumerado en `estado_linea`.

    4. **Añade las validaciones:**

        - Reutiliza `dom_entero_positivo` en `id_compra`, `num_linea`, `id_producto` y `cantidad`.
        - Reutiliza `dom_importe_positivo` en `precio_unitario`.
        - `descuento_linea` debe estar entre 0 y 100.
        - Define una **restricción de tabla con nombre** que garantice que `descuento_linea <= 50` cuando el estado de la línea sea `Pendiente`.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos**, añadiendo una fila válida y filas que deban rechazarse por una cantidad negativa, un descuento superior al 100 %, un número de línea igual a cero, un estado inexistente, una observación demasiado corta y el incumplimiento de la restricción de tabla.

    6. **Guarda cada fila por separado y descarta los cambios de las filas rechazadas.**

    7. **Reflexiona:** explica por qué puede resultar útil controlar el estado de una línea de compra mediante un tipo enumerado en lugar de un campo de texto libre.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 18: Dominios y tipos para vendedores</span></span> {#ejercicio-18-dominios-y-tipos-para-vendedores}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **VENDEDORES_DEMO** (<u>id_vendedor</u>, nombre, telefono, categoria, salario)

    - PK: (id_vendedor)

    Realiza estos pasos:

    1. **Crea el dominio `dom_telefono_vendedor`**, basado en `VARCHAR(9)`, para admitir únicamente números de teléfono formados por exactamente 9 dígitos.

    2. **Crea el tipo enumerado `tipo_categoria_vendedor`**, con los valores `Junior`, `Senior`, `Supervisor` y `Gerente`.

    3. **Crea la tabla `vendedores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_vendedor` y decláralo como clave primaria. Aplica el dominio a `telefono` y el tipo enumerado a `categoria`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - Reutiliza `dom_importe_positivo` en `salario`.
        - Define una **restricción de tabla con nombre** que asegure que `salario >= 2000` cuando la categoría sea `Gerente`.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos**, añadiendo un vendedor válido y vendedores que deban rechazarse por un teléfono incorrecto, una categoría inexistente, un salario negativo y un salario de gerente inferior al mínimo exigido.

    6. **Guarda cada fila por separado y descarta los cambios de las filas rechazadas.**

    7. **Reflexiona:** explica qué ventajas tiene definir un dominio para teléfonos cuando existen varias tablas que almacenan números telefónicos.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 19: Tipos compuestos para categorías de productos</span></span> {#ejercicio-19-dominios-y-tipos-para-categorias-de-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, combina un dominio, un enumerado y un tipo compuesto en una tabla auxiliar.

    **Modelo relacional**

    **CATEGORIAS_DEMO** (<u>id_categoria</u>, datos)

    - PK: (id_categoria)

    **Tipo compuesto**

    **TIPO_DATOS_CATEGORIA** (descripcion VARCHAR(100), codigo_categoria dom_codigo_categoria, estado tipo_estado_categoria)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_categoria`**, basado en `VARCHAR(5)`, para admitir tres letras mayúsculas seguidas de dos dígitos, como `RPG01` o `ACC15`.

    2. **Crea el tipo enumerado `tipo_estado_categoria`**, con los valores `Activa`, `Inactiva` y `Promocion`.

    3. **Crea el tipo compuesto `tipo_datos_categoria`** con los tres campos indicados. Después crea `categorias_demo` con `id_categoria SERIAL PRIMARY KEY` y una columna `datos` de ese tipo compuesto.

    4. **Define las validaciones en la tabla**, mediante `CHECK` sobre los componentes de `datos`: la descripción debe estar informada y tener al menos 3 caracteres; si el estado es `Promocion`, debe tener al menos 10. Asigna un nombre a la restricción de promoción. No declares restricciones dentro de `CREATE TYPE`.

    5. 🦫 **DBeaver — Añade una categoría válida desde la pestaña Datos** y prueba por separado un código incorrecto, un estado inexistente, una descripción de dos caracteres, una descripción nula y una categoría en promoción con una descripción de menos de diez caracteres.

    6. **Revisa `datos` en el editor de valores.** Comprueba la descripción, el código y el estado de la fila válida. Guarda cada prueba por separado y descarta las filas rechazadas.

    7. **Reflexiona:** explica la diferencia entre el dominio, el enumerado y el compuesto. ¿Por qué las validaciones de la descripción se definen en la tabla y no dentro de `CREATE TYPE`?

    8. **Elimina los objetos auxiliares en orden:** tabla, tipo compuesto, tipo enumerado y dominio. Conserva las tablas definitivas de Juegos.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 20: Tipos compuestos para productos</span></span> {#ejercicio-20-dominios-y-tipos-para-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, combina un dominio, un enumerado y un tipo compuesto en una tabla auxiliar.

    **Modelo relacional**

    **PRODUCTOS_DEMO2** (<u>id_producto</u>, nombre, ficha)

    - PK: (id_producto)

    **Tipo compuesto**

    **TIPO_FICHA_PRODUCTO** (precio dom_importe_positivo, stock INTEGER, nivel_edad dom_nivel_edad, clasificacion tipo_clasificacion_producto)

    Realiza estos pasos:

    1. **Crea el dominio `dom_nivel_edad`**, basado en `dom_entero_positivo`, para admitir únicamente `3`, `7`, `12`, `16` y `18`.

    2. **Crea el enumerado `tipo_clasificacion_producto`**, con los valores `Videojuego`, `Juego de mesa`, `Accesorio` y `Merchandising`.

    3. **Crea el tipo compuesto `tipo_ficha_producto`** con los cuatro campos indicados. Después crea `productos_demo2` con `id_producto SERIAL PRIMARY KEY`, `nombre VARCHAR(200) NOT NULL` y una columna `ficha` de ese tipo compuesto.

    4. **Define las validaciones en la tabla**, mediante `CHECK` sobre los componentes de `ficha`. El stock debe ser no negativo y el precio debe ser de al menos 5 euros cuando la clasificación sea `Merchandising`. Asigna un nombre a esta última restricción.

    5. 🦫 **DBeaver — Añade un producto válido desde la pestaña Datos** y prueba por separado una edad no permitida, una clasificación inexistente, un precio negativo, un stock negativo, un nombre nulo y un producto de `Merchandising` con precio inferior a 5.

    6. **Revisa `ficha` en el editor de valores.** Comprueba el precio, el stock, el nivel de edad y la clasificación de la fila válida. Guarda cada prueba por separado y descarta las filas rechazadas.

    7. **Reflexiona:** explica cuándo puede resultar útil reutilizar una ficha compuesta en varias tablas y qué diferencia hay entre el tipo compuesto y una tabla que almacena filas.

    8. **Elimina los objetos auxiliares en orden:** tabla, tipo compuesto, tipo enumerado y dominio de este ejercicio. Elimina al final `dom_importe_positivo` y `dom_entero_positivo`, una vez eliminados todos los objetos auxiliares que dependen de ellos. Conserva las tablas definitivas de Juegos.

**Antes de continuar:** Elimina únicamente las tablas, los tipos y los dominios de demostración. Conserva las tablas definitivas de Juegos.

