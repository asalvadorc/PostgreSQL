# 3. Consulta básica

Una consulta básica con `SELECT` indica qué datos se quieren obtener y de qué tabla proceden. Para los ejemplos, utiliza la conexión **Moviles** preparada en la [introducción](0_introducci.md).

## Ejecutar sentencias en DBeaver

- **Ctrl+Enter** ejecuta la sentencia actual o el texto seleccionado.
- **Alt+X** ejecuta el script completo.
- Para localizar una tabla, actualiza el navegador y despliega **Schemas → public → Tables**.

## SELECT y FROM

!!! quote sintaxis "Sintaxis de una consulta básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-field">columnas</span></code><br/><code><span class="ddl-option">FROM</span> <span class="ddl-table">tabla</span>;</code></td></tr>
    </tbody></table>
    </div>

    - `SELECT` indica las columnas o expresiones que aparecerán en el resultado.
    - `FROM` indica la tabla de la que se obtienen las filas.
    - El punto y coma marca el final de la sentencia. En `psql` permite indicar que la instrucción está completa.

En la lista de `SELECT`, separa los elementos con comas. Puedes indicar nombres de columnas, `*` para obtener todas las columnas o `tabla.*` para obtener todas las columnas de una tabla concreta. Si varias tablas tienen una columna con el mismo nombre, utiliza `tabla.columna` para identificarla.

También puedes incluir constantes, funciones y expresiones. Los valores numéricos se escriben con punto decimal, como `0.5`, y los textos entre comillas simples, como `'Ejemplo'`.

Los nombres de tablas o columnas con espacios, caracteres especiales o palabras reservadas deben escribirse entre comillas dobles. La [nota sobre mayúsculas y minúsculas](1_la_consulta_select.md) explica cómo PostgreSQL interpreta estos identificadores.

## Ejemplos de consultas básicas

!!! example practica "Pruébalo: Consultar todas las columnas"

    Obtén todas las filas y columnas de `empresas` y después las de `moviles`.

    ```sql
    SELECT * FROM empresas;

    SELECT * FROM moviles;
    ```

!!! example practica "Pruébalo: Seleccionar columnas"

    Consulta el nombre de las empresas y, en otra sentencia, el modelo y el precio de los móviles.

    ```sql
    SELECT nombre FROM empresas;

    SELECT modelo, precio FROM moviles;
    ```

!!! example practica "Pruébalo: Calcular una expresión"

    Muestra el precio de cada móvil y su precio con un descuento del 50 %.

    ```sql
    SELECT modelo, precio, precio * 0.5
    FROM moviles;
    ```

    Para calcular un incremento del 5 %, multiplica el precio por `1.05`.

    ```sql
    SELECT modelo, precio, precio * 1.05
    FROM moviles;
    ```

!!! example practica "Pruébalo: Utilizar una función"

    `SPLIT_PART` obtiene la primera parte del modelo, separada por un espacio. Si el modelo no contiene espacios, devuelve el texto completo.

    ```sql
    SELECT modelo, SPLIT_PART(modelo, ' ', 1)
    FROM moviles;
    ```

[Practica con los ejercicios de este apartado](ejercicios_2_consulta_bsica.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/).

