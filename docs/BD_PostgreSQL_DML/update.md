# 2.3 UPDATE

En Empresa, continúa con la tabla de los [ejemplos anteriores](delete.md). En Juegos, utiliza los datos de los ejercicios anteriores.

`UPDATE` cambia los valores de una o varias columnas.

!!! quote sintaxis "Sintaxis de UPDATE"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>UPDATE <span class="ddl-table">tabla</span></code><br/><code>    <span class="ddl-option">SET</span> <span class="ddl-field">columna1</span> = <span class="ddl-option">valor1</span> [, <span class="ddl-field">columna2</span> = <span class="ddl-option">valor2</span> [, ...]]</code><br/><code>    [<span class="ddl-constraint">WHERE</span> <span class="ddl-option">condicion</span>];</code></td></tr>
    </tbody>
    </table>
    </div>

    - `SET` indica qué columnas se modifican. Separa las asignaciones con comas.
    - `WHERE` limita la modificación a las filas que cumplen la condición. Si se omite, se modifican todas.

Los corchetes indican partes opcionales. Comprueba con un `SELECT` qué filas cumplen la condición antes de ejecutar el `UPDATE`.

## Ejemplos de UPDATE

!!! example practica "Pruébalo: Quitar el valor de una columna en todas las filas"

    Al omitir `WHERE`, se quitan las fechas de apertura de todas las oficinas.

    ~~~sql
    UPDATE oficinas
    SET fecha_apertura = NULL;
    ~~~

!!! example practica "Pruébalo: Modificar las filas que cumplen una condición"

    Aumenta un 5 % el presupuesto de la oficina Norte.

    ~~~sql
    UPDATE oficinas
    SET presupuesto = presupuesto * 1.05
    WHERE nombre = 'Norte';
    ~~~

!!! example practica "Pruébalo: Cambiar varios campos"

    Modifica el responsable y la fecha de apertura de la oficina Central.

    ~~~sql
    UPDATE oficinas
    SET responsable = 'Marta Gil',
        fecha_apertura = '2025-01-15'
    WHERE nombre = 'Central';
    ~~~


[Continúa con los ejercicios de UPDATE](ejercicios_update.md).

