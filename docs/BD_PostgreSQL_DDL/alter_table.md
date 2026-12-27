# ALTER TABLE

`ALTER TABLE` modifica la estructura de una tabla existente: permite añadir, eliminar o modificar columnas y restricciones.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><strong>Acciones sobre columnas</strong><br><br><code>ALTER TABLE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">tabla</span></code><br><code> { <span class="ddl-option">ADD COLUMN</span> <span class="ddl-field">columna</span> <span class="ddl-type">tipo [(tamaño)]</span></code><br><code>       [ <span class="ddl-default">DEFAULT</span> <span class="ddl-default">valor</span> ] [ <span class="ddl-constraint">restricciones_de_columna</span> ]</code><br><code> | <span class="ddl-option">ALTER COLUMN</span> <span class="ddl-field">columna</span> <span class="ddl-option">TYPE</span> <span class="ddl-type">tipo [(tamaño)]</span></code><br><code> | <span class="ddl-option">ALTER COLUMN</span> <span class="ddl-field">columna</span> { <span class="ddl-default">SET DEFAULT</span> <span class="ddl-default">valor</span> | <span class="ddl-default">DROP DEFAULT</span> }</code><br><code> | <span class="ddl-option">ALTER COLUMN</span> <span class="ddl-field">columna</span> { <span class="ddl-constraint">SET NOT NULL</span> | <span class="ddl-constraint">DROP NOT NULL</span> }</code><br><code> | <span class="ddl-option">RENAME COLUMN</span> <span class="ddl-field">columna</span> <span class="ddl-option">TO</span> <span class="ddl-field">nuevo_nombre</span></code><br><code> | <span class="ddl-option">DROP COLUMN</span> <span class="ddl-field">columna</span> };</code></td></tr>
    <tr><td><strong>Acciones sobre restricciones de tabla</strong><br><br><code>ALTER TABLE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">tabla</span></code><br><code> { <span class="ddl-option">ADD</span> [ <span class="ddl-constraint">CONSTRAINT</span> <span class="ddl-constraint">nombre_restriccion</span> ] <span class="ddl-constraint">restriccion_de_tabla</span></code><br><code> | <span class="ddl-constraint">DROP CONSTRAINT</span> <span class="ddl-constraint">nombre_restriccion</span> };</code></td></tr>
    <tr><td><strong>Cambiar el nombre de la tabla</strong><br><br><code>ALTER TABLE [<span class="ddl-table">esquema</span>.]<span class="ddl-table">tabla</span></code><br><code>    <span class="ddl-option">RENAME TO</span> <span class="ddl-table">nuevo_nombre_tabla</span>;</code></td></tr>
    </tbody></table>
    </div>

    **Acciones sobre columnas**

    - <code><span class="ddl-option">ADD COLUMN</span></code>: añade una columna con su tipo y, opcionalmente, un valor por defecto y restricciones de columna.
    - <code><span class="ddl-option">ALTER COLUMN ... TYPE</span></code>: cambia el tipo de dato o su tamaño.
    - <code><span class="ddl-default">SET DEFAULT / DROP DEFAULT</span></code>: establece o elimina el valor por defecto de la columna.
    - <code><span class="ddl-constraint">SET NOT NULL / DROP NOT NULL</span></code>: exige un valor en la columna o permite que admita nulos.
    - <code><span class="ddl-option">RENAME COLUMN ... TO</span></code>: cambia el nombre de una columna.
    - <code><span class="ddl-option">DROP COLUMN</span></code>: elimina una columna.

    **Acciones sobre restricciones de tabla**

    - <code><span class="ddl-constraint">ADD [CONSTRAINT nombre_restriccion]</span></code>: añade una restricción de tabla, como PRIMARY KEY, UNIQUE, FOREIGN KEY o CHECK. El nombre es opcional.
    - <code><span class="ddl-constraint">DROP CONSTRAINT</span></code>: elimina una restricción por su nombre.

    **Acciones sobre la tabla**

    - <code><span class="ddl-option">RENAME TO</span></code>: cambia el nombre de la tabla.

    Elige una alternativa del grupo correspondiente para cada sentencia. Los nombres de columnas y restricciones deben corresponder a los de la tabla.

Antes de añadir una restricción, los datos existentes deben cumplirla. Para cambiar la definición de un `CHECK` o una clave ajena, se elimina la restricción y se crea de nuevo. Consulta [La restricción CHECK](check.md) para revisar las condiciones que admite.

