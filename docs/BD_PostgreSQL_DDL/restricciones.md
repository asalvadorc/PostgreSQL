# Restricciones

Las restricciones definen las reglas que deben cumplir los datos de una tabla. En `CREATE TABLE` podemos declararlas sobre una columna o sobre varias columnas. Las claves ajenas permiten además mantener la coherencia entre tablas y representar la participación obligatoria en una relación.

## Tipos de restricciones

Las restricciones que utilizaremos en este tema son:

| Restricción | Función |
| --- | --- |
| <code class="ddl-constraint">PRIMARY KEY</code> | Identifica cada fila mediante una columna o una combinación de columnas. No admite duplicados ni nulos. |
| <code class="ddl-constraint">UNIQUE</code> | Impide repetir un valor o una combinación de valores. En su comportamiento habitual permite varios nulos. |
| <code class="ddl-constraint">NOT NULL</code> | Obliga a introducir un valor en la columna. |
| <code class="ddl-constraint">CHECK</code> | Exige que se cumpla una condición sobre los datos. |
| <code class="ddl-constraint">FOREIGN KEY</code> | Define una clave ajena: los valores no nulos deben existir en la clave referenciada de otra tabla o de la misma tabla. Se utiliza con <code class="ddl-constraint">REFERENCES</code>. |

<a id="la-restriccion-check"></a>

🔍 Consulta [La restricción CHECK](check.md) para conocer su sintaxis, las condiciones que admite y su comportamiento con valores nulos.

!!! note "Cómo declarar las restricciones"

    Estas reglas pueden declararse **en la definición de una columna** o **al final de la tabla**, según el tipo de restricción y las columnas a las que afecten. A continuación veremos cuáles se pueden utilizar en cada caso.

## Restricciones de una columna

Las restricciones de columna se escriben después del tipo de dato y afectan a esa columna. Pueden recibir un nombre mediante `CONSTRAINT`.

El nombre permite identificar la restricción en los mensajes de error y hacer referencia a ella, por ejemplo, para eliminarla con `ALTER TABLE`. Si se omite en una restricción como `CHECK`, `PRIMARY KEY`, `UNIQUE` o `FOREIGN KEY`, PostgreSQL genera uno automáticamente.

**A nivel de columna se utilizan:**

- <code class="ddl-constraint">PRIMARY KEY</code>.
- <code class="ddl-constraint">UNIQUE</code>.
- <code class="ddl-constraint">NOT NULL</code>.
- <code class="ddl-constraint">CHECK</code>.
- <code class="ddl-constraint">REFERENCES</code>, para definir una clave ajena de una sola columna. En esta forma no se escriben las palabras `FOREIGN KEY`.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa syntax-restricciones">
    <tbody>
    <tr><td><code>[ <span class="ddl-constraint">CONSTRAINT</span> <span class="ddl-constraint">nombre</span> ]</code><br><code>{ <span class="ddl-constraint">PRIMARY KEY</span> | <span class="ddl-constraint">UNIQUE</span> | <span class="ddl-constraint">NOT NULL</span> | <span class="ddl-constraint">CHECK</span> (<span class="ddl-constraint">condicion</span>) | <span class="ddl-constraint">REFERENCES</span> <span class="ddl-table">tabla2</span> [(<span class="ddl-field">columna1</span>)] </code><br><code>    [ <span class="ddl-constraint">ON DELETE</span> { <span class="ddl-option">CASCADE</span> | <span class="ddl-option">SET NULL</span> | <span class="ddl-option">SET DEFAULT</span> | <span class="ddl-option">RESTRICT</span> | <span class="ddl-option">NO ACTION</span> } ]</code><br><code>    [ <span class="ddl-constraint">ON UPDATE</span> { <span class="ddl-option">CASCADE</span> | <span class="ddl-option">SET NULL</span> | <span class="ddl-option">SET DEFAULT</span> | <span class="ddl-option">RESTRICT</span> | <span class="ddl-option">NO ACTION</span> } ] }</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    - <code><span class="ddl-constraint">CONSTRAINT</span></code>: asigna un nombre a la restricción.

    **Acciones de la clave ajena**

    Las cláusulas <code><span class="ddl-constraint">ON DELETE</span></code> y <code><span class="ddl-constraint">ON UPDATE</span></code> se aplican únicamente a <code><span class="ddl-constraint">REFERENCES</span></code>: indican qué hacer con las filas que contienen la clave ajena cuando se borra la fila referenciada o se modifica su clave.

    - <code><span class="ddl-option">CASCADE</span></code>: al borrar, elimina también las filas que la referencian; al actualizar la clave referenciada, actualiza los valores de sus claves ajenas.
    - <code><span class="ddl-option">SET NULL</span></code>: pone la clave ajena a NULL; sus columnas deben admitir nulos.
    - <code><span class="ddl-option">SET DEFAULT</span></code>: asigna el valor por defecto; este debe seguir cumpliendo la clave ajena.
    - <code><span class="ddl-option">RESTRICT</span></code>: impide la operación si existen filas que la referencian; su comprobación no se puede aplazar.
    - <code><span class="ddl-option">NO ACTION</span></code>: rechaza la operación si al comprobar la restricción quedan referencias sin destino. Es la acción predeterminada cuando se omite la cláusula.

