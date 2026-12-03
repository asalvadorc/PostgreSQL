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
    <tr><td><code>DROP TYPE [ <span class="ddl-option">IF EXISTS</span> ] [<span class="ddl-table">esquema</span>.]<span class="ddl-type">nombre_tipo</span></code><br><code>    [ <span class="ddl-option">CASCADE</span> | <span class="ddl-option">RESTRICT</span> ];</code></td></tr>
    </tbody></table>
    </div>

    - <code class="ddl-type">nombre_tipo</code>: nombre que utilizaremos como tipo de una columna.
    - <code class="ddl-field">campo1</code>, <code class="ddl-field">campo2</code>: componentes del valor compuesto, separados por comas.
    - <code class="ddl-type">tipo1</code>, <code class="ddl-type">tipo2</code>: tipo de dato de cada componente; no tienen que ser iguales.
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

    Actualiza DBeaver: el tipo define la estructura de `direccion`, mientras que `contactos_demo` es la tabla que almacenará las filas.

    Para probarlo, inserta una dirección mediante `ROW(...)`, respetando el orden de los componentes:

    ```sql
    INSERT INTO contactos_demo (nombre, direccion)
    VALUES ('Ana', ROW('Calle Mayor', 12, 'Valencia', '46001'));

    SELECT nombre,
           (direccion).calle AS calle,
           (direccion).numero AS numero,
           (direccion).ciudad AS ciudad,
           (direccion).codigo_postal AS codigo_postal
    FROM contactos_demo;
    ```

    `ROW(...)` construye el valor compuesto. Para consultar un componente se utiliza `(columna).campo`: los paréntesis permiten identificar la columna compuesta antes de acceder al campo.

    El resultado esperado es una fila:

    | nombre | calle | numero | ciudad | codigo_postal |
    | --- | --- | --- | --- | --- |
    | Ana | Calle Mayor | 12 | Valencia | 46001 |



!!! example practica "Pruébalo: Eliminar la tabla y el tipo compuesto"

    Desde **Empresa**, elimina primero la tabla dependiente y después el tipo:

    ```sql
    DROP TABLE contactos_demo;
    DROP TYPE direccion_demo;
    ```

    Comprueba en DBeaver que han desaparecido estos dos objetos. Se conservan las cinco tablas de Empresa.

![Empresa conserva sus cinco tablas después de eliminar la tabla auxiliar y el tipo compuesto](../img/empresa/07-empresa-completa.png){ width="800" }

Consulta la [documentación de tipos compuestos de PostgreSQL 17](https://www.postgresql.org/docs/17/rowtypes.html).
