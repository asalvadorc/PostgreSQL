---
hide:
  - toc
---

# Tipos enumerados

Un tipo enumerado limita una columna a una lista de valores permitidos. `CREATE TYPE ... AS ENUM` define esa lista; `ALTER TYPE` permite añadir o renombrar valores, y `DROP TYPE` elimina el tipo cuando ya no se necesita.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> AS <span class="ddl-type">ENUM</span> (<span class="ddl-default">'valor1'</span> [, ...]);</code></td></tr>
    <tr><td><code>ALTER TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> <span class="ddl-option">ADD</span> <span class="ddl-option">VALUE</span> [ <span class="ddl-option">IF NOT EXISTS</span> ] <span class="ddl-default">'nuevo_valor'</span></code><br/><code>    [ { <span class="ddl-option">BEFORE</span> | <span class="ddl-option">AFTER</span> } <span class="ddl-default">'valor_existente'</span> ];</code><br/><br/><code>ALTER TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span></code><br/><code>    <span class="ddl-option">RENAME</span> <span class="ddl-option">VALUE</span> <span class="ddl-default">'valor_existente'</span> <span class="ddl-option">TO</span> <span class="ddl-default">'nuevo_valor'</span>;</code></td></tr>
    <tr><td><code>DROP TYPE [ <span class="ddl-option">IF EXISTS</span> ] [<span class="ddl-table">esquema</span>.]<span class="ddl-table">nombre</span> [, ...]</code><br/><code>    [ <span class="ddl-option">CASCADE</span> | <span class="ddl-option">RESTRICT</span> ];</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    **<code>CREATE TYPE</code>**

    - <code>AS ENUM</code>: lista de valores permitidos entre comillas simples.

    **<code>ALTER TYPE</code>**

    - <code><span class="ddl-option">ADD</span> <span class="ddl-option">VALUE</span></code>: añade un valor al final de la lista.
    - `IF NOT EXISTS`: evita el error si el valor que se quiere añadir ya existe.
    - `BEFORE / AFTER`: sitúa el nuevo valor antes o después de otro valor de la lista.
    - <code><span class="ddl-option">RENAME</span> <span class="ddl-option">VALUE</span></code>: renombra un valor existente; las filas que lo utilizan pasan a mostrar el nuevo nombre.

    **<code>DROP TYPE</code>**

    - <code><span class="ddl-option">IF EXISTS</span></code>: evita el error si no existe.
    - <code><span class="ddl-option">RESTRICT</span></code>: impide borrar si hay dependencias (por defecto).
    - <code><span class="ddl-option">CASCADE</span></code>: elimina también objetos dependientes.


!!! note "Eliminar valores de un tipo enumerado"

    Para **eliminar un valor**, PostgreSQL no dispone de `DROP VALUE`. Hay que crear otro tipo sin ese valor, adaptar las columnas que lo utilizan y eliminar el tipo anterior. Antes debes sustituir o eliminar las filas que contengan el valor que quieres quitar.


!!! example practica "Pruébalo: Probar un tipo enumerado"

    Desde la conexión **Empresa**, crea el tipo y una tabla auxiliar que lo utiliza:

    ```sql
    CREATE TYPE estado_producto_demo AS ENUM ('Disponible', 'Agotado', 'En espera');
    CREATE TABLE inventario_demo (
        id_producto SERIAL PRIMARY KEY,
        estado estado_producto_demo DEFAULT 'Disponible'
    );
    ```



    🔄 Refresca la conexión **Empresa** y despliega **Esquemas → public → Data types** para ver `estado_producto_demo`. La tabla `inventario_demo` aparece en **Tablas**.

    ![Data types con estado_producto_demo y la tabla inventario_demo](../img/empresa/09-enumerado.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** abre `inventario_demo`, selecciona **Datos** y añade una fila. Deja `id_producto` sin rellenar y selecciona `En espera` en `estado`. Guarda los cambios.

!!! example practica "Pruébalo: Modificar el tipo enumerado"

    Desde **Empresa**, después del ejemplo anterior, añade un estado y renombra otro:

    ```sql
    -- Añade un valor después de Disponible.
    ALTER TYPE estado_producto_demo
        ADD VALUE 'Reservado' AFTER 'Disponible';

    -- Cambia el nombre de un valor existente.
    ALTER TYPE estado_producto_demo
        RENAME VALUE 'En espera' TO 'Pendiente';

    ```

    🔄 **Refresca DBeaver:** actualiza la conexión **Empresa** y despliega **Esquemas → public → Data types** y **Tablas**.

    ![Enumerado con Reservado y Pendiente](../img/empresa/11-enumerado-modificado.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** refresca los datos de `inventario_demo` y comprueba que la fila anterior muestra `Pendiente`. Añade otra fila, deja `id_producto` sin rellenar, selecciona `Reservado` en `estado` y guarda los cambios.


!!! example practica "Pruébalo: Eliminar la tabla y el tipo enumerado"

    Desde **Empresa**, elimina primero la tabla dependiente y después el tipo:

    ```sql
    DROP TABLE inventario_demo;
    DROP TYPE estado_producto_demo;
    ```

    🔄 **Refresca DBeaver:** actualiza la conexión **Empresa** y despliega **Esquemas → public → Data types** y **Tablas**.

    ![Empresa sin el tipo ni la tabla auxiliar](../img/empresa/12-tipos-eliminados.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** comprueba que la tabla auxiliar y el tipo han desaparecido. Se conservan las cinco tablas de Empresa.



Después de estudiar los tipos compuestos, continúa con los [ejercicios de dominios y tipos](ejercicios_dominios_tipos.md).

Consulta la [sintaxis de ALTER TYPE en PostgreSQL 17](https://www.postgresql.org/docs/17/sql-altertype.html).
