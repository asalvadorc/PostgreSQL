# Vistas

En este bloque de DQL estudiaremos este objeto y su uso en las consultas. Sus sentencias de creación, modificación y eliminación siguen perteneciendo a **DDL**.

Una vista guarda una consulta, no una copia estática de sus filas. `CREATE VIEW` define la vista y `CREATE OR REPLACE VIEW` permite sustituir su consulta. `ALTER VIEW` puede cambiar su nombre y `DROP VIEW` elimina la vista sin borrar las tablas consultadas.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE [ OR REPLACE ] VIEW [esquema.]nombre_vista</code><br/><code>    [ (columna [, ...]) ]</code><br/><code>    AS consulta;</code></td></tr>
    <tr><td><code>ALTER VIEW [esquema.]nombre_vista RENAME TO nuevo_nombre;</code></td></tr>
    <tr><td><code>DROP VIEW [ IF EXISTS ] [esquema.]nombre [, ...]</code><br/><code>    [ CASCADE | RESTRICT ];</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    **`CREATE [`**

    - `OR REPLACE`: sustituye la consulta de una vista existente, manteniendo compatibles sus columnas.
    - Lista de columnas: permite asignar nombres a las columnas de salida.

    **`ALTER VIEW`**

    - `RENAME TO`: cambia el nombre de la vista.
    - Para cambiar la consulta se utiliza `CREATE OR REPLACE VIEW`.

    **`DROP VIEW`**

    - `IF EXISTS`: evita el error si no existe.
    - `RESTRICT`: impide borrar si hay dependencias (por defecto).
    - `CASCADE`: elimina también objetos dependientes.


`ALTER VIEW` **no cambia la consulta**: para eso se usa `CREATE OR REPLACE VIEW`. La lista de columnas existente debe conservar nombres, orden y tipos. Para cambiar tipos o eliminar columnas puede ser necesario borrar y recrear la vista, revisando antes sus dependencias.

Para los ejemplos **Pruébalo**, utiliza `departamentos` y `empleados` de la conexión **Empresa**, creadas en [Restricciones de DDL](../BD_PostgreSQL_DDL/restricciones.md#restricciones-de-una-columna). Si no las conservas, repite sus CREATE TABLE antes de continuar. Estos ejemplos se realizan en el orden **índices → vistas**.

!!! example practica "Pruébalo: Crear y consultar una vista"

    En **empresa**, crea una vista que muestre cada empleado junto al nombre de su departamento. Utiliza las tablas `empleados` y `departamentos` que has conservado.

    ```sql
    CREATE VIEW vista_empleados AS
    SELECT e.codigo, e.nombre, e.fecha_nacimiento, e.salario,
           d.nombre AS departamento
    FROM empleados AS e
    LEFT JOIN departamentos AS d ON d.codigo = e.codigo_departamento;

    SELECT * FROM vista_empleados ORDER BY codigo;
    ```

La consulta estará vacía porque todavía no hemos insertado datos: eso se trabajará en DML. Comprueba que la vista aparece en **Views** y revisa sus columnas. Cuando las tablas tengan datos, mostrará sus valores actuales, sin guardar una copia independiente.

!!! example practica "Pruébalo: Eliminar la vista"

    Elimina la vista y comprueba que desaparece de **Views**. Las dos tablas se conservan.

    ```sql
    DROP VIEW vista_empleados;
    ```

Conserva las cinco tablas de Empresa creadas en DDL. Eliminar la vista no elimina sus tablas ni sus relaciones.

[Practica con los ejercicios de este apartado](ejercicios_vistas.md).