!!! example practica "Pruébalo: Restricciones de columna en departamentos y empleados"

    Desde la conexión a **empresa**, recrea las dos tablas con restricciones. Como las tablas del apartado anterior están vacías, elimínalas primero; `DROP TABLE`, que estudiaremos más adelante, elimina su estructura.

    ```sql
    DROP TABLE empleados;
    DROP TABLE departamentos;

    CREATE TABLE departamentos (
        codigo INTEGER PRIMARY KEY, -- Restricción de columna: PRIMARY KEY
        nombre VARCHAR(100) NOT NULL UNIQUE -- Restricciones de columna: NOT NULL y UNIQUE
    );

    CREATE TABLE empleados (
        codigo INTEGER PRIMARY KEY, -- Restricción de columna: PRIMARY KEY
        nombre VARCHAR(150) NOT NULL, -- Restricción de columna: NOT NULL
        fecha_nacimiento DATE,
        salario NUMERIC(10,2) DEFAULT 0 CONSTRAINT ck_empleados_salario CHECK (salario >= 0), -- CHECK con nombre
        correo VARCHAR(150) UNIQUE, -- Restricción de columna: UNIQUE
        codigo_departamento INTEGER REFERENCES departamentos(codigo) -- Restricción de columna: REFERENCES
    );
    ```

    La restricción del salario se llama `ck_empleados_salario`. Las claves y restricciones declaradas sin nombre reciben uno generado por PostgreSQL. En DBeaver puedes consultar sus nombres en la sección **Restricciones** de cada tabla.

    Crea primero `departamentos`, porque `empleados.codigo_departamento` referencia a su clave primaria. Un departamento puede tener varios empleados. Conserva ambas tablas para los siguientes ejemplos.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa después de añadir restricciones de columna: dos tablas, dos PK y una FK](../img/empresa/02-restricciones-columna.png){ width="800" }


#### Incorporar los proyectos de Empresa

Un departamento controla varios proyectos y cada proyecto pertenece a un único departamento. Después de recrear las dos primeras tablas, añadimos la tercera tabla de Empresa.

!!! example practica "Pruébalo: Crear proyectos con restricciones de columna"

    En **empresa**, ejecuta:

    ```sql
    CREATE TABLE proyectos (
        codigo INTEGER PRIMARY KEY, -- Restricción de columna: PRIMARY KEY
        nombre VARCHAR(100) NOT NULL UNIQUE, -- Restricciones de columna: NOT NULL y UNIQUE
        codigo_departamento INTEGER NOT NULL REFERENCES departamentos(codigo) -- Restricciones de columna: NOT NULL y REFERENCES
    );
    ```

    Conserva `proyectos`: la utilizaremos al crear la relación N:M con empleados.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa con departamentos, empleados y proyectos: tres PK y dos FK](../img/empresa/03-proyectos.png){ width="800" }


## Restricciones de tabla

