# 2.2 DELETE

En Empresa, continúa con la tabla de los [ejemplos de INSERT](insert.md). En Juegos, utiliza los datos de los ejercicios de INSERT.

`DELETE` elimina filas completas. `WHERE` determina qué filas se borran. Al omitirlo, la tabla queda vacía y su estructura se conserva.

!!! quote sintaxis "Sintaxis de DELETE"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>DELETE FROM <span class="ddl-table">tabla</span></code><br/><code>    [<span class="ddl-constraint">WHERE</span> <span class="ddl-option">condicion</span>];</code></td></tr>
    </tbody>
    </table>
    </div>

    - `WHERE` limita el borrado a las filas que cumplen la condición. Si se omite, se eliminan todas las filas.

Los corchetes indican partes opcionales. Utiliza primero un `SELECT` con el mismo filtro y, si las filas son las esperadas, ejecuta el borrado.

## Ejemplos de DELETE

!!! example practica "Pruébalo: Borrar las filas que cumplen una condición"

    Elimina las copias creadas en el ejemplo anterior.

    ~~~sql
    DELETE FROM oficinas
    WHERE nombre LIKE 'Copia de %';
    ~~~

!!! example practica "Pruébalo: Borrar todas las filas"

    Al omitir `WHERE`, se eliminan todas las filas de la tabla de práctica.

    ~~~sql
    DELETE FROM oficinas;
    ~~~

    Para continuar con los ejemplos de `UPDATE`, vuelve a ejecutar los ejemplos de inserción de oficinas.

!!! note "ON DELETE CASCADE"

    Si una clave ajena se ha definido con `ON DELETE CASCADE`, al borrar una fila referenciada PostgreSQL elimina también las filas que dependen de ella.


[Continúa con UPDATE](update.md).


