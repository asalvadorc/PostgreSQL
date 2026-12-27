<a id="ejercicios-juegos"></a>

# Ejercicios: Completar la estructura

Continúa con las ocho tablas ya creadas. Ahora modificarás su estructura con `ALTER TABLE`, sin borrar las tablas ni repetir los CREATE.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 9: Añadir alias</span></span> {#ejercicio-9-anadir-alias}

!!! ejercicio "Juegos"

    Añade a `vendedores` una columna `alias VARCHAR(40) NOT NULL UNIQUE`. La tabla todavía está vacía; explica qué habría que preparar si ya tuviera filas.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 10: Eliminar alias</span></span> {#ejercicio-10-eliminar-alias}

!!! ejercicio "Juegos"

    Elimina la columna `alias`.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 11: Añadir la PK de categorias</span></span> {#ejercicio-11-anadir-la-pk-de-categorias}

!!! ejercicio "Juegos"

    Desde la conexión **Juegos**, utiliza `ALTER TABLE` para añadir a `categorias` la clave primaria que dejamos pendiente en el ejercicio 1. No vuelvas a crear la tabla.

    !!! modelo "Modelo relacional que debe quedar"

        **CATEGORIAS** (<u>id_categoria</u>, descripcion)

        - PK: (id_categoria)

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

**Antes de continuar:** Comprueba que hay ocho PK y nueve FK. La columna temporal `alias` debe haber desaparecido. Conserva todas las tablas vacías para la carga de DML. Los ejercicios de índices y vistas se realizarán después, en DQL.

Al finalizar el ejercicio 13, actualiza la conexión **Juegos** y despliega las tablas y sus columnas. Esta imagen orientativa muestra la estructura completa, con las claves primarias y ajenas ya incorporadas. La PK de `lineas_compra` está formada por `id_compra` y `num_linea`:

![Árbol completo de Juegos después del ejercicio 13, con las ocho tablas desplegadas, sus columnas y las claves primarias y ajenas](../juegos-arbol-ejercicio-13.png){ width="800" }