Las restricciones de tabla permiten definir claves que abarcan varias columnas y condiciones que relacionan distintos campos. Se incluyen dentro de `CREATE TABLE`, separadas de las definiciones de columna mediante comas.

**A nivel de tabla se utilizan:**

- <code class="ddl-constraint">PRIMARY KEY (columnas)</code>.
- <code class="ddl-constraint">UNIQUE (columnas)</code>.
- <code class="ddl-constraint">FOREIGN KEY (columnas) REFERENCES tabla (columnas)</code>.
- <code class="ddl-constraint">CHECK (condicion)</code>.

En PostgreSQL 17, **`NOT NULL` se declara únicamente en la columna**.

!!! note "¿Cuándo es obligatorio utilizar una restricción de tabla?"

    Cuando una **PRIMARY KEY**, **UNIQUE** o **FOREIGN KEY** afecta a **varias columnas**, hay que declararla como restricción de tabla. Así la regla se aplica a la combinación de campos:

    - `PRIMARY KEY (codigo_empleado, nombre)`: identifica cada familiar mediante la combinación de empleado y nombre.
    - `UNIQUE (codigo_departamento, nombre)`: impide repetir la pareja, aunque cada valor por separado pueda repetirse.
    - `FOREIGN KEY (campo1, campo2) REFERENCES otra_tabla (clave1, clave2)`: referencia una clave formada por dos columnas.

    Para un **CHECK que compara varias columnas**, también lo declararemos a nivel de tabla, por ejemplo: `CHECK (stock >= stock_minimo)`. PostgreSQL permite escribirlo en una columna, pero la forma de tabla expresa mejor que la condición relaciona varios campos.

    Si la regla afecta a una sola columna, normalmente puede declararse en esa columna o a nivel de tabla, salvo `NOT NULL`, que en PostgreSQL 17 debe declararse en la columna.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa syntax-restricciones">
    <tbody>
    <tr><td><code>[ <span class="ddl-constraint">CONSTRAINT</span> <span class="ddl-constraint">nombre</span> ]</code><br/><code>{ { <span class="ddl-constraint">PRIMARY KEY</span> | <span class="ddl-constraint">UNIQUE</span> | <span class="ddl-constraint">FOREIGN KEY</span> } (<span class="ddl-field">columna1</span> [, <span class="ddl-field">columna2</span>, ...])</code><br/><code>    [ <span class="ddl-constraint">REFERENCES</span> <span class="ddl-table">tabla2</span> [ (<span class="ddl-field">columna_ref1</span> [, <span class="ddl-field">columna_ref2</span>, ...]) ] ]</code><br/><code>    [ <span class="ddl-constraint">ON DELETE</span> { <span class="ddl-option">CASCADE</span> | <span class="ddl-option">SET NULL</span> | <span class="ddl-option">SET DEFAULT</span> | <span class="ddl-option">RESTRICT</span> | <span class="ddl-option">NO ACTION</span> } ]</code><br/><code>    [ <span class="ddl-constraint">ON UPDATE</span> { <span class="ddl-option">CASCADE</span> | <span class="ddl-option">SET NULL</span> | <span class="ddl-option">SET DEFAULT</span> | <span class="ddl-option">RESTRICT</span> | <span class="ddl-option">NO ACTION</span> } ]</code><br/><code>| <span class="ddl-constraint">CHECK</span> (<span class="ddl-constraint">condicion</span>) }</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    - <code><span class="ddl-constraint">CONSTRAINT</span></code>: asigna un nombre a la restricción.
    - <code><span class="ddl-constraint">REFERENCES</span></code>: indica la tabla y las columnas referenciadas; se utiliza con <code><span class="ddl-constraint">FOREIGN KEY</span></code>.
    - <code><span class="ddl-constraint">ON DELETE</span> / <span class="ddl-constraint">ON UPDATE</span></code>: acciones de la clave ajena al borrar o actualizar la fila referenciada. Si se omiten, se aplica <code>NO ACTION</code>.
    - <code><span class="ddl-constraint">CHECK</span></code>: lleva su condición entre paréntesis, sin añadir otra lista de columnas.


