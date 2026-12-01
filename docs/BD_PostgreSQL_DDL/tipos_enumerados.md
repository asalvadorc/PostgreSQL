# Tipos enumerados

Un tipo enumerado limita una columna a una lista de valores permitidos. `CREATE TYPE ... AS ENUM` define esa lista; `ALTER TYPE` permite añadir o renombrar valores, y `DROP TYPE` elimina el tipo cuando ya no se necesita.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> AS <span class="ddl-type">ENUM</span> (<span class="ddl-default">'valor1'</span> [, ...]);</code></td></tr>
    <tr><td><code>ALTER TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> <span class="ddl-option">ADD</span> <span class="ddl-option">VALUE</span> <span class="ddl-default">'nuevo_valor'</span>;</code><br/><br/><br/><code>ALTER TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span></code><br/><code>    <span class="ddl-option">RENAME</span> <span class="ddl-option">VALUE</span> <span class="ddl-default">'valor_existente'</span> <span class="ddl-option">TO</span> <span class="ddl-default">'nuevo_valor'</span>;</code></td></tr>
    <tr><td><code>DROP TYPE [ <span class="ddl-option">IF EXISTS</span> ] [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> [, ...]</code><br/><code>    [ <span class="ddl-option">CASCADE</span> | <span class="ddl-option">RESTRICT</span> ];</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    **<code>CREATE TYPE</code>**

    - <code>AS ENUM</code>: lista de valores permitidos entre comillas simples.

    **<code>ALTER TYPE</code>**

    - <code><span class="ddl-option">ADD</span> <span class="ddl-option">VALUE</span></code>: añade un valor al final de la lista.
    - <code><span class="ddl-option">RENAME</span> <span class="ddl-option">VALUE</span></code>: cambia un valor existente.

    **<code>DROP TYPE</code>**

    - <code><span class="ddl-option">IF EXISTS</span></code>: evita el error si no existe.
    - <code><span class="ddl-option">RESTRICT</span></code>: impide borrar si hay dependencias (por defecto).
    - <code><span class="ddl-option">CASCADE</span></code>: elimina también objetos dependientes.


No existe una operación directa para eliminar un único valor de un ENUM. Aquí utilizaremos los tipos enumerados para limitar los valores admitidos por una columna.

!!! example practica "Pruébalo: Probar un tipo enumerado"

    Crea el tipo y la tabla; revisa los valores permitidos y el valor por defecto antes de ejecutar los borrados.

    ```sql
    CREATE TYPE estado_producto_demo AS ENUM ('Disponible', 'Agotado', 'En espera');
    CREATE TABLE inventario_demo (
        id_producto SERIAL PRIMARY KEY,
        estado estado_producto_demo DEFAULT 'Disponible'
    );
    DROP TABLE inventario_demo;
    DROP TYPE estado_producto_demo;
    ```

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa tras eliminar inventario_demo y su tipo enumerado: las cinco tablas originales se conservan](../img/empresa/07-empresa-completa.png){ width="800" }


<a id="ejercicios-juegos"></a>

## Ejercicios: Combinar dominios, tipos y restricciones

Realiza estos ejercicios de ampliación después de estudiar CREATE TABLE, restricciones, dominios y tipos enumerados. El **ejercicio 14** se realiza en **Empresa**; los **ejercicios 15–20**, en **Juegos**, con tablas auxiliares.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 14: Combinar dominio, tipo y restricciones</span></span> {#ejercicio-14-combinar-dominio-tipo-y-restricciones}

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

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 15: Dominios y tipos para jugadores</span></span> {#ejercicio-15-dominios-y-tipos-para-jugadores}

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


### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 16: Dominios y tipos para compras</span></span> {#ejercicio-16-dominios-y-tipos-para-compras}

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


### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 17: Dominios y tipos para líneas de compra</span></span> {#ejercicio-17-dominios-y-tipos-para-lineas-de-compra}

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


### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 18: Dominios y tipos para vendedores</span></span> {#ejercicio-18-dominios-y-tipos-para-vendedores}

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


### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 19: Dominios y tipos para categorías de productos</span></span> {#ejercicio-19-dominios-y-tipos-para-categorias-de-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **CATEGORIAS_DEMO** (<u>id_categoria</u>, descripcion, codigo_categoria, estado)

    - PK: (id_categoria)

    Realiza estos pasos:

    1. **Crea el dominio `codigo_categoria_demo`**, basado en `VARCHAR(5)`, para admitir únicamente códigos formados por tres letras mayúsculas seguidas de dos dígitos. Ejemplos válidos: `RPG01`, `ACC15` y `TAB99`.

    2. **Crea el tipo enumerado `estado_categoria_demo`**, con los valores `Activa`, `Inactiva` y `Promocion`.

    3. **Crea la tabla `categorias_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_categoria` y decláralo como clave primaria. Aplica el dominio a `codigo_categoria` y el tipo enumerado a `estado`.

    4. **Añade las validaciones:**

        - `descripcion` no puede ser nula.
        - `descripcion` debe tener al menos 3 caracteres.
        - Define una **restricción de tabla con nombre** que garantice que una categoría en estado `Promocion` tenga una descripción de al menos 10 caracteres.

    5. **Comprueba las restricciones** insertando una fila válida y categorías que deban rechazarse por un código incorrecto, un estado inexistente, una descripción demasiado corta y una descripción de categoría en promoción que incumpla la restricción de tabla.

    6. **Ejecuta las inserciones por separado.**

    7. **Reflexiona:** explica qué ventajas tiene utilizar un dominio para los códigos de categoría cuando pueden existir varias tablas que almacenen este tipo de información.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 20: Dominios y tipos para productos</span></span> {#ejercicio-20-dominios-y-tipos-para-productos}

!!! ejercicio "Juegos"

    En la conexión **Juegos**, crea los objetos auxiliares necesarios para definir esta tabla y comprobar sus restricciones. Al terminar, elimina solo esos objetos de demostración.

    **Modelo relacional**

    **PRODUCTOS_DEMO2** (<u>id_producto</u>, nombre, precio, stock, nivel_edad, clasificacion)

    - PK: (id_producto)

    Realiza estos pasos:

    1. **Crea el dominio `nivel_edad_demo`**, basado en `SMALLINT`, para admitir únicamente los valores `3`, `7`, `12`, `16` y `18`.

    2. **Crea el tipo enumerado `clasificacion_producto_demo`**, con los valores `Videojuego`, `Juego de mesa`, `Accesorio` y `Merchandising`.

    3. **Crea la tabla `productos_demo2`** con los campos del modelo. Utiliza `SERIAL` en `id_producto` y decláralo como clave primaria. Aplica el dominio a `nivel_edad` y el tipo enumerado a `clasificacion`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - `precio` debe ser mayor que 0.
        - `stock` debe ser no negativo.
        - Define una **restricción de tabla con nombre** que garantice que los productos clasificados como `Merchandising` tengan un precio mínimo de 5 euros.

    5. **Comprueba las restricciones** insertando un producto válido y productos que deban rechazarse por un nivel de edad no permitido, una clasificación inexistente, un precio negativo y un precio de `Merchandising` inferior al mínimo exigido.

    6. **Ejecuta cada inserción por separado.**

    7. **Reflexiona:** explica cuál es la diferencia entre utilizar un dominio y una restricción `CHECK` sobre una columna para controlar el nivel de edad recomendado.

    8. **Elimina los objetos de demostración:** primero la tabla y después el tipo enumerado y el dominio.


**Antes de continuar:** Elimina únicamente las tablas, los tipos y los dominios de demostración. Conserva las tablas definitivas de Empresa y Juegos.

