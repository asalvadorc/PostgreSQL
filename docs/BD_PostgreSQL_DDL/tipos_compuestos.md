---
hide:
  - toc
---

# Tipos compuestos

Un **tipo compuesto** reúne varios campos, cada uno con su nombre y tipo de dato. Una columna de una tabla puede utilizarlo para almacenar un valor estructurado, por ejemplo una dirección formada por calle, número, ciudad y código postal.

A diferencia de un **tipo enumerado**, que limita un valor a una lista de etiquetas, un tipo compuesto agrupa **varios valores en una misma estructura**. Definir el tipo no crea una tabla ni almacena filas.


!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-type">nombre_tipo</span> AS (</code><br><code>    <span class="ddl-field">campo1</span> <span class="ddl-type">tipo1</span></code><br><code>    [, <span class="ddl-field">campo2</span> <span class="ddl-type">tipo2</span>, ...]</code><br><code>);</code></td></tr>
    <tr><td><code>ALTER TYPE [<span class="ddl-table">esquema</span>.]<span class="ddl-type">nombre_tipo</span></code><br><code> { <span class="ddl-option">ADD ATTRIBUTE</span> <span class="ddl-field">campo</span> <span class="ddl-type">tipo</span></code><br><code> | <span class="ddl-option">DROP ATTRIBUTE</span> <span class="ddl-field">campo</span></code><br><code> | <span class="ddl-option">ALTER ATTRIBUTE</span> <span class="ddl-field">campo</span> <span class="ddl-option">TYPE</span> <span class="ddl-type">nuevo_tipo</span> };</code><br><br><code>ALTER TYPE <span class="ddl-type">nombre_tipo</span></code><br><code>    <span class="ddl-option">RENAME ATTRIBUTE</span> <span class="ddl-field">campo</span> <span class="ddl-option">TO</span> <span class="ddl-field">nuevo_nombre</span>;</code></td></tr>
    <tr><td><code>DROP TYPE [ <span class="ddl-option">IF EXISTS</span> ] [<span class="ddl-table">esquema</span>.]<span class="ddl-type">nombre_tipo</span></code><br><code>    [ <span class="ddl-option">CASCADE</span> | <span class="ddl-option">RESTRICT</span> ];</code></td></tr>
    </tbody></table>
    </div>

    - <code class="ddl-type">nombre_tipo</code>: nombre que utilizaremos como tipo de una columna.
    - <code class="ddl-field">campo1</code>, <code class="ddl-field">campo2</code>: componentes del valor compuesto, separados por comas.
    - <code class="ddl-type">tipo1</code>, <code class="ddl-type">tipo2</code>: tipo de dato de cada componente; no tienen que ser iguales.
    - `ALTER TYPE`: modifica la estructura de un tipo compuesto existente. Sus campos se denominan **atributos**; por eso se utiliza `ATTRIBUTE`, en lugar de `COLUMN`.
    - `ADD ATTRIBUTE` y `DROP ATTRIBUTE`: añaden o eliminan un campo del tipo.
    - `ALTER ATTRIBUTE ... TYPE`: cambia el tipo de dato de un campo.
    - `RENAME ATTRIBUTE ... TO`: cambia el nombre de un campo.
    - <code class="ddl-option">IF EXISTS</code>: evita el error si el tipo no existe.
    - <code class="ddl-option">RESTRICT</code>: impide eliminar el tipo si existen objetos que dependen de él; es el comportamiento predeterminado.
    - <code class="ddl-option">CASCADE</code>: elimina también los objetos dependientes. En el ejemplo eliminaremos primero la tabla y después el tipo, sin utilizar esta opción.

!!! note "El tipo define la estructura"

    En PostgreSQL 17, dentro de `CREATE TYPE ... AS (...)` se indican los nombres y tipos de los campos, pero no se pueden añadir restricciones como `NOT NULL` o `CHECK`. Las validaciones se definen en la tabla que utiliza el tipo o mediante un dominio.


Vamos a definir un tipo para direcciones y utilizarlo en una **tabla auxiliar**. Las cinco tablas de Empresa se conservan; no cambiaremos la columna `direccion` de `empleados`.