!!! warning "NOT NULL se declara en la columna"

    En **PostgreSQL 17**, `NOT NULL` no se puede declarar como restricción de tabla. Debe escribirse en la definición de cada columna que sea obligatoria, por ejemplo: `nombre VARCHAR(100) NOT NULL`.

    No utilices `NOT NULL (nombre)` como una restricción separada al final de `CREATE TABLE`.



**La misma tabla con restricciones de columna y de tabla**

Las dos definiciones siguientes crean `empleados` con las mismas reglas que en el ejemplo anterior. En la izquierda, las restricciones se escriben junto a cada columna; en la derecha, la PK, el UNIQUE, el CHECK y la FK se declaran al final de la tabla.

<div class="ddl-compare-wrap">
<table class="ddl-compare">
<thead><tr><th>Restricciones de columna</th><th>Restricciones de tabla</th></tr></thead>
<tbody><tr><td><pre><code>CREATE TABLE <span class="ddl-table">empleados</span> (
    <span class="ddl-field">codigo</span> <span class="ddl-type">INTEGER</span> <span class="ddl-constraint">PRIMARY KEY</span>,
    <span class="ddl-field">nombre</span> <span class="ddl-type">VARCHAR(150)</span> <span class="ddl-constraint">NOT NULL</span>,
    <span class="ddl-field">fecha_nacimiento</span> <span class="ddl-type">DATE</span>,
    <span class="ddl-field">salario</span> <span class="ddl-type">NUMERIC(10,2)</span> <span class="ddl-default">DEFAULT 0</span>
        <span class="ddl-constraint">CHECK</span> (<span class="ddl-field">salario</span> &gt;= 0),
    <span class="ddl-field">correo</span> <span class="ddl-type">VARCHAR(150)</span> <span class="ddl-constraint">UNIQUE</span>,
    <span class="ddl-field">codigo_departamento</span> <span class="ddl-type">INTEGER</span>
        <span class="ddl-constraint">REFERENCES</span> <span class="ddl-table">departamentos</span>(<span class="ddl-field">codigo</span>)
);</code></pre></td><td><pre><code>CREATE TABLE <span class="ddl-table">empleados</span> (
    <span class="ddl-field">codigo</span> <span class="ddl-type">INTEGER</span>,
    <span class="ddl-field">nombre</span> <span class="ddl-type">VARCHAR(150)</span> <span class="ddl-constraint">NOT NULL</span>,
    <span class="ddl-field">fecha_nacimiento</span> <span class="ddl-type">DATE</span>,
    <span class="ddl-field">salario</span> <span class="ddl-type">NUMERIC(10,2)</span> <span class="ddl-default">DEFAULT 0</span>,
    <span class="ddl-field">correo</span> <span class="ddl-type">VARCHAR(150)</span>,
    <span class="ddl-field">codigo_departamento</span> <span class="ddl-type">INTEGER</span>,
    <span class="ddl-constraint">PRIMARY KEY</span> (<span class="ddl-field">codigo</span>),
    <span class="ddl-constraint">CHECK</span> (<span class="ddl-field">salario</span> &gt;= 0),
    <span class="ddl-constraint">UNIQUE</span> (<span class="ddl-field">correo</span>),
    <span class="ddl-constraint">FOREIGN KEY</span> (<span class="ddl-field">codigo_departamento</span>)
        <span class="ddl-constraint">REFERENCES</span> <span class="ddl-table">departamentos</span>(<span class="ddl-field">codigo</span>)
);</code></pre></td></tr></tbody>
</table>
</div>

En ambas versiones, **`NOT NULL` permanece en la definición de `nombre`** y `DEFAULT` junto a `salario`. La FK exige que exista previamente `departamentos` con su clave primaria.

Esta comparación es una referencia: **no vuelvas a crear `empleados` si ya existe**. Conserva las tablas que has construido y continúa con el ejemplo de Familiares.

Para practicar una **clave primaria compuesta**, crearemos una tabla nueva: **familiares**. Guardará los familiares de cada empleado. Conservaremos `departamentos` y `empleados` tal como están; **no añadiremos ninguna columna a empleados**.

