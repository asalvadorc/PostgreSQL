<a id="ejercicios-juegos"></a>

# Ejercicios: Dominios y tipos

Realiza estos ejercicios de ampliación después de estudiar CREATE TABLE, restricciones, dominios y tipos enumerados. El **ejercicio 14** se realiza en **Empresa**; los **ejercicios 15–20**, en **Juegos**, con tablas auxiliares.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 14: Combinar dominio, tipo y restricciones</span></span> {#ejercicio-14-combinar-dominio-tipo-y-restricciones}

!!! ejercicio "Empresa"

    En la conexión **Empresa**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **PRODUCTOS_DEMO** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, codigo_barras, estado)

    - PK: (id_producto)

    Realiza estos pasos:

    1. **Crea el dominio `codigo_barras_demo`**, basado en `VARCHAR(13)`, para admitir únicamente textos formados por exactamente 13 dígitos.

    2. **Crea el tipo enumerado `estado_producto_demo`**, con los valores `Disponible`, `Agotado` y `En espera`.

    3. **Crea la tabla `productos_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_producto` y decláralo como clave primaria. Aplica el dominio a `codigo_barras` y el tipo enumerado a `estado`.

    4. **Añade las validaciones**: precio, stock y stock mínimo deben ser no negativos. Define además `stock >= stock_minimo` como **restricción de tabla con nombre**.

    5. **Comprueba las restricciones** insertando una fila válida y varias que deban rechazarse. Ejecuta las inserciones por separado.

    6. **Reflexiona**: explica por qué en un inventario real puede ser útil permitir que el stock esté por debajo del mínimo.

    7. **Elimina los objetos de demostración**: primero la tabla y después el tipo enumerado y el dominio.

    El dominio solo comprueba el formato de 13 dígitos: no verifica el dígito de control del código de barras ni indica el país de fabricación.

