# 2.3 UPDATE

En Empresa, continúa en el mismo editor SQL de los [ejemplos anteriores](delete.md). En Juegos, conserva la transacción de los ejercicios anteriores.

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

    Al omitir WHERE, se quitan las fechas de todos los departamentos de práctica.

    ~~~sql
    UPDATE departamentos_practica
    SET fecha_inicio = NULL;
    ~~~

!!! example practica "Pruébalo: Modificar las filas que cumplen una condición"

    Cambia el director del departamento de Soporte.

    ~~~sql
    UPDATE departamentos_practica
    SET director = 'Marta Gil'
    WHERE nombre = 'Soporte';
    ~~~

!!! example practica "Pruébalo: Cambiar varios campos"

    Modifica el nombre y la fecha de inicio en una sola sentencia.

    ~~~sql
    UPDATE departamentos_practica
    SET nombre = 'Administración',
        fecha_inicio = '2025-01-15'
    WHERE nombre = 'Personal';
    ~~~

## Ejercicios de UPDATE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:modificar"

[Continúa con Transacciones](transacciones.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