La PK de `familiares` será **`(codigo_empleado, nombre)`**. Un empleado puede tener varios familiares y el mismo nombre puede aparecer para distintos empleados; lo que no podrá repetirse será la combinación de código de empleado y nombre del familiar.

![Empleados y familiares con clave primaria compuesta por codigo_empleado y nombre en familiares](../empleados-familiares-pk-compuesta.png){ width="800" }

!!! example practica "Pruébalo: Familiares de un empleado"

    Desde la conexión a **empresa**, crea `familiares` después de haber creado `empleados`:

    ```sql
    CREATE TABLE familiares (
        codigo_empleado INTEGER,
        nombre VARCHAR(100),
        parentesco VARCHAR(30) NOT NULL, -- Restricción de columna: NOT NULL
        fecha_nacimiento DATE,
        CONSTRAINT pk_familiares PRIMARY KEY (codigo_empleado, nombre), -- Restricción de tabla: PRIMARY KEY compuesta
        CONSTRAINT fk_familiares_empleados FOREIGN KEY (codigo_empleado) -- Restricción de tabla: FOREIGN KEY
            REFERENCES empleados(codigo),
        CONSTRAINT ck_familiares_parentesco -- Restricción de tabla: CHECK
            CHECK (parentesco IN ('hijo', 'hija', 'conyuge', 'otro'))
    );
    ```

La clave primaria está formada por `codigo_empleado` y `nombre`. Ambos campos son obligatorios y no pueden aparecer juntos en más de una fila. La FK exige que cada familiar pertenezca a un empleado existente. `CHECK` limita los valores de parentesco. Las restricciones de tabla se escriben separadas de las columnas, aunque algunas, como `CHECK`, solo afecten a un campo. En este ejemplo se han asignado nombres a las restricciones con `CONSTRAINT`, aunque hacerlo es opcional; si se omiten, PostgreSQL genera los nombres.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa después de crear familiares con su PK compuesta: cuatro tablas y tres FK](../img/empresa/04-familiares.png){ width="800" }


#### Participación de empleados en proyectos

En el modelo relacional, la relación N:M se transforma en **`trabaja`**. Cada fila indica cuántas horas semanales dedica un empleado a un proyecto. La pareja empleado–proyecto no puede repetirse.

!!! example practica "Pruébalo: Crear la tabla trabaja"

    En **empresa**, conserva las tablas anteriores y ejecuta:

    ```sql
    CREATE TABLE trabaja (
        codigo_empleado INTEGER,
        codigo_proyecto INTEGER,
        horas NUMERIC(4,1) NOT NULL, -- Restricción de columna: NOT NULL
        CONSTRAINT pk_trabaja PRIMARY KEY (codigo_empleado, codigo_proyecto), -- Restricción de tabla: PRIMARY KEY compuesta
        CONSTRAINT fk_trabaja_empleados FOREIGN KEY (codigo_empleado) -- Restricción de tabla: FOREIGN KEY
            REFERENCES empleados(codigo),
        CONSTRAINT fk_trabaja_proyectos FOREIGN KEY (codigo_proyecto) -- Restricción de tabla: FOREIGN KEY
            REFERENCES proyectos(codigo),
        CONSTRAINT ck_trabaja_horas CHECK (horas > 0 AND horas <= 40) -- Restricción de tabla: CHECK
    );
    ```

    Actualiza DBeaver: ya deben aparecer `departamentos`, `empleados`, `proyectos`, `familiares` y `trabaja`. Conserva las cinco tablas.

La PK compuesta hace obligatorios ambos códigos y las FK garantizan que existan el empleado y el proyecto. La regla del modelo «todo proyecto tiene al menos un empleado» **no queda garantizada solo con estas claves**; requiere un control adicional que no implementaremos en estos ejemplos.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Empresa con la tabla trabaja y sus dos FK: cinco tablas y cinco FK](../img/empresa/05-trabaja.png){ width="800" }


Continúa con los [ejercicios de este apartado](ejercicios_restricciones.md).
