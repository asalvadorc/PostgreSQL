# 2.1 INSERT

`INSERT` permite añadir filas a una tabla de dos formas:

- **Con `VALUES`**, escribes directamente los valores de una o varias filas.
- **Con `SELECT`**, insertas las filas que devuelve una consulta.

## INSERT con VALUES

!!! quote sintaxis "Sintaxis de INSERT con VALUES"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>INSERT INTO <span class="ddl-table">tabla</span> [ (<span class="ddl-field">columna1</span> [, <span class="ddl-field">columna2</span> [, ...]]) ]</code><br/><code>    <span class="ddl-option">VALUES</span> (<span class="ddl-option">valor1</span> [, <span class="ddl-option">valor2</span> [, ...]]) [, (...)];</code></td></tr>
    </tbody>
    </table>
    </div>

    - Cada grupo de valores entre paréntesis corresponde a una fila.
    - Si omites la lista de columnas, los valores se asignan según el orden de la tabla. Si la escribes, puedes elegir el orden y las columnas en las que quieres introducir valores. Una columna omitida toma su valor por defecto o queda a `NULL` si lo admite.
    - `DEFAULT` solicita el valor por defecto. `NULL` representa un valor ausente y se escribe sin comillas.

Los corchetes indican partes opcionales.

En una tabla con una columna `SERIAL`, omite esa columna para que se genere su valor. Si escribes un código explícito, la secuencia conserva su posición.

## Ejemplos de INSERT con VALUES

!!! example practica "Pruébalo: Insertar una fila sin indicar las columnas"

    Abre un editor SQL conectado a `empresa` y crea una tabla de práctica sin claves ajenas. La utilizaremos también en los ejemplos de `DELETE` y `UPDATE`.

    ```sql
    CREATE TABLE oficinas (
        codigo SERIAL PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        responsable VARCHAR(100),
        fecha_apertura DATE,
        presupuesto NUMERIC(10,2)
    );
    ```

    Los valores se escriben en el orden de las columnas. `DEFAULT` genera el código automáticamente.

    ```sql
    INSERT INTO oficinas
    VALUES (DEFAULT, 'Central', 'Alba Ferrer', '2020-05-01', 12000.00);
    ```

!!! example practica "Pruébalo: Insertar una fila indicando las columnas"

    Añade una oficina. El código se genera y la fecha de apertura omitida queda a `NULL`.

    ```sql
    INSERT INTO oficinas (nombre, responsable, presupuesto)
    VALUES ('Norte', 'Bruno Vidal', 8000.00);
    ```

!!! example practica "Pruébalo: Insertar varias filas indicando las columnas"

    Puedes cambiar el orden de las columnas si mantienes la correspondencia con los valores.

    ```sql
    INSERT INTO oficinas (responsable, nombre, presupuesto)
    VALUES ('Clara Soler', 'Sur', 9500.00),
           ('Diego Roca', 'Este', 7000.00);
    ```

!!! example practica "Pruébalo: Indicar NULL explícitamente"

    Añade una oficina con la fecha de apertura desconocida. Escribe `NULL` sin comillas.

    ```sql
    INSERT INTO oficinas (nombre, responsable, fecha_apertura, presupuesto)
    VALUES ('Oeste', 'Elena Gil', NULL, 6500.00);
    ```

## INSERT con SELECT

!!! quote sintaxis "Sintaxis de INSERT con SELECT"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>INSERT INTO <span class="ddl-table">tabla</span> [ (<span class="ddl-field">columna1</span> [, <span class="ddl-field">columna2</span> [, ...]]) ]</code><br/><code>    <span class="ddl-option">SELECT</span> ...;</code></td></tr>
    </tbody>
    </table>
    </div>

    - `SELECT` proporciona los valores de las filas que se insertarán.
    - Las expresiones del `SELECT` se asignan por posición a las columnas de destino. Su número y sus tipos deben ser compatibles.

!!! example practica "Pruébalo: Insertar todas las filas que devuelve SELECT"

    Inserta una copia de cada oficina con un prefijo en su nombre.

    ```sql
    INSERT INTO oficinas (nombre, responsable, fecha_apertura, presupuesto)
    SELECT 'Copia de ' || nombre, responsable, fecha_apertura, presupuesto
    FROM oficinas;
    ```

!!! example practica "Pruébalo: Insertar las filas seleccionadas con WHERE"

    ```sql
    INSERT INTO oficinas (nombre, responsable, fecha_apertura, presupuesto)
    SELECT 'Revisión de ' || nombre, responsable, fecha_apertura, presupuesto
    FROM oficinas
    WHERE nombre = 'Norte';
    ```

    Se inserta una copia de la oficina Norte. En Juegos, la categoría debe existir antes que el producto, y la compra y sus productos deben existir antes que las líneas.

!!! example practica "Pruébalo: Insertar desde otra tabla"

    Inserta en `oficinas` una fila por cada proyecto registrado en la tabla `proyectos` de Empresa. El nombre de cada oficina se forma con el nombre del proyecto y su presupuesto inicial será de 5000 euros. Si `proyectos` está vacía, la consulta no insertará filas.

    ```sql
    INSERT INTO oficinas (nombre, presupuesto)
    SELECT 'Oficina de ' || nombre, 5000.00
    FROM proyectos;
    ```

**Resultado en DBeaver**

Si la tabla `proyectos` estaba vacía, al terminar las pruebas verás estas 11 filas en la pestaña **Datos** de `oficinas`.

![Las 11 filas de oficinas en Empresa tras ejecutar los ejemplos de INSERT](oficinas-insert.png)

[Continúa con DELETE](delete.md).


