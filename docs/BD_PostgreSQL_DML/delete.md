# 2.2 DELETE

En Empresa, continúa en el mismo editor SQL donde ejecutaste los [ejemplos de INSERT](insert.md). En Juegos, conserva la transacción y los datos de los ejercicios de INSERT.

`DELETE` elimina filas completas. `WHERE` determina qué filas se borran. Al omitirlo, la tabla queda vacía y su estructura se conserva.

!!! quote sintaxis "Sintaxis de DELETE"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>DELETE FROM <span class="ddl-table">tabla</span></code><br/><code>[<span class="ddl-constraint">WHERE</span> <span class="ddl-option">condicion</span>]</code><br/><code>[<span class="ddl-option">RETURNING</span> <span class="ddl-field">columna</span>, ...];</code></td></tr>
    </tbody>
    </table>
    </div>

    - `WHERE` limita el borrado a las filas que cumplen la condición. Si se omite, se eliminan todas las filas.
    - `RETURNING` muestra valores de las filas eliminadas.

Los corchetes indican partes opcionales. Utiliza primero un `SELECT` con el mismo filtro y, si las filas son las esperadas, ejecuta el borrado.

## Ejemplos de DELETE

!!! example practica "Pruébalo: Borrar las filas que cumplen una condición"

    ```sql
    SELECT codigo, nombre
    FROM empleados
    WHERE codigo IN (103, 104);

    DELETE FROM empleados
    WHERE codigo IN (103, 104)
    RETURNING codigo, nombre;

    SELECT codigo, nombre
    FROM empleados
    WHERE codigo_departamento = 6
    ORDER BY codigo;
    ```

    Se eliminan Clara y Diego. Alba y Bruno siguen en el departamento de Soporte. Alba se conserva como directora del departamento.

!!! example practica "Pruébalo: Borrar todas las filas"

    En esta práctica, `proyectos` contiene el proyecto Inventario y todavía no tiene asignaciones en `trabaja`. Comprueba qué sucede al omitir `WHERE` y recupera el proyecto con el punto de guardado.

    ```sql
    SAVEPOINT antes_de_vaciar_proyectos;
    DELETE FROM proyectos RETURNING codigo, nombre;
    SELECT codigo, nombre FROM proyectos;
    ROLLBACK TO SAVEPOINT antes_de_vaciar_proyectos;
    ```

En Juegos, al eliminar una compra se eliminan sus líneas por `ON DELETE CASCADE`. En cambio, la FK de una línea hacia su producto tiene `NO ACTION`. PostgreSQL rechaza el borrado de un producto que siga referenciado.

## Ejercicios de DELETE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:eliminar"

[Continúa con UPDATE](update.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
