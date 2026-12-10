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
    - Si omites la lista de columnas, los valores se asignan según el orden de la tabla. Si la escribes, puedes elegir el orden y las columnas que quieres informar. Una columna omitida toma su valor por defecto o queda a `NULL` si lo admite.
    - `DEFAULT` solicita el valor por defecto. `NULL` representa un valor ausente y se escribe sin comillas.

Los corchetes indican partes opcionales.

En una tabla con una columna `SERIAL`, omite esa columna para que se genere su valor. Si escribes un código explícito, la secuencia conserva su posición.

## Ejemplos de INSERT con VALUES

Abre un editor SQL conectado a `empresa` y crea una tabla de práctica sin claves ajenas. La utilizaremos también en los ejemplos de `DELETE` y `UPDATE`.

```sql
CREATE TABLE departamentos_practica (
    codigo SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    director VARCHAR(100),
    fecha_inicio DATE
);
```

!!! example practica "Pruébalo: Insertar una fila sin indicar las columnas"

    Los valores se escriben en el orden de las columnas. `DEFAULT` genera el código automáticamente.

    ```sql
    INSERT INTO departamentos_practica
    VALUES (DEFAULT, 'Personal', 'Alba Ferrer', '2020-05-01');
    ```

!!! example practica "Pruébalo: Insertar una fila indicando las columnas"

    Añade un departamento. El código se genera y la fecha de inicio omitida queda a `NULL`.

    ```sql
    INSERT INTO departamentos_practica (nombre, director)
    VALUES ('Soporte', 'Bruno Vidal');
    ```

!!! example practica "Pruébalo: Insertar varias filas indicando las columnas"

    Puedes cambiar el orden de las columnas si mantienes la correspondencia con los valores.

    ```sql
    INSERT INTO departamentos_practica (director, nombre)
    VALUES ('Clara Soler', 'Ventas'),
           ('Diego Roca', 'Formación');
    ```

!!! example practica "Pruébalo: Indicar NULL explícitamente"

    Añade un departamento con la fecha de inicio desconocida. Escribe `NULL` sin comillas.

    ```sql
    INSERT INTO departamentos_practica (nombre, director, fecha_inicio)
    VALUES ('Archivo', 'Elena Gil', NULL);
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

    Inserta una copia de cada departamento de práctica con un prefijo en su nombre.

    ```sql
    INSERT INTO departamentos_practica (nombre, director, fecha_inicio)
    SELECT 'Copia de ' || nombre, director, fecha_inicio
    FROM departamentos_practica;
    ```

!!! example practica "Pruébalo: Insertar las filas seleccionadas con WHERE"

    ```sql
    INSERT INTO departamentos_practica (nombre, director, fecha_inicio)
    SELECT 'Revisión de ' || nombre, director, fecha_inicio
    FROM departamentos_practica
    WHERE nombre = 'Soporte';
    ```

    Se inserta una copia del departamento de Soporte. En Juegos, la categoría debe existir antes que el producto, y la compra y sus productos deben existir antes que las líneas.

## Ejercicios de INSERT en Juegos { #exercicis }

Abre otro editor SQL conectado a **Juegos**. Empieza con las ocho tablas de DDL vacías. Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios.

--8<-- "exercicis_de_tot_el_tema.md:insertar"

[Continúa con DELETE](delete.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