!!! example practica "Pruébalo: Modificar una tabla"

    Desde **empresa**, ejecuta las sentencias una a una y observa los cambios en `empleados`.

    ```sql
    ALTER TABLE empleados ADD COLUMN activo BOOLEAN DEFAULT TRUE;
    ALTER TABLE empleados ALTER COLUMN nombre TYPE VARCHAR(200);
    ALTER TABLE empleados ALTER COLUMN salario SET DEFAULT 1200;
    ALTER TABLE empleados ALTER COLUMN salario SET NOT NULL; -- Restricción de columna: NOT NULL
    ALTER TABLE empleados ADD CONSTRAINT ck_empleados_salario_maximo CHECK (salario <= 10000); -- Restricción de tabla: CHECK
    ALTER TABLE empleados RENAME COLUMN activo TO en_activo;
    ALTER TABLE empleados DROP COLUMN en_activo;
    ALTER TABLE empleados DROP CONSTRAINT ck_empleados_salario_maximo; -- Elimina la restricción de tabla CHECK
    ```



??? info "Las mismas operaciones agrupadas"

    Puedes reunir varias acciones sobre **la misma tabla** en una sola sentencia `ALTER TABLE`, separándolas por comas. El punto y coma se escribe al terminar la sentencia.

    Esta versión es una **alternativa al ejemplo anterior** y deja la tabla en el mismo estado final. Si ya ejecutaste las sentencias individuales, no vuelvas a ejecutar estos bloques sobre la misma tabla.

    ```sql
    ALTER TABLE empleados
        ADD COLUMN activo BOOLEAN DEFAULT TRUE,
        ALTER COLUMN nombre TYPE VARCHAR(200),
        ALTER COLUMN salario SET DEFAULT 1200,
        ALTER COLUMN salario SET NOT NULL, -- Restricción de columna: NOT NULL
        ADD CONSTRAINT ck_empleados_salario_maximo
            CHECK (salario <= 10000); -- Restricción de tabla: CHECK
    ```

    **RENAME se ejecuta en una sentencia independiente**, tanto para cambiar el nombre de una columna como el de una tabla:

    ```sql
    ALTER TABLE empleados RENAME COLUMN activo TO en_activo;
    ```

    Las dos eliminaciones también pueden agruparse:

    ```sql
    ALTER TABLE empleados
        DROP COLUMN en_activo,
        DROP CONSTRAINT ck_empleados_salario_maximo; -- Elimina la restricción de tabla CHECK
    ```

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa después de modificar empleados: nombre varchar(200), salario obligatorio y sin la columna temporal](../img/empresa/06-alter-columnas.png){ width="800" }

## Completar las relaciones de Empresa

![Diagrama de DBeaver con las relaciones entre empleados, departamentos, proyectos, trabaja y familiares](empresa-relaciones.png)

Ya tenemos las cinco tablas. Ahora incorporaremos los datos personales que faltan, exigiremos que cada empleado pertenezca a un departamento y añadiremos el supervisor y el director de departamento, como en el modelo relacional. Ejecuta este bloque después del ejemplo anterior, mientras las tablas siguen vacías.

!!! example practica "Pruébalo: Completar Empresa con ALTER TABLE"

    Desde **empresa**, ejecuta en este orden:

    ```sql
    ALTER TABLE empleados ADD COLUMN dni VARCHAR(9) NOT NULL UNIQUE; -- Restricciones de columna: NOT NULL y UNIQUE
    ALTER TABLE empleados ADD COLUMN direccion VARCHAR(200);
    ALTER TABLE empleados ADD COLUMN telefono VARCHAR(20);
    ALTER TABLE empleados ALTER COLUMN codigo_departamento SET NOT NULL; -- Restricción de columna: NOT NULL
    ALTER TABLE empleados ADD COLUMN codigo_supervisor INTEGER;
    ALTER TABLE empleados ADD CONSTRAINT fk_empleados_supervisor -- Restricción de tabla: FOREIGN KEY reflexiva
        FOREIGN KEY (codigo_supervisor) REFERENCES empleados(codigo);

    ALTER TABLE departamentos ADD COLUMN codigo_director INTEGER NOT NULL UNIQUE; -- Restricciones de columna: NOT NULL y UNIQUE
    ALTER TABLE departamentos ADD COLUMN fecha_inicio_direccion DATE NOT NULL; -- Restricción de columna: NOT NULL
    ALTER TABLE departamentos ADD CONSTRAINT fk_departamentos_director -- Restricción de tabla: FOREIGN KEY
        FOREIGN KEY (codigo_director) REFERENCES empleados(codigo);
    ```

    El supervisor puede ser nulo. El director es obligatorio y único: cada departamento tiene un director y un empleado dirige como máximo un departamento. La fecha indica cuándo empezó a dirigirlo.

Departamentos y empleados se referencian mutuamente. Por eso hemos creado primero las tablas y añadido la FK del director al final. Al insertar datos en DML habrá que tener en cuenta esta dependencia: crear el departamento con su director y el empleado con su departamento requiere planificar la carga; no basta con elegir una tabla primero. Por ahora **conserva la estructura vacía**.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Estructura completa de Empresa: cinco tablas, cinco PK y siete FK, incluido supervisor y director](../img/empresa/07-empresa-completa.png){ width="800" }

Continúa con los [ejercicios de este apartado](ejercicios_alter_table.md).