!!! example practica "Pruébalo: Crear y utilizar un tipo compuesto"

    Desde la conexión **Empresa**, crea primero el tipo y después la tabla que lo utiliza:

    ```sql
    CREATE TYPE direccion_demo AS (
        calle VARCHAR(150),
        numero INTEGER,
        ciudad VARCHAR(100),
        codigo_postal VARCHAR(5)
    );

    CREATE TABLE contactos_demo (
        codigo SERIAL PRIMARY KEY,
        nombre VARCHAR(150) NOT NULL,
        direccion direccion_demo
    );
    ```

    🔄 Refresca la conexión **Empresa** y despliega **Esquemas → public → Data types** para ver `direccion_demo`. La tabla `contactos_demo` aparece en **Tablas**.

    ![Data types con direccion_demo y la tabla contactos_demo](../img/empresa/10-compuesto.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** añade una fila desde el **editor de datos**:

    1. Abre `contactos_demo` y selecciona la pestaña **Datos**.
    2. Añade una fila nueva y deja `codigo` sin rellenar para que se genere automáticamente.
    3. Escribe `Ana` en `nombre` y completa `direccion` con los valores `Calle Mayor`, `12`, `Valencia` y `46001`, respetando el orden de los campos del tipo. Si el editor muestra el valor compuesto como texto, utiliza `(Calle Mayor,12,Valencia,46001)`.
    4. Guarda los cambios del editor de datos.

    🦫 Comprueba en la pestaña **Datos** que la fila guardada contiene estos valores en los campos de la dirección:

    | nombre | calle | numero | ciudad | codigo_postal |
    | --- | --- | --- | --- | --- |
    | Ana | Calle Mayor | 12 | Valencia | 46001 |





## Acceso a los campos de un tipo compuesto

Para acceder a un campo de una columna de tipo compuesto se escribe el nombre de la columna entre paréntesis, seguido de un punto y del nombre del campo:

```sql
(columna_compuesta).campo
```

Por ejemplo, `(direccion).ciudad` hace referencia al campo `ciudad` de la columna `direccion`. Los paréntesis permiten a PostgreSQL identificar `direccion` como una columna de tipo compuesto.

Estos campos pueden utilizarse en las condiciones de una restricción `CHECK`. Recuerda que un `CHECK` acepta una condición cuyo resultado es `NULL`; si un campo debe ser obligatorio, hay que comprobarlo expresamente con `IS NOT NULL`.

!!! example practica "Pruébalo: Validar campos de una dirección"

    Añade estas restricciones a la tabla `contactos_demo`:

    ```sql
    ALTER TABLE contactos_demo
        ADD CONSTRAINT ck_contactos_ciudad_obligatoria
            CHECK ((direccion).ciudad IS NOT NULL),
        ADD CONSTRAINT ck_contactos_numero
            CHECK ((direccion).numero > 0);
    ```

    La primera exige que la ciudad tenga un valor; la segunda comprueba que el número, si se introduce, sea mayor que cero. Ambas condiciones acceden a campos de la misma columna compuesta.

    También se pueden combinar condiciones sobre distintos campos. Por ejemplo, la siguiente restricción exige que la calle tenga al menos cinco caracteres cuando la ciudad sea Valencia:

    ```sql
    ALTER TABLE contactos_demo
        ADD CONSTRAINT ck_contactos_calle_valencia
            CHECK ((direccion).ciudad <> 'Valencia'
                OR ((direccion).calle IS NOT NULL
                    AND char_length((direccion).calle) >= 5));
    ```

    Comprueba en DBeaver que se aceptan los valores válidos y se rechazan los que incumplen estas restricciones.

`ALTER TYPE` modifica el tipo y, por tanto, la estructura de las columnas que lo utilizan. No añade una columna independiente a `contactos_demo`.

!!! example practica "Pruébalo: Modificar el tipo compuesto"

    Desde **Empresa**, después del ejemplo anterior y antes de eliminar los objetos, ejecuta las sentencias en este orden:

    ```sql
    -- Añade un campo a la dirección.
    ALTER TYPE direccion_demo ADD ATTRIBUTE pais VARCHAR(100);

    -- Cambia el nombre del campo añadido.
    ALTER TYPE direccion_demo RENAME ATTRIBUTE pais TO pais_residencia;

    ```

    ```sql
    -- Amplía el tamaño del campo nuevo.
    ALTER TYPE direccion_demo
        ALTER ATTRIBUTE pais_residencia TYPE VARCHAR(150);

    -- Elimina ese campo y recupera la estructura inicial del tipo.
    ALTER TYPE direccion_demo DROP ATTRIBUTE pais_residencia;
    ```

    Al terminar, `direccion_demo` vuelve a tener sus cuatro campos originales. Eliminar un atributo elimina también los valores almacenados en ese atributo.

    🔄 **Refresca DBeaver:** actualiza la conexión **Empresa** y despliega **Esquemas → public → Data types** y **Tablas**.

    ![Tipo compuesto con sus cuatro campos originales](../img/empresa/10-compuesto.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** abre **Data types → direccion_demo** y revisa sus atributos. Deben aparecer únicamente `calle`, `numero`, `ciudad` y `codigo_postal`.

!!! example practica "Pruébalo: Eliminar la tabla y el tipo compuesto"

    Desde **Empresa**, elimina primero la tabla dependiente y después el tipo:

    ```sql
    DROP TABLE contactos_demo;
    DROP TYPE direccion_demo;
    ```

    🔄 **Refresca DBeaver:** actualiza la conexión **Empresa** y despliega **Esquemas → public → Data types** y **Tablas**.

    ![Empresa sin el tipo compuesto ni la tabla auxiliar](../img/empresa/12-tipos-eliminados.svg){ width="700" }

    🦫 **DBeaver — Comprobación gráfica:** comprueba que han desaparecido estos dos objetos. Se conservan las cinco tablas de Empresa.



Consulta la [documentación de tipos compuestos de PostgreSQL 17](https://www.postgresql.org/docs/17/rowtypes.html).

Consulta también la [sintaxis de ALTER TYPE en PostgreSQL 17](https://www.postgresql.org/docs/17/sql-altertype.html).
