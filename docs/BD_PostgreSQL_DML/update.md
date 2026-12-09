# 2.3 UPDATE

En Empresa, continúa en el mismo editor SQL de los [ejemplos anteriores](delete.md). En Juegos, conserva la transacción de los ejercicios anteriores.

`UPDATE` cambia los valores de una o varias columnas.

!!! quote sintaxis "Sintaxis de UPDATE"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>UPDATE <span class="ddl-table">tabla</span></code><br/><code><span class="ddl-option">SET</span> <span class="ddl-field">columna1</span> = <span class="ddl-option">expresion1</span> [, <span class="ddl-field">columna2</span> = <span class="ddl-option">expresion2</span>, ...]</code><br/><code>[<span class="ddl-constraint">WHERE</span> <span class="ddl-option">condicion</span>]</code><br/><code>[<span class="ddl-option">RETURNING</span> <span class="ddl-field">columna</span>, ...];</code></td></tr>
    </tbody>
    </table>
    </div>

    - `SET` indica qué columnas se modifican. Separa las asignaciones con comas.
    - `WHERE` limita la modificación a las filas que cumplen la condición. Si se omite, se modifican todas.
    - `RETURNING` muestra los nuevos valores de las filas modificadas.

Los corchetes indican partes opcionales. Comprueba con un `SELECT` qué filas cumplen la condición antes de ejecutar el `UPDATE`.

## Ejemplos de UPDATE

!!! example practica "Pruébalo: Actualizar un valor a partir del valor anterior"

    En Empresa, revisa los salarios del departamento 6, súbelos un 5 % y comprueba el resultado. La expresión utiliza el salario de cada fila.

    ```sql
    SELECT codigo, nombre, salario
    FROM empleados
    WHERE codigo_departamento = 6;

    UPDATE empleados
    SET salario = ROUND(salario * 1.05, 2)
    WHERE codigo_departamento = 6
    RETURNING codigo, nombre, salario;
    ```

    Los salarios de Alba y Bruno pasan a 1575.00 y 1732.50.

!!! example practica "Pruébalo: Cambiar varios campos y asignar NULL"

    En una sola sentencia, quita la fecha de nacimiento de Alba y actualiza su correo.

    ```sql
    UPDATE empleados
    SET fecha_nacimiento = NULL,
        correo = 'alba.ferrer@example.org'
    WHERE codigo = 101
    RETURNING codigo, nombre, fecha_nacimiento, correo;
    ```

    Para buscar valores ausentes utiliza `IS NULL`. La cadena vacía `''` es un valor de texto. Después de comprobar los resultados, cierra la práctica en Empresa con `ROLLBACK;`.

## Ejercicios de UPDATE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:modificar"

[Continúa con Transacciones](transacciones.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
