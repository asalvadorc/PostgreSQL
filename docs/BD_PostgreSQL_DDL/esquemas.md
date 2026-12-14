---
hide:
  - toc
---

# Esquemas

Un **esquema** es un espacio dentro de una base de datos que organiza sus objetos, como tablas y vistas. Sirve para agrupar objetos relacionados, separar áreas de una aplicación y permitir que existan objetos con el mismo nombre en esquemas diferentes.

En la configuración de estas prácticas, si no indicamos el esquema, se utiliza **`public` por defecto**: `CREATE TABLE productos_demo (...)` crea la misma tabla que `CREATE TABLE public.productos_demo (...)`.

La organización es **servidor → base de datos → esquema → tabla**. Por ejemplo, en nuestro servidor tenemos la base de datos `empresa`, que contiene el esquema `public`, donde crearemos `productos_demo`.

La notación `[esquema.]nombre_tabla` indica que podemos escribir el esquema seguido de un punto o dejar solo el nombre de la tabla. En los ejemplos posteriores utilizaremos `public`, pero primero vamos a crear un esquema de demostración.

`CREATE SCHEMA` crea un espacio para organizar objetos dentro de la base de datos a la que estamos conectados. Crear un esquema no crea otra base de datos ni cambia el esquema predeterminado del editor.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE SCHEMA [ <span class="ddl-option">IF NOT EXISTS</span> ] <span class="ddl-table">nombre_esquema</span></code><br/><code>    [ <span class="ddl-option">AUTHORIZATION</span> <span class="ddl-table">nombre_usuario</span> ];</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    - <code><span class="ddl-option">IF NOT EXISTS</span></code>: evita el error si el esquema ya existe.
    - <code><span class="ddl-option">AUTHORIZATION</span></code>: indica su propietario; si se omite, será el usuario que ejecuta la sentencia.


!!! example practica "Pruébalo: Crear un esquema"

    Desde la conexión a **empresa**, con el usuario **alumno**, ejecuta:

    ```sql
    -- Crear un esquema cuyo propietario será el usuario alumno.
    CREATE SCHEMA laboratorio;
    ```

    Actualiza el nodo **Esquemas / Schemas** de `empresa` en DBeaver. Debe aparecer `laboratorio` junto a `public`. Si no lo ves, revisa los filtros de esquemas de la conexión.

    Este esquema permitiría organizar tablas con nombres como `laboratorio.productos_demo`. Para crearlas dentro de él tendríamos que indicar el prefijo `laboratorio.`; crearlo no hace que las nuevas tablas dejen de utilizar `public` por defecto.

    Como todavía está vacío y no lo utilizaremos en los siguientes ejemplos, elimínalo:

    ```sql
    -- Eliminar el esquema de demostración, que no contiene objetos.
    DROP SCHEMA laboratorio;
    ```

    Actualiza de nuevo el nodo **Esquemas / Schemas** y comprueba que desaparece. `DROP SCHEMA` sin `CASCADE` solo permite eliminarlo si está vacío.

Al terminar, actualiza **Esquemas**: `laboratorio` ya no debe aparecer. Todavía no hemos creado las tablas de Empresa.

![Empresa con el esquema public vacío después de eliminar laboratorio](../img/empresa/00-esquemas.png){ width="800" }
