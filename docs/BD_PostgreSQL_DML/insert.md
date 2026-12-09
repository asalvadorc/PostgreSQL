# 2.1 INSERT

`INSERT` permite añadir filas a una tabla de dos formas:

- **Con `VALUES`**, escribes directamente los valores de una o varias filas.
- **Con `SELECT`**, insertas las filas que devuelve una consulta.

## INSERT con VALUES

!!! quote sintaxis "Sintaxis de INSERT con VALUES"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>INSERT INTO <span class="ddl-table">tabla</span> [(<span class="ddl-field">columna1</span>, <span class="ddl-field">columna2</span>, ...)]</code><br/><code><span class="ddl-option">VALUES</span> (<span class="ddl-option">valor1</span>, <span class="ddl-option">valor2</span>, ...) [, (<span class="ddl-option">otro_valor1</span>, <span class="ddl-option">otro_valor2</span>, ...)]</code><br/><code>[<span class="ddl-option">RETURNING</span> <span class="ddl-field">columna</span>, ...];</code></td></tr>
    </tbody>
    </table>
    </div>

    - Cada grupo de valores entre paréntesis corresponde a una fila.
    - La lista de columnas fija el orden de los valores. Una columna omitida toma su valor por defecto o queda a `NULL` si lo admite.
    - `DEFAULT` solicita el valor por defecto. `NULL` representa un valor ausente y se escribe sin comillas.
    - `RETURNING` devuelve los valores de las filas insertadas, incluida la clave generada.

Los corchetes indican partes opcionales.

En Juegos, omite la clave `SERIAL` y recupera el código generado con `RETURNING`. Si escribes un código explícito, la secuencia conserva su posición.

## Ejemplos de INSERT con VALUES

Abre un editor SQL conectado a `empresa` y comprueba la conexión con `SELECT current_database();`. Utilizarás las tablas de Empresa que creaste en DDL. Comienza con `BEGIN;` y mantén el mismo editor para los ejemplos de `DELETE` y `UPDATE`.

### Primer departamento y su directora

Al partir de Empresa vacía, el primer empleado y su departamento se insertan en una misma sentencia. El empleado debe pertenecer a un departamento y el departamento debe tener un director. En esta variante, `WITH` recoge el resultado de `RETURNING` para que el segundo `INSERT` pueda utilizarlo.

!!! quote sintaxis "Sintaxis de INSERT con WITH y RETURNING"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">WITH</span> <span class="ddl-table">filas_nuevas</span> AS (</code><br/><code>    INSERT INTO <span class="ddl-table">primera_tabla</span> (<span class="ddl-field">columna1</span>, <span class="ddl-field">columna2</span>)</code><br/><code>    <span class="ddl-option">VALUES</span> (<span class="ddl-option">valor1</span>, <span class="ddl-option">valor2</span>)</code><br/><code>    <span class="ddl-option">RETURNING</span> <span class="ddl-field">columna1</span></code><br/><code>)</code><br/><code>INSERT INTO <span class="ddl-table">segunda_tabla</span> (<span class="ddl-field">columna_relacionada</span>)</code><br/><code><span class="ddl-option">SELECT</span> <span class="ddl-field">columna1</span> FROM <span class="ddl-table">filas_nuevas</span>;</code></td></tr>
    </tbody>
    </table>
    </div>

    - `WITH` da un nombre al resultado de la primera inserción.
    - `RETURNING` indica qué valores puede consultar el segundo `INSERT`.

!!! example practica "Pruébalo: Insertar el primer departamento y su directora"

    El bloque inserta a Alba y entrega su código al `INSERT` que crea el departamento.

    ```sql
    WITH nueva_directora AS (
        INSERT INTO empleados
            (codigo, dni, nombre, fecha_nacimiento, salario, codigo_departamento)
        VALUES (101, '12345678Z', 'Alba Ferrer', DATE '1995-03-12', 1500, 6)
        RETURNING codigo
    )
    INSERT INTO departamentos
        (codigo, nombre, codigo_director, fecha_inicio_direccion)
    SELECT 6, 'Soporte', codigo, CURRENT_DATE
    FROM nueva_directora;
    ```

!!! example practica "Pruébalo: Insertar una fila y varias filas"

    Con el departamento ya creado, puedes insertar un empleado en una sentencia y dos más en otra. Las fechas de nacimiento omitidas quedan a `NULL`.

    ```sql
    INSERT INTO empleados (codigo, dni, nombre, salario, codigo_departamento)
    VALUES (102, '12345679S', 'Bruno Vidal', 1650, 6);

    INSERT INTO empleados (codigo, dni, nombre, salario, codigo_departamento)
    VALUES (103, '12345680F', 'Clara Soler', 1850, 6),
           (104, '12345681P', 'Diego Roca', 1600, 6);

    SELECT codigo, nombre, fecha_nacimiento, salario, codigo_departamento
    FROM empleados
    WHERE codigo_departamento = 6
    ORDER BY codigo;
    ```

## INSERT con SELECT

!!! quote sintaxis "Sintaxis de INSERT con SELECT"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>INSERT INTO <span class="ddl-table">tabla_destino</span> [(<span class="ddl-field">columna1</span>, <span class="ddl-field">columna2</span>, ...)]</code><br/><code><span class="ddl-option">SELECT</span> <span class="ddl-option">expresion1</span>, <span class="ddl-option">expresion2</span>, ...</code><br/><code>FROM <span class="ddl-table">tabla_origen</span></code><br/><code>[<span class="ddl-constraint">WHERE</span> <span class="ddl-option">condicion</span>]</code><br/><code>[<span class="ddl-option">RETURNING</span> <span class="ddl-field">columna</span>, ...];</code></td></tr>
    </tbody>
    </table>
    </div>

    - `SELECT` proporciona los valores de las filas que se insertarán.
    - Las expresiones del `SELECT` se asignan por posición a las columnas de destino. Su número y sus tipos deben ser compatibles.

!!! example practica "Pruébalo: Insertar un proyecto con SELECT"

    ```sql
    INSERT INTO proyectos (codigo, nombre, codigo_departamento)
    SELECT 201, 'Inventario', codigo
    FROM departamentos
    WHERE nombre = 'Soporte'
    RETURNING codigo, nombre, codigo_departamento;
    ```

    El proyecto queda vinculado al departamento encontrado por el `SELECT`. Cuando una tabla referencia a otra, normalmente se insertan primero las filas referenciadas. En Juegos, la categoría debe existir antes que el producto, y la compra y sus productos deben existir antes que las líneas.

## Ejercicios de INSERT en Juegos { #exercicis }

Abre otro editor SQL conectado a **Juegos**. Empieza con las ocho tablas de DDL vacías. Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios.

--8<-- "exercicis_de_tot_el_tema.md:insertar"

[Continúa con DELETE](delete.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
