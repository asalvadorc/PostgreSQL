# 1. La consulta SELECT

Antes de ejecutar los ejemplos, completa la [introducción y preparación de Moviles](0_introducci.md). Utiliza su conexión en DBeaver para practicar las consultas.

![Resumen visual de las partes de la instrucción SELECT, con LIMIT y OFFSET como cláusulas opcionales independientes](sql_select_offset.png)

Como el mismo nombre indica SQL (_Structured Query Language_), la consulta o
interrogación de la Base de Datos es el alma de SQL. Y la instrucción que nos
lo permite es **SELECT**.

Es una instrucción muy flexible y de mucha potencia, que permite consultar
datos de una o más tablas, filtrar por filas y/o columnas, ordenar el resultado,
agrupar los datos (contando o sumando alguna columna), ... Incluso permite
crear tablas nuevas que serían el resultado de una consulta de otras tablas.

Veremos a continuación la sintaxis general de la instrucción, y posteriormente
cada una de las cláusulas:

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> [<span class="ddl-option">DISTINCT</span>] <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>[ <span class="ddl-option">INTO</span> <span class="ddl-field">&lt;clausula&gt;</span> ]</code><br/><code><span class="ddl-option">FROM</span> <span class="ddl-field">&lt;clausula&gt;</span></code><br/><code>[ <span class="ddl-option">WHERE</span> <span class="ddl-field">&lt;clausula&gt;</span> ]</code><br/><code>[ <span class="ddl-option">GROUP BY</span> <span class="ddl-field">&lt;clausula&gt;</span> ]</code><br/><code>[ <span class="ddl-option">HAVING</span> <span class="ddl-field">&lt;clausula&gt;</span> ]</code><br/><code>[ <span class="ddl-option">ORDER BY</span> <span class="ddl-field">&lt;clausula&gt;</span> ]</code><br/><code>[ <span class="ddl-option">LIMIT</span> num1 ]</code><br/><code>[ <span class="ddl-option">OFFSET</span> num2 ]</code></td></tr>
    </tbody></table>
    </div>


Como veis, las únicas cláusulas obligatorias son la del **SELECT** (donde se llama las columnas que queremos que salgan como resultado) y la del **FROM** (donde se dice de dónde vienen los datos).

!!! note "Mayúsculas y minúsculas en PostgreSQL"

    PostgreSQL interpreta en minúsculas los identificadores escritos sin comillas dobles, como los nombres de tablas y columnas. Por ejemplo, `MOVILES`, `Moviles` y `moviles` hacen referencia al mismo identificador. Cuando un identificador se escribe entre comillas dobles, PostgreSQL distingue las mayúsculas de las minúsculas: `"Moviles"` y `"moviles"` pueden identificar objetos diferentes.

    En estos apuntes se escriben habitualmente las palabras clave SQL en mayúsculas, como `SELECT`, `FROM` y `WHERE`, y los nombres de tablas y columnas en minúsculas y sin comillas. Esta convención facilita la lectura.



## Orden lógico de una consulta

El orden lógico ayuda a entender una consulta; el optimizador puede utilizar un plan físico diferente.

1. `FROM` y `JOIN` determinan las filas de origen.
2. `WHERE` filtra las filas.
3. `GROUP BY` forma los grupos y se calculan los agregados.
4. `HAVING` filtra los grupos.
5. `SELECT` calcula las columnas de salida.
6. `DISTINCT` elimina las filas repetidas si se solicita.
7. `ORDER BY` ordena el resultado.
8. `LIMIT` y `OFFSET` seleccionan una parte del resultado.

En `moviles`, esta consulta es incorrecta porque `modelo` no está agrupado ni agregado:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    -- Ejemplo que debe producir un error.
    SELECT id_empresa, COUNT(*), modelo
    FROM moviles
    GROUP BY id_empresa;
    ```

Cada empresa puede tener varios modelos. Después de agrupar, no existe un único modelo que mostrar. Si quieres contar móviles por empresa:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*) AS moviles
    FROM moviles
    GROUP BY id_empresa
    ORDER BY id_empresa;
    ```

Tampoco es válida `SELECT MAX(precio), modelo FROM moviles`: el agregado devuelve un valor para todas las filas, pero no identifica qué modelo lo tiene. Cuando estudies subconsultas, podrás obtener todos los empates:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
    FROM moviles
    WHERE precio = (SELECT MAX(precio) FROM moviles);
    ```

Un alias calculado en SELECT suele poder usarse en ORDER BY, pero no en WHERE de esa misma consulta. Para filtrar agregados utiliza HAVING, no WHERE.

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

