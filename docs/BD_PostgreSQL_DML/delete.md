# 2.2 DELETE

En Empresa, continúa en el mismo editor SQL donde ejecutaste los [ejemplos de INSERT](insert.md). En Juegos, conserva la transacción y los datos de los ejercicios de INSERT.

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

!!! example practica "Pruébalo: Borrar todas las filas"

    Comprueba el borrado dentro de una transacción y recupera las filas con ROLLBACK.

    ~~~sql
    BEGIN;
    DELETE FROM departamentos_practica;
    ROLLBACK;
    ~~~

!!! example practica "Pruébalo: Borrar las filas que cumplen una condición"

    Elimina las copias creadas en el ejemplo anterior.

    ~~~sql
    DELETE FROM departamentos_practica
    WHERE nombre LIKE 'Copia de %';
    ~~~

En Juegos, al eliminar una compra se eliminan sus líneas por `ON DELETE CASCADE`. En cambio, la FK de una línea hacia su producto tiene `NO ACTION`. PostgreSQL rechaza el borrado de un producto que siga referenciado.

## Ejercicios de DELETE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:eliminar"

[Continúa con UPDATE](update.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
