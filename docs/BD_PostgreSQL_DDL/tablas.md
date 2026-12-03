---
hide:
  - toc
---

# CREATE TABLE

`CREATE TABLE` crea una tabla y define sus columnas, tipos de datos, valores por defecto y restricciones. La tabla se crea vacía, preparada para insertar datos más adelante.

!!! quote sintaxis "Sintaxis básica"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>CREATE TABLE <span class="ddl-table">tabla</span></code><br><code> ( <span class="ddl-field">campo1</span> <span class="ddl-type">tipo [(tamaño)]</span> <span class="ddl-default">[DEFAULT valor]</span> <span class="ddl-constraint">[restriccion1] [restriccion2]</span> [...]</code><br><code> [, <span class="ddl-field">campo2</span> <span class="ddl-type">tipo [(tamaño)]</span> <span class="ddl-default">[DEFAULT valor]</span> <span class="ddl-constraint">[restriccion1] [restriccion2]</span>[...]</code><br><code> [, ...]]</code><br><code> [, <span class="ddl-constraint">restriccion_multiple1</span> [, ...]] )</code></td></tr>
    </tbody></table>
    </div>

    **Opciones**

    - <code class="ddl-table">tabla</code>: nombre de la tabla que se va a crear.
    - <code class="ddl-field">campo1</code>, <code class="ddl-field">campo2</code>: nombres de las columnas.
    - <code class="ddl-type">tipo [(tamaño)]</code>: tipo de dato y, cuando corresponda, su tamaño o precisión.
    - <code class="ddl-default">DEFAULT valor</code>: valor que se aplica si se omite la columna.
    - <code class="ddl-constraint">restriccion1</code>, <code class="ddl-constraint">restriccion2</code>, etc.: restricciones de columna, como <code><span class="ddl-constraint">NOT NULL</span></code>, <code><span class="ddl-constraint">PRIMARY KEY</span></code>, <code><span class="ddl-constraint">UNIQUE</span></code>, <code><span class="ddl-constraint">CHECK</span></code> o <code><span class="ddl-constraint">REFERENCES</span></code>.
    - <code class="ddl-constraint">restriccion_multiple1</code>: restricción de tabla, escrita después de las columnas y separada por comas.

!!! note "Apunte"

    Los corchetes indican partes opcionales y `...` indica que pueden añadirse más columnas o restricciones.

    Las columnas se separan por comas. Usa identificadores sin espacios, acentos ni comillas.

Vamos a comenzar la construcción progresiva de **Empresa**, presentada en la introducción. A continuación, para practicar la creación de tablas, crearemos **departamentos** y **empleados** dentro de la base de datos **empresa**. Un departamento puede tener varios empleados: la relación será **1:N**. Empezaremos con tablas sin restricciones y, en el siguiente apartado, incorporaremos las claves y las reglas de validación.

![Esquema de departamentos y empleados con una relación uno a muchos mediante codigo_departamento](../departamentos-empleados-relacion.png){ width="800" }

!!! example practica "Pruébalo: Crear tablas sin restricciones"

    Desde la conexión a **empresa**, ejecuta estas sentencias. Por ahora solo definimos los nombres y tipos de las columnas; todavía no añadimos claves ni otras restricciones.

    ```sql
    CREATE TABLE departamentos (
        codigo INTEGER,
        nombre VARCHAR(100)
    );

    CREATE TABLE empleados (
        codigo INTEGER,
        nombre VARCHAR(150),
        fecha_nacimiento DATE,
        salario NUMERIC(10,2),
        correo VARCHAR(150),
        codigo_departamento INTEGER
    );
    ```

    Actualiza el navegador de DBeaver y comprueba que aparecen las dos tablas. Están vacías y todavía no tienen claves primarias ni ajenas. Conserva ambas: en el apartado siguiente las volveremos a crear para incorporar restricciones.

Actualiza la conexión **Empresa** y despliega las tablas. Esta imagen orientativa muestra el estado al terminar el ejemplo:

![Árbol de Empresa con departamentos y empleados sin restricciones](../img/empresa/01-sin-restricciones.png){ width="800" }

Continúa con los [ejercicios de este apartado](ejercicios_create_table.md).