Los ejercicios **15–20** continúan la práctica de dominios y tipos en **Juegos**, utilizando únicamente tablas auxiliares. Guarda sus sentencias en `juegos.sql` y conserva las ocho tablas definitivas de la tienda.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 15: Dominios y tipos para jugadores</span></span> {#ejercicio-15-dominios-y-tipos-para-jugadores}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **JUGADORES_DEMO** (<u>id_jugador</u>, nombre, codigo_postal, nivel, fecha_alta)

    - PK: (id_jugador)

    Realiza estos pasos:

    1. **Crea el dominio `codigo_postal_demo`**, basado en `VARCHAR(5)`, para admitir únicamente códigos postales españoles formados por exactamente cinco dígitos.

    2. **Crea el tipo enumerado `nivel_jugador_demo`**, con los valores `Principiante`, `Intermedio` y `Experto`.

    3. **Crea la tabla `jugadores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_jugador` y decláralo como clave primaria. Aplica el dominio a `codigo_postal` y el tipo enumerado a `nivel`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - `fecha_alta` no puede ser posterior a la fecha actual.

    5. **Comprueba las restricciones** insertando una fila válida y, por separado, un jugador con un código postal incorrecto, otro con un nivel inexistente y otro con una fecha futura.

    6. **Ejecuta las inserciones por separado.**

    7. **Reflexiona:** explica por qué el uso de un tipo enumerado puede ser más adecuado que almacenar el nivel como texto libre.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 16: Dominios y tipos para compras</span></span> {#ejercicio-16-dominios-y-tipos-para-compras}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **COMPRAS_DEMO** (<u>id_compra</u>, fecha, importe_total, metodo_pago, referencia_pago)

    - PK: (id_compra)

    Realiza estos pasos:

    1. **Crea el dominio `referencia_pago_demo`**, basado en `VARCHAR(12)`, para admitir únicamente textos que comiencen por las letras `PG` seguidas de exactamente 10 dígitos. Ejemplos válidos: `PG1234567890` y `PG0000000001`.

    2. **Crea el tipo enumerado `metodo_pago_demo`**, con los valores `Tarjeta`, `Efectivo` y `Transferencia`.

    3. **Crea la tabla `compras_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_compra` y decláralo como clave primaria. Aplica el dominio a `referencia_pago` y el tipo enumerado a `metodo_pago`.

    4. **Añade las validaciones:**

        - `importe_total` debe ser mayor que 0.
        - `fecha` no puede ser posterior a la fecha actual.

    5. **Comprueba las restricciones** insertando una fila válida y filas que deban rechazarse por una referencia de pago incorrecta, un método de pago inexistente, un importe negativo y una fecha futura.

    6. **Ejecuta las inserciones por separado.**

    7. **Reflexiona:** explica qué ventajas aporta un dominio frente a repetir la misma restricción `CHECK` en varias tablas.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 17: Dominios y tipos para líneas de compra</span></span> {#ejercicio-17-dominios-y-tipos-para-lineas-de-compra}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **LINEAS_COMPRA_DEMO** (<u>id_compra, num_linea</u>, id_producto, cantidad, precio_unitario, descuento_linea, estado_linea, observacion)

    - PK: (id_compra, num_linea)

    Realiza estos pasos:

    1. **Crea el dominio `observacion_linea_demo`**, basado en `VARCHAR(100)`, para admitir únicamente textos de entre 10 y 100 caracteres.

    2. **Crea el tipo enumerado `estado_linea_demo`**, con los valores `Pendiente`, `Preparada`, `Entregada` y `Cancelada`.

    3. **Crea la tabla `lineas_compra_demo`** con los campos del modelo y su clave primaria compuesta. Utiliza el dominio en `observacion` y el tipo enumerado en `estado_linea`.

    4. **Añade las validaciones:**

        - `cantidad` debe ser mayor que 0.
        - `precio_unitario` debe ser mayor que 0.
        - `descuento_linea` debe estar entre 0 y 100.
        - Define una **restricción de tabla con nombre** que garantice que `descuento_linea <= 50` cuando el estado de la línea sea `Pendiente`.

    5. **Comprueba las restricciones** insertando una fila válida y filas que deban rechazarse por una cantidad negativa, un descuento superior al 100 %, un estado inexistente, una observación demasiado corta y el incumplimiento de la restricción de tabla.

    6. **Ejecuta cada inserción por separado.**

    7. **Reflexiona:** explica por qué puede resultar útil controlar el estado de una línea de compra mediante un tipo enumerado en lugar de un campo de texto libre.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 18: Dominios y tipos para vendedores</span></span> {#ejercicio-18-dominios-y-tipos-para-vendedores}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **VENDEDORES_DEMO** (<u>id_vendedor</u>, nombre, telefono, categoria, salario)

    - PK: (id_vendedor)

    Realiza estos pasos:

    1. **Crea el dominio `telefono_vendedor_demo`**, basado en `VARCHAR(9)`, para admitir únicamente números de teléfono formados por exactamente 9 dígitos.

    2. **Crea el tipo enumerado `categoria_vendedor_demo`**, con los valores `Junior`, `Senior`, `Supervisor` y `Gerente`.

    3. **Crea la tabla `vendedores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_vendedor` y decláralo como clave primaria. Aplica el dominio a `telefono` y el tipo enumerado a `categoria`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - `salario` debe ser mayor que 0.
        - Define una **restricción de tabla con nombre** que asegure que `salario >= 2000` cuando la categoría sea `Gerente`.

    5. **Comprueba las restricciones** insertando un vendedor válido y vendedores que deban rechazarse por un teléfono incorrecto, una categoría inexistente, un salario negativo y un salario de gerente inferior al mínimo exigido.

    6. **Ejecuta cada inserción por separado.**

    7. **Reflexiona:** explica qué ventajas tiene definir un dominio para teléfonos cuando existen varias tablas que almacenan números telefónicos.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 19: Tipos compuestos para categorías de productos</span></span> {#ejercicio-19-dominios-y-tipos-para-categorias-de-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, combina un dominio, un enumerado y un tipo compuesto en una tabla auxiliar.

    **Modelo relacional**

    **CATEGORIAS_DEMO** (<u>id_categoria</u>, datos)

    - PK: (id_categoria)

    **Tipo compuesto**

    **DATOS_CATEGORIA_DEMO** (descripcion VARCHAR(100), codigo_categoria codigo_categoria_demo, estado estado_categoria_demo)

    Realiza estos pasos:

    1. **Crea el dominio `codigo_categoria_demo`**, basado en `VARCHAR(5)`, para admitir tres letras mayúsculas seguidas de dos dígitos, como `RPG01` o `ACC15`.

    2. **Crea el tipo enumerado `estado_categoria_demo`**, con los valores `Activa`, `Inactiva` y `Promocion`.

    3. **Crea el tipo compuesto `datos_categoria_demo`** con los tres campos indicados. Después crea `categorias_demo` con `id_categoria SERIAL PRIMARY KEY` y una columna `datos` de ese tipo compuesto.

    4. **Define las validaciones en la tabla**, mediante `CHECK` sobre los componentes de `datos`: la descripción debe estar informada y tener al menos 3 caracteres; si el estado es `Promocion`, debe tener al menos 10. Asigna un nombre a la restricción de promoción. No declares restricciones dentro de `CREATE TYPE`.

    5. **Inserta una categoría válida con `ROW(...)`** y prueba por separado un código incorrecto, un estado inexistente, una descripción de dos caracteres, una descripción nula y una categoría en promoción con una descripción de menos de diez caracteres.

    6. **Consulta los componentes por separado**, utilizando `(datos).descripcion`, `(datos).codigo_categoria` y `(datos).estado`. Ejecuta cada inserción incorrecta por separado.

    7. **Reflexiona:** explica la diferencia entre el dominio, el enumerado y el compuesto. ¿Por qué las validaciones de la descripción se definen en la tabla y no dentro de `CREATE TYPE`?

    8. **Elimina los objetos auxiliares en orden:** tabla, tipo compuesto, tipo enumerado y dominio. Conserva las tablas definitivas de Juegos.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 20: Tipos compuestos para productos</span></span> {#ejercicio-20-dominios-y-tipos-para-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, combina un dominio, un enumerado y un tipo compuesto en una tabla auxiliar.

    **Modelo relacional**

    **PRODUCTOS_DEMO2** (<u>id_producto</u>, nombre, ficha)

    - PK: (id_producto)

    **Tipo compuesto**

    **FICHA_PRODUCTO_DEMO** (precio NUMERIC(10,2), stock INTEGER, nivel_edad nivel_edad_demo, clasificacion clasificacion_producto_demo)

    Realiza estos pasos:

    1. **Crea el dominio `nivel_edad_demo`**, basado en `SMALLINT`, para admitir únicamente `3`, `7`, `12`, `16` y `18`.

    2. **Crea el enumerado `clasificacion_producto_demo`**, con los valores `Videojuego`, `Juego de mesa`, `Accesorio` y `Merchandising`.

    3. **Crea el tipo compuesto `ficha_producto_demo`** con los cuatro campos indicados. Después crea `productos_demo2` con `id_producto SERIAL PRIMARY KEY`, `nombre VARCHAR(200) NOT NULL` y una columna `ficha` de ese tipo compuesto.

    4. **Define las validaciones en la tabla**, mediante `CHECK` sobre los componentes de `ficha`: precio mayor que cero, stock no negativo y precio mínimo de 5 euros cuando la clasificación sea `Merchandising`. Asigna un nombre a esta última restricción.

    5. **Inserta un producto válido con `ROW(...)`** y prueba por separado una edad no permitida, una clasificación inexistente, un precio negativo, un stock negativo, un nombre nulo y un producto de `Merchandising` con precio inferior a 5.

    6. **Consulta los componentes de `ficha` por separado** mediante `(ficha).precio`, `(ficha).stock`, `(ficha).nivel_edad` y `(ficha).clasificacion`. Ejecuta cada inserción incorrecta por separado.

    7. **Reflexiona:** explica cuándo puede resultar útil reutilizar una ficha compuesta en varias tablas y qué diferencia hay entre el tipo compuesto y una tabla que almacena filas.

    8. **Elimina los objetos auxiliares en orden:** tabla, tipo compuesto, tipo enumerado y dominio. Conserva las tablas definitivas de Juegos.

**Antes de continuar:** Elimina únicamente las tablas, los tipos y los dominios de demostración. Conserva las tablas definitivas de Empresa y Juegos.

