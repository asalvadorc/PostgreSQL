# Enunciados de todos los ejercicios

Aquí tienes reunidos los ejercicios de DDL, en el mismo orden y con la misma numeración que en los apartados del tema. No es una práctica adicional: son los mismos ejercicios.

Consulta [La restricción CHECK](check.md) para revisar las condiciones de validación utilizadas en los ejercicios.

Realiza los ejercicios **0–20 en `juegos`**. Los ejercicios 14–20 utilizan tablas auxiliares que puedes eliminar al terminar. Conserva las tablas de Juegos para la carga de datos de DML.


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 0: Preparar Juegos y su conexión</span></span> {#ejercicio-0-preparar-juegos-y-su-conexion}

!!! ejercicio "Juegos"

    1. Desde la conexión a **postgres**, abre **Editor SQL → Nuevo script SQL** y ejecuta:

        ```sql
        CREATE DATABASE juegos;
        ```

    2. Actualiza **Bases de datos / Databases** y comprueba que aparece `juegos`. También puedes crearla en modo gráfico, como explicamos al [crear empresa](crear_bases_datos.md#crear-la-base-de-datos-empresa): elige una de las dos opciones, no ambas.
    3. Crea una **nueva conexión PostgreSQL** siguiendo los [mismos pasos de la conexión a empresa](crear_bases_datos.md#crear-la-conexion-a-empresa). Mantén `localhost`, puerto `5433`, usuario y contraseña `alumno`, pero escribe **juegos** en el campo **Base de datos**. Guarda la conexión como **Juegos**.
    4. Abre un editor SQL desde esta nueva conexión y comprueba:

        ```sql
        SELECT current_database();
        ```

        El resultado debe ser **juegos**.

[Ver en el tema](ejercicios_bases_datos.md#ejercicio-0-preparar-juegos-y-su-conexion)


??? info "Referencia general de campos y tipos de Juegos"

    | Tabla | Campos y tipos |
    | --- | --- |
    | categorias | id_categoria SERIAL, descripcion VARCHAR(100). |
    | productos | id_producto SERIAL, nombre VARCHAR(200), precio DECIMAL(10,2), stock INTEGER, stock_minimo INTEGER, id_categoria INTEGER. |
    | provincias | id_provincia SERIAL, nombre VARCHAR(100). |
    | ciudades | id_ciudad SERIAL, nombre VARCHAR(100), id_provincia INTEGER. |
    | vendedores | id_vendedor SERIAL, nombre VARCHAR(150), direccion VARCHAR(200), codigo_postal VARCHAR(10), id_ciudad INTEGER, id_jefe INTEGER. |
    | jugadores | id_jugador SERIAL, nombre VARCHAR(150), direccion VARCHAR(200), codigo_postal VARCHAR(10), id_ciudad INTEGER. |
    | compras | id_compra SERIAL, fecha DATE, id_jugador INTEGER, id_vendedor INTEGER, iva DECIMAL(5,2), descuento DECIMAL(5,2). |
    | lineas_compra | id_compra INTEGER, num_linea INTEGER, id_producto INTEGER, cantidad INTEGER, precio_unitario DECIMAL(10,2), descuento_linea DECIMAL(5,2). |

    Recuerda:

    - `SERIAL` genera códigos, pero no añade una PK por sí solo. Para las claves ajenas utiliza `INTEGER`.
    - La PK de `lineas_compra` será `(id_compra, num_linea)`; no añadas otro código autonumérico.
    - `vendedores.id_jefe` puede ser nulo y referencia a la propia tabla. Añadirás esa FK en el ejercicio 12.
    - La FK de las líneas hacia las compras llevará `ON DELETE CASCADE`; las demás referencias conservarán `NO ACTION`, como indica el ejercicio 13.
    - Después de cada ejercicio, actualiza el navegador de DBeaver y revisa las columnas y restricciones que hayas añadido.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 1: Crear categorias</span></span> {#ejercicio-1-crear-categorias}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, escribe y ejecuta una sentencia `CREATE TABLE` para crear `categorias`, donde se guardarán las categorías que clasifican los productos de la tienda.

    !!! modelo "Modelo relacional"

        **CATEGORIAS** (<u>id_categoria</u>, descripcion)

        - PK: (id_categoria)

    Define las columnas con los tipos indicados en la tabla siguiente. `SERIAL` generará automáticamente los códigos de `id_categoria`.

    Aunque el modelo indica una clave primaria, **no la declares todavía ni añadas otras restricciones explícitas**. En este ejercicio practicaremos la definición de columnas y tipos; incorporaremos la PK en el ejercicio 11.

    **Campos de `categorias`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_categoria` | `SERIAL` |
    | `descripcion` | `VARCHAR(100)` |


[Ver en el tema](ejercicios_create_table.md#ejercicio-1-crear-categorias)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 2: Crear productos</span></span> {#ejercicio-2-crear-productos}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `productos` para guardar los artículos que vende la tienda. Utiliza los campos y tipos de la tabla siguiente.

    !!! modelo "Modelo relacional"

        **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)

        - PK: (id_producto)
        - FK: id_categoria → CATEGORIAS(id_categoria)

    El modelo muestra las claves que tendrá la tabla al completar los ejercicios. **Por ahora no declares la PK ni la FK, ni añadas otras restricciones de validación**. `SERIAL` generará los códigos de `id_producto`; las claves se añadirán en el ejercicio 12.

    **Campos de `productos`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_producto` | `SERIAL` |
    | `nombre` | `VARCHAR(200)` |
    | `precio` | `DECIMAL(10,2)` |
    | `stock` | `INTEGER` |
    | `stock_minimo` | `INTEGER` |
    | `id_categoria` | `INTEGER` |

[Ver en el tema](ejercicios_create_table.md#ejercicio-2-crear-productos)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 3: Crear provincias</span></span> {#ejercicio-3-crear-provincias}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `provincias` para registrar las provincias de las ciudades. Utiliza los campos y tipos de la tabla siguiente y define `id_provincia` como clave primaria.

    !!! modelo "Modelo relacional"

        **PROVINCIAS** (<u>id_provincia</u>, nombre)

        - PK: (id_provincia)

    **Campos de `provincias`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_provincia` | `SERIAL` |
    | `nombre` | `VARCHAR(100)` |

[Ver en el tema](ejercicios_restricciones.md#ejercicio-3-crear-provincias)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 4: Crear ciudades</span></span> {#ejercicio-4-crear-ciudades}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `ciudades` para registrar las ciudades y la provincia a la que pertenece cada una. Define su clave primaria y la clave ajena hacia `provincias`, que ya debe existir.

    !!! modelo "Modelo relacional"

        **CIUDADES** (<u>id_ciudad</u>, nombre, <mark>id_provincia</mark>)

        - PK: (id_ciudad)
        - FK: id_provincia → PROVINCIAS(id_provincia)

    **Campos de `ciudades`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_ciudad` | `SERIAL` |
    | `nombre` | `VARCHAR(100)` |
    | `id_provincia` | `INTEGER` |

[Ver en el tema](ejercicios_restricciones.md#ejercicio-4-crear-ciudades)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 5: Crear vendedores</span></span> {#ejercicio-5-crear-vendedores}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `vendedores` para guardar los datos de los vendedores y la ciudad a la que están asociados. Define la clave primaria y la clave ajena hacia `ciudades`.

    !!! modelo "Modelo relacional"

        **VENDEDORES** (<u>id_vendedor</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>, <mark>id_jefe</mark>)

        - PK: (id_vendedor)
        - FK: id_ciudad → CIUDADES(id_ciudad)
        - FK: id_jefe → VENDEDORES(id_vendedor)

    El modelo incluye la relación reflexiva con el jefe. Añade la columna `id_jefe`, pero **deja pendiente su FK hasta el ejercicio 12**. Por ahora solo debes crear la FK de `id_ciudad`.

    **Campos de `vendedores`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_vendedor` | `SERIAL` |
    | `nombre` | `VARCHAR(150)` |
    | `direccion` | `VARCHAR(200)` |
    | `codigo_postal` | `VARCHAR(10)` |
    | `id_ciudad` | `INTEGER` |
    | `id_jefe` | `INTEGER` |

[Ver en el tema](ejercicios_restricciones.md#ejercicio-5-crear-vendedores)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 6: Crear jugadores</span></span> {#ejercicio-6-crear-jugadores}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `jugadores` para guardar los datos de los clientes de la tienda. Define la clave primaria y la clave ajena hacia `ciudades`, siguiendo el modelo y los tipos indicados.

    !!! modelo "Modelo relacional"

        **JUGADORES** (<u>id_jugador</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>)

        - PK: (id_jugador)
        - FK: id_ciudad → CIUDADES(id_ciudad)

    **Campos de `jugadores`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_jugador` | `SERIAL` |
    | `nombre` | `VARCHAR(150)` |
    | `direccion` | `VARCHAR(200)` |
    | `codigo_postal` | `VARCHAR(10)` |
    | `id_ciudad` | `INTEGER` |

[Ver en el tema](ejercicios_restricciones.md#ejercicio-6-crear-jugadores)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 7: Crear compras</span></span> {#ejercicio-7-crear-compras}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `compras` para registrar la fecha, el jugador que compra y el vendedor que lo atiende, junto con el IVA y el descuento. Define la clave primaria y las dos claves ajenas del modelo.

    !!! modelo "Modelo relacional"

        **COMPRAS** (<u>id_compra</u>, fecha, <mark>id_jugador</mark>, <mark>id_vendedor</mark>, iva, descuento)

        - PK: (id_compra)
        - FK: id_jugador → JUGADORES(id_jugador) <span class="tag-no-nulo">[no nulo]</span>
        - FK: id_vendedor → VENDEDORES(id_vendedor) <span class="tag-no-nulo">[no nulo]</span>

    Define `id_jugador` e `id_vendedor` como **NOT NULL**: toda compra debe estar asociada a un jugador y a un vendedor existentes.

    **Campos de `compras`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_compra` | `SERIAL` |
    | `fecha` | `DATE` |
    | `id_jugador` | `INTEGER` |
    | `id_vendedor` | `INTEGER` |
    | `iva` | `DECIMAL(5,2)` |
    | `descuento` | `DECIMAL(5,2)` |

[Ver en el tema](ejercicios_restricciones.md#ejercicio-7-crear-compras)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 8: Crear lineas_compra</span></span> {#ejercicio-8-crear-lineas_compra}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, crea `lineas_compra` para detallar los productos de cada compra, sus cantidades, precios y descuentos. Una compra puede tener varias líneas, identificadas por su número dentro de esa compra.

    !!! modelo "Modelo relacional"

        **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

        - PK: (id_compra, num_linea)
        - FK: id_compra → COMPRAS(id_compra)
        - FK: id_producto → PRODUCTOS(id_producto) <span class="tag-no-nulo">[no nulo]</span>

    Declara la PK compuesta `(id_compra, num_linea)` como **restricción de tabla** y exige un valor en `id_producto`. El modelo muestra también las dos FK, pero **no las añadas todavía**: las incorporaremos en el ejercicio 13. No añadas otro código autonumérico.

    **Campos de `lineas_compra`**

    | Campo | Tipo de dato |
    | --- | --- |
    | `id_compra` | `INTEGER` |
    | `num_linea` | `INTEGER` |
    | `id_producto` | `INTEGER` |
    | `cantidad` | `INTEGER` |
    | `precio_unitario` | `DECIMAL(10,2)` |
    | `descuento_linea` | `DECIMAL(5,2)` |

    **Resultado esperado en DBeaver al finalizar el ejercicio 8**

    ![Diagrama de Juegos con las ocho tablas y las cinco relaciones definidas hasta el ejercicio 8](juegos-diagrama-ejercicio-8.png)


[Ver en el tema](ejercicios_restricciones.md#ejercicio-8-crear-lineas_compra)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 9: Añadir alias</span></span> {#ejercicio-9-anadir-alias}

!!! ejercicio "Juegos"

    Añade a `vendedores` una columna `alias VARCHAR(40) NOT NULL UNIQUE`. La tabla todavía está vacía; explica qué habría que preparar si ya tuviera filas.

[Ver en el tema](ejercicios_alter_table.md#ejercicio-9-anadir-alias)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 10: Eliminar alias</span></span> {#ejercicio-10-eliminar-alias}

!!! ejercicio "Juegos"

    Elimina la columna `alias`.

[Ver en el tema](ejercicios_alter_table.md#ejercicio-10-eliminar-alias)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 11: Añadir la PK de categorias</span></span> {#ejercicio-11-anadir-la-pk-de-categorias}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, utiliza `ALTER TABLE` para añadir a `categorias` la clave primaria que dejamos pendiente en el ejercicio 1. No vuelvas a crear la tabla.

    !!! modelo "Modelo relacional que debe quedar"

        **CATEGORIAS** (<u>id_categoria</u>, descripcion)

        - PK: (id_categoria)

[Ver en el tema](ejercicios_alter_table.md#ejercicio-11-anadir-la-pk-de-categorias)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 12: Completar productos y la relación reflexiva</span></span> {#ejercicio-12-completar-productos-y-la-relacion-reflexiva}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, completa con `ALTER TABLE` las claves pendientes de `productos` y la relación reflexiva de `vendedores`. Conserva sus columnas y las restricciones que ya tienen.

    !!! modelo "Modelos relacionales que deben quedar"

        **PRODUCTOS** (<u>id_producto</u>, nombre, precio, stock, stock_minimo, <mark>id_categoria</mark>)

        - PK: (id_producto)
        - FK: id_categoria → CATEGORIAS(id_categoria)

        **VENDEDORES** (<u>id_vendedor</u>, nombre, direccion, codigo_postal, <mark>id_ciudad</mark>, <mark>id_jefe</mark>)

        - PK: (id_vendedor)
        - FK: id_ciudad → CIUDADES(id_ciudad)
        - FK: id_jefe → VENDEDORES(id_vendedor)

    Añade la PK de `productos` y su FK hacia `categorias`. En `vendedores`, añade únicamente la FK de `id_jefe` hacia `id_vendedor`; la PK y la FK de `id_ciudad` ya existen. `id_jefe` debe admitir nulos para los vendedores sin jefe.

[Ver en el tema](ejercicios_alter_table.md#ejercicio-12-completar-productos-y-la-relacion-reflexiva)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 13: Añadir las FK de lineas_compra</span></span> {#ejercicio-13-anadir-las-fk-de-lineas_compra}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, utiliza `ALTER TABLE` para completar las dos claves ajenas de `lineas_compra`, pendientes desde el ejercicio 8. Conserva la PK compuesta y la obligatoriedad de `id_producto`.

    !!! modelo "Modelo relacional que debe quedar"

        **LINEAS_COMPRA** (<u><mark>id_compra</mark>, num_linea</u>, <mark>id_producto</mark>, cantidad, precio_unitario, descuento_linea)

        - PK: (id_compra, num_linea)
        - FK: id_compra → COMPRAS(id_compra)
        - FK: id_producto → PRODUCTOS(id_producto) <span class="tag-no-nulo">[no nulo]</span>

    Define la FK hacia `compras` con **ON DELETE CASCADE**, para que al borrar una compra se borren sus líneas. La FK hacia `productos` debe usar **ON DELETE NO ACTION**. Al terminar, comprueba que Juegos tiene ocho PK y nueve FK.

    **Resultado esperado en DBeaver al finalizar el ejercicio 13**

    ![Diagrama de Juegos con las ocho tablas y las nueve claves ajenas](juegos-diagrama-ejercicio-13.png)

[Ver en el tema](ejercicios_alter_table.md#ejercicio-13-anadir-las-fk-de-lineas_compra)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 14: Combinar dominio, tipo y restricciones</span></span> {#ejercicio-14-combinar-dominio-tipo-y-restricciones}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `productos_demo` para registrar los productos de la tienda y controlar sus existencias. Definirás el formato del código de barras, los estados posibles y las reglas de stock. También crearás dos dominios para reutilizar en los ejercicios siguientes.

    !!! modelo "Modelo relacional"

        **PRODUCTOS_DEMO** (<u>id_producto</u> SERIAL, nombre VARCHAR(200), precio dom_importe_positivo, stock INTEGER, stock_minimo INTEGER, codigo_barras dom_codigo_barras, estado tipo_estado_producto)

        - PK: (id_producto)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_barras`**, basado en `VARCHAR(13)`, para admitir únicamente textos formados por exactamente 13 dígitos.

        💡 **Pista**. `VARCHAR(13)` limita la longitud máxima, pero también admite letras y textos más cortos. En el `CHECK` del dominio, utiliza `VALUE ~ 'patrón'`. Consulta [Patrones y expresiones regulares](check.md#patrones-y-expresiones-regulares) para ver cómo representar un dígito y exigir exactamente 13 repeticiones.

    2. **Crea el tipo enumerado `tipo_estado_producto`**, con los valores `Disponible`, `Agotado` y `En espera`.

    3. **Crea los dominios reutilizables:**

        - Define `dom_importe_positivo` sobre `NUMERIC(10,2)` y aplícalo a `precio`.
        - Define `dom_entero_positivo` sobre `INTEGER`.
        - Añade a ambos un `CHECK` que exija un valor mayor que cero y consérvalos para los ejercicios siguientes.

    4. **Crea la tabla `productos_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_producto` y decláralo como clave primaria. Aplica el dominio de código de barras a `codigo_barras` y el tipo enumerado a `estado`.

    5. **Añade las validaciones de stock:**

        - El stock y el stock mínimo deben ser no negativos.
        - Define `stock >= stock_minimo` como **restricción de tabla con nombre**.

    6. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `nombre` → `Mando`
        - `precio` → `29.90`
        - `stock` → `12`
        - `stock_minimo` → `5`
        - `codigo_barras` → `0123456789012`
        - `estado` → `Disponible`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba un código de barras con solo 12 dígitos.
        - Prueba un precio igual a cero.
        - Prueba un stock mínimo negativo.
        - Reduce el stock a `4` y mantén el mínimo en `5`.

    7. **Reflexiona**: explica por qué en un inventario real puede ser útil permitir que el stock esté por debajo del mínimo.

        ??? success "Ver solución"

            El stock mínimo puede servir como aviso para reponer el producto. Si quedan 6 unidades y se venden 2, el stock real pasa a 4. Con un mínimo de 5, la restricción del ejercicio impediría registrar la salida. En ese caso convendría permitirla y avisar de que hay que reponer el producto.

    8. **Opcional.** Elimina la tabla, el enumerado y el dominio del código de barras. Conserva `dom_importe_positivo` y `dom_entero_positivo` hasta el final del ejercicio 20.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-14-combinar-dominio-tipo-y-restricciones)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 15: Dominios y tipos para jugadores</span></span> {#ejercicio-15-dominios-y-tipos-para-jugadores}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `jugadores_demo` para registrar el nombre, el código postal, el nivel y la fecha de alta de cada jugador. Utilizarás un dominio para el código postal y un enumerado para el nivel. Comprobarás que la fecha de alta no sea futura.

    !!! modelo "Modelo relacional"

        **JUGADORES_DEMO** (<u>id_jugador</u> SERIAL, nombre VARCHAR(150) NOT NULL, codigo_postal dom_codigo_postal, nivel tipo_nivel_jugador, fecha_alta DATE)

        - PK: (id_jugador)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_postal`**, basado en `VARCHAR(5)`, para admitir únicamente códigos postales españoles formados por exactamente cinco dígitos.

    2. **Crea el tipo enumerado `tipo_nivel_jugador`**, con los valores `Principiante`, `Intermedio` y `Experto`.

    3. **Crea la tabla `jugadores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_jugador` y decláralo como clave primaria. Aplica el dominio a `codigo_postal` y el tipo enumerado a `nivel`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - `fecha_alta` no puede ser posterior a la fecha actual.

    💡 **Pista:** `CURRENT_DATE` devuelve la fecha actual; se escribe con guion bajo, sin paréntesis y sin comillas. Para introducir una fecha, utiliza el formato `AAAA-MM-DD`, por ejemplo `2026-01-15`. En una sentencia SQL, una fecha literal se escribe entre comillas simples (`'2026-01-15'`); en el editor de datos de DBeaver, utiliza el selector de fecha o escribe el valor sin las comillas SQL.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `nombre` → `Ana`
        - `codigo_postal` → `46001`
        - `nivel` → `Intermedio`
        - `fecha_alta` → la fecha de hoy

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba un código postal incorrecto.
        - Prueba un nivel inexistente.
        - Prueba una fecha futura.

    6. **Actualiza la pestaña Datos** y comprueba que la fila conserva los valores del ejemplo.

    7. **Reflexiona:** explica por qué el uso de un tipo enumerado puede ser más adecuado que almacenar el nivel como texto libre.

        ??? success "Ver solución"

            El enumerado limita el nivel a los valores previstos. Así se evita que unos jugadores figuren como `Principiante` y otros como `principiante` o `Principiantes`. Al contar los jugadores de cada nivel, todos los principiantes quedan en el mismo grupo.

    8. **Opcional.** Elimina primero la tabla y después el tipo enumerado y el dominio.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-15-dominios-y-tipos-para-jugadores)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 16: Dominios y tipos para compras</span></span> {#ejercicio-16-dominios-y-tipos-para-compras}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `compras_demo` para registrar la fecha, el importe y los datos de pago de cada compra. Reutilizarás el dominio de importes positivos y definirás los métodos de pago admitidos y el formato de la referencia.

    !!! modelo "Modelo relacional"

        **COMPRAS_DEMO** (<u>id_compra</u> SERIAL, fecha DATE, importe_total dom_importe_positivo, metodo_pago tipo_metodo_pago, referencia_pago dom_referencia_pago)

        - PK: (id_compra)

    Realiza estos pasos:

    1. **Crea el dominio `dom_referencia_pago`**, basado en `VARCHAR(12)`, para admitir únicamente textos que comiencen por las letras `PG` seguidas de exactamente 10 dígitos. Ejemplos válidos: `PG1234567890` y `PG0000000001`.

    2. **Crea el tipo enumerado `tipo_metodo_pago`**, con los valores `Tarjeta`, `Efectivo` y `Transferencia`.

    3. **Crea la tabla `compras_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_compra` y decláralo como clave primaria. Aplica el dominio a `referencia_pago` y el tipo enumerado a `metodo_pago`.

    4. **Añade las validaciones:**

        - Reutiliza `dom_importe_positivo`, creado en el ejercicio 14, en `importe_total`.
        - `fecha` no puede ser posterior a la fecha actual.

    💡 **Pista:** `CURRENT_DATE` devuelve la fecha actual; se escribe con guion bajo, sin paréntesis y sin comillas. Para introducir una fecha, utiliza el formato `AAAA-MM-DD`, por ejemplo `2026-01-15`. En una sentencia SQL, una fecha literal se escribe entre comillas simples (`'2026-01-15'`); en el editor de datos de DBeaver, utiliza el selector de fecha o escribe el valor sin las comillas SQL.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `fecha` → la fecha de hoy
        - `importe_total` → `59.90`
        - `metodo_pago` → `Tarjeta`
        - `referencia_pago` → `PG1234567890`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba una referencia de pago incorrecta.
        - Prueba un método de pago inexistente.
        - Prueba un importe negativo.
        - Prueba una fecha futura.

    6. **Actualiza la pestaña Datos** y comprueba que la fila conserva los valores del ejemplo.

    7. **Reflexiona:** explica qué ventajas aporta un dominio frente a repetir la misma restricción `CHECK` en varias tablas.

        ??? success "Ver solución"

            El dominio reúne el tipo de dato y la regla de validación en una única definición. Si varias tablas utilizan `dom_importe_positivo`, todas exigen importes mayores que cero. Si cambia la regla, se modifica en el dominio y se evita que unas tablas apliquen criterios distintos de otras.

    8. **Opcional.** Elimina primero la tabla y después el tipo enumerado y el dominio.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-16-dominios-y-tipos-para-compras)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 17: Dominios y tipos para líneas de compra</span></span> {#ejercicio-17-dominios-y-tipos-para-lineas-de-compra}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `lineas_compra_demo` para registrar los productos de cada compra. Identificarás cada línea mediante el código de compra y el número de línea. Reutilizarás los dominios de valores positivos y limitarás el descuento según el estado de la línea.

    !!! modelo "Modelo relacional"

        **LINEAS_COMPRA_DEMO** (<u>id_compra</u> dom_entero_positivo, <u>num_linea</u> dom_entero_positivo, id_producto dom_entero_positivo, cantidad dom_entero_positivo, precio_unitario dom_importe_positivo, descuento_linea NUMERIC(5,2), estado_linea tipo_estado_linea, observacion dom_observacion_linea)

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

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo.

        - `id_compra` → `1`
        - `num_linea` → `1`
        - `id_producto` → `10`
        - `cantidad` → `2`
        - `precio_unitario` → `29.90`
        - `descuento_linea` → `20`
        - `estado_linea` → `Pendiente`
        - `observacion` → `Preparar el pedido`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba una cantidad negativa.
        - Prueba un descuento superior al 100 %.
        - Prueba un número de línea igual a cero.
        - Prueba un estado inexistente.
        - Prueba una observación demasiado corta.
        - Prueba un valor que incumpla la restricción de tabla.

    6. **Actualiza la pestaña Datos** y comprueba que la fila conserva los valores del ejemplo.

    7. **Reflexiona:** explica por qué puede resultar útil controlar el estado de una línea de compra mediante un tipo enumerado en lugar de un campo de texto libre.

        ??? success "Ver solución"

            El enumerado garantiza que todas las líneas utilicen los mismos nombres de estado. Por ejemplo, si se admitiera `Pte.` como alternativa a `Pendiente`, la regla que limita el descuento al 50 % para las líneas pendientes podría dejar de aplicarse a esas filas.

    8. **Opcional.** Elimina primero la tabla y después el tipo enumerado y el dominio.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-17-dominios-y-tipos-para-lineas-de-compra)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 18: Dominios y tipos para vendedores</span></span> {#ejercicio-18-dominios-y-tipos-para-vendedores}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `vendedores_demo` para registrar el nombre, el teléfono, la categoría y el salario de cada vendedor. Definirás el formato del teléfono y las categorías admitidas. También comprobarás que el salario de los gerentes alcance el mínimo exigido.

    !!! modelo "Modelo relacional"

        **VENDEDORES_DEMO** (<u>id_vendedor</u> SERIAL, nombre VARCHAR(150) NOT NULL, telefono dom_telefono_vendedor, categoria tipo_categoria_vendedor, salario dom_importe_positivo)

        - PK: (id_vendedor)

    Realiza estos pasos:

    1. **Crea el dominio `dom_telefono_vendedor`**, basado en `VARCHAR(9)`, para admitir únicamente números de teléfono formados por exactamente 9 dígitos.

    2. **Crea el tipo enumerado `tipo_categoria_vendedor`**, con los valores `Junior`, `Senior`, `Supervisor` y `Gerente`.

    3. **Crea la tabla `vendedores_demo`** con los campos del modelo. Utiliza `SERIAL` en `id_vendedor` y decláralo como clave primaria. Aplica el dominio a `telefono` y el tipo enumerado a `categoria`.

    4. **Añade las validaciones:**

        - `nombre` no puede ser nulo.
        - Reutiliza `dom_importe_positivo` en `salario`.
        - Define una **restricción de tabla con nombre** que asegure que `salario >= 2000` cuando la categoría sea `Gerente`.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `nombre` → `Marta`
        - `telefono` → `612345678`
        - `categoria` → `Gerente`
        - `salario` → `2400`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba un teléfono incorrecto.
        - Prueba una categoría inexistente.
        - Prueba un salario negativo.
        - Prueba un salario de gerente inferior al mínimo exigido.

    6. **Actualiza la pestaña Datos** y comprueba que la fila conserva los valores del ejemplo.

    7. **Reflexiona:** explica qué ventajas tiene definir un dominio para teléfonos cuando existen varias tablas que almacenan números telefónicos.

        ??? success "Ver solución"

            Un dominio común permite exigir el mismo formato en todas las tablas. Por ejemplo, tanto los teléfonos de vendedores como los de jugadores podrían tener exactamente nueve dígitos. Al almacenarlos como texto se conservan los ceros iniciales.

    8. **Opcional.** Elimina primero la tabla y después el tipo enumerado y el dominio.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-18-dominios-y-tipos-para-vendedores)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 19: Tipos compuestos para categorías de productos</span></span> {#ejercicio-19-dominios-y-tipos-para-categorias-de-productos}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `categorias_demo` para guardar el identificador y los datos de cada categoría de productos. La columna `datos` será de tipo compuesto y agrupará la descripción, el código y el estado de la categoría. Utilizarás un dominio para el código y un tipo enumerado para el estado. Después, definirás las restricciones de la descripción y las comprobarás en DBeaver.

    !!! modelo "Modelo relacional"

        **CATEGORIAS_DEMO** (<u>id_categoria</u> SERIAL, datos tipo_datos_categoria)

        - PK: (id_categoria)

    **Tipo compuesto**

    **TIPO_DATOS_CATEGORIA** (descripcion VARCHAR(100), codigo_categoria dom_codigo_categoria, estado tipo_estado_categoria)

    Realiza estos pasos:

    1. **Crea el dominio `dom_codigo_categoria`**, basado en `VARCHAR(5)`, para admitir tres letras mayúsculas seguidas de dos dígitos, como `RPG01` o `ACC15`.

    2. **Crea el tipo enumerado `tipo_estado_categoria`**, con los valores `Activa`, `Inactiva` y `Promocion`.

    3. **Crea el tipo compuesto y la tabla:**

        - Crea `tipo_datos_categoria` con los tres campos indicados.
        - Crea `categorias_demo` con `id_categoria SERIAL PRIMARY KEY` y una columna `datos` de ese tipo compuesto.

    4. **Define las validaciones en la tabla** mediante `CHECK` sobre los componentes de `datos`:

        - La descripción debe tener un valor.
        - La descripción debe contener al menos 3 caracteres.
        - Si el estado es `Promocion`, la descripción debe tener al menos 10 caracteres. Asigna un nombre a esta restricción.

        No declares restricciones dentro de `CREATE TYPE`.

        🔎 Consulta [Acceso a los campos de un tipo compuesto](tipos_compuestos.md#acceso-a-los-campos-de-un-tipo-compuesto) para definir las restricciones `CHECK`.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `datos` → `(Accesorios gaming,ACC15,Promocion)`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba un código incorrecto.
        - Prueba un estado inexistente.
        - Prueba una descripción de dos caracteres.
        - Prueba una descripción nula.
        - Prueba una categoría en promoción con una descripción de menos de diez caracteres.

    6. 🦫 **Revisa `datos` en el visor de valores de DBeaver.**

        - Abre la tabla `categorias_demo` y selecciona la pestaña **Datos**.
        - En la fila válida, haz clic en la celda de la columna `datos`.
        - Pulsa **F7** o selecciona **Paneles → Visor de valores** en la barra inferior.
        - Comprueba la descripción, el código y el estado de la fila válida.

        Si DBeaver muestra la celda como texto, comprueba que corresponde al ejemplo inicial `(Accesorios gaming,ACC15,Promocion)`. Los valores corresponden, en ese orden, a `descripcion`, `codigo_categoria` y `estado`.

    7. **Reflexiona:** explica la diferencia entre el dominio, el enumerado y el compuesto. ¿Por qué las validaciones de la descripción se definen en la tabla y no dentro de `CREATE TYPE`?

        ??? success "Ver solución"

            El **dominio** establece el formato del código de categoría. El **enumerado** limita los estados posibles. El **tipo compuesto** agrupa la descripción, el código y el estado en un solo valor.

            En `CREATE TYPE ... AS (...)` se definen los nombres y los tipos de los campos. PostgreSQL no admite restricciones `CHECK` en esa definición. Al declararlas en la tabla, se puede comprobar la descripción y exigir una longitud mayor cuando el estado sea `Promocion`.

    8. **Opcional.** Elimina los objetos auxiliares en este orden: tabla, tipo compuesto, tipo enumerado y dominio. Conserva las tablas definitivas de Juegos.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-19-dominios-y-tipos-para-categorias-de-productos)


## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 20: Tipos compuestos para productos</span></span> {#ejercicio-20-dominios-y-tipos-para-productos}

!!! ejercicio "Juegos"

    En **Juegos**, crearás la tabla auxiliar `productos_demo2` para guardar el identificador, el nombre y la ficha de cada producto. La columna `ficha` será de tipo compuesto y agrupará el precio, el stock, la edad recomendada y la clasificación. Para definir sus campos, utilizarás dominios y un tipo enumerado. Después, comprobarás las restricciones de la ficha en DBeaver.

    !!! modelo "Modelo relacional"

        **PRODUCTOS_DEMO2** (<u>id_producto</u> SERIAL, nombre VARCHAR(200) NOT NULL, ficha tipo_ficha_producto)

        - PK: (id_producto)

    **Tipo compuesto**

    **TIPO_FICHA_PRODUCTO** (precio dom_importe_positivo, stock INTEGER, nivel_edad dom_nivel_edad, clasificacion tipo_clasificacion_producto)

    Realiza estos pasos:

    1. **Crea el dominio `dom_nivel_edad`**, basado en `dom_entero_positivo`, para admitir únicamente `3`, `7`, `12`, `16` y `18`.

    2. **Crea el enumerado `tipo_clasificacion_producto`**, con los valores `Videojuego`, `Juego de mesa`, `Accesorio` y `Merchandising`.

    3. **Crea el tipo compuesto y la tabla:**

        - Crea `tipo_ficha_producto` con los cuatro campos indicados.
        - Crea `productos_demo2` con `id_producto SERIAL PRIMARY KEY`, `nombre VARCHAR(200) NOT NULL` y una columna `ficha` de ese tipo compuesto.

    4. **Define las validaciones en la tabla** mediante `CHECK` sobre los componentes de `ficha`:

        - El stock debe ser no negativo.
        - Si la clasificación es `Merchandising`, el precio debe ser de al menos 5 euros. Asigna un nombre a esta restricción.

        🔎 Consulta [Acceso a los campos de un tipo compuesto](tipos_compuestos.md#acceso-a-los-campos-de-un-tipo-compuesto) para definir las restricciones `CHECK`.

    5. 🦫 **DBeaver — Comprueba las restricciones desde la pestaña Datos.**

        Añade una fila con estos valores de ejemplo. Deja el identificador `SERIAL` sin rellenar.

        - `nombre` → `Figura coleccionable`
        - `ficha` → `(14.95,10,12,Merchandising)`

        **Guarda la fila** y comprueba que se acepta. Para cada prueba, modifica solo un valor de esa misma fila. Intenta guardar el cambio y, si se rechaza, descártalo antes de continuar.

        - Prueba una edad no permitida.
        - Prueba una clasificación inexistente.
        - Prueba un precio negativo.
        - Prueba un stock negativo.
        - Prueba un nombre nulo.
        - Prueba un producto de `Merchandising` con precio inferior a 5.

    6. 🦫 **Revisa `ficha` en el visor de valores de DBeaver.**

        - Abre la tabla `productos_demo2` y selecciona la pestaña **Datos**.
        - En la fila válida, haz clic en la celda de la columna `ficha`.
        - Pulsa **F7** o selecciona **Paneles → Visor de valores** en la barra inferior.
        - Comprueba el precio, el stock, el nivel de edad y la clasificación de la fila válida.

        Si DBeaver muestra la celda como texto, comprueba que corresponde al ejemplo inicial `(14.95,10,12,Merchandising)`. Los valores corresponden, en ese orden, a `precio`, `stock`, `nivel_edad` y `clasificacion`.

    7. **Reflexiona:** explica cuándo puede resultar útil reutilizar una ficha compuesta en varias tablas y qué diferencia hay entre el tipo compuesto y una tabla que almacena filas.

        ??? success "Ver solución"

            Si el catálogo y el historial de productos necesitan los mismos campos, ambas tablas pueden utilizar `tipo_ficha_producto` para mantener una estructura común.

            El **tipo compuesto** define qué campos forman una ficha y de qué tipo es cada uno. La **tabla** almacena las filas. En `productos_demo2`, cada fila contiene el identificador, el nombre y una ficha completa en una sola columna.

    8. **Opcional.** Elimina los objetos auxiliares en este orden: tabla, tipo compuesto, tipo enumerado y dominio de este ejercicio. Si también quieres eliminar `dom_importe_positivo` y `dom_entero_positivo`, hazlo después de eliminar todos los objetos auxiliares que dependen de ellos. Conserva las tablas definitivas de Juegos.

[Ver en el tema](ejercicios_dominios_tipos.md#ejercicio-20-dominios-y-tipos-para-productos)

## Resultado final de los ejercicios de DDL en DBeaver

El diagrama muestra las ocho tablas definitivas de **Juegos** y las siete tablas auxiliares de los ejercicios 14 al 20. Si has realizado algún paso opcional de eliminación, es normal que esas tablas auxiliares ya no aparezcan.

![Diagrama de Juegos con las ocho tablas relacionadas y las siete tablas auxiliares de dominios y tipos](juegos-diagrama-final-ddl.png)
