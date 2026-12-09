# 2. Consultas de actualización (DML)

Realiza los ejemplos en **Empresa** y los [ejercicios](#exercicis) en **Juegos**. Comprueba la conexión activa con `SELECT current_database();` antes de ejecutar cada bloque.

## Preparar los ejemplos en Empresa

Abre un editor SQL conectado a `empresa` y ejecuta la preparación una vez. Mantén abierto ese editor para los tres apartados. Las tablas temporales reproducen columnas y tipos del modelo. Los códigos de departamento se usan como valores de prueba en esas tablas.

```sql
BEGIN;

CREATE TEMP TABLE empleados_practica AS
SELECT codigo, nombre, fecha_nacimiento, salario, codigo_departamento
FROM empleados WITH NO DATA;

CREATE TEMP TABLE empleados_seleccion AS
SELECT codigo, nombre, fecha_nacimiento, salario, codigo_departamento
FROM empleados WITH NO DATA;
```

Al terminar los ejemplos, ejecuta `ROLLBACK;` en el mismo editor. La transacción revierte los cambios y elimina las tablas temporales creadas en ella.

## 2.1 INSERT

`INSERT` añade filas con valores escritos directamente o con datos devueltos por un `SELECT`.

### Insertar una o varias filas con VALUES

```sql
INSERT INTO tabla (columna1, columna2)
VALUES (valor1, valor2), (otro_valor1, otro_valor2);
```

Cada grupo de valores corresponde a una fila. Escribe la lista de columnas para fijar su orden y dejar que las columnas omitidas tomen su valor por defecto o `NULL` si lo admiten. Para solicitar un valor por defecto de forma explícita escribe `DEFAULT`. `NULL` representa un valor ausente y se escribe sin comillas.

Inserta primero una persona con su fecha de nacimiento y luego dos cuyas fechas se desconocen.

```sql
INSERT INTO empleados_practica
    (codigo, nombre, fecha_nacimiento, salario, codigo_departamento)
VALUES (101, 'Alba Ferrer', DATE '1995-03-12', 1500, 6);

INSERT INTO empleados_practica (codigo, nombre, salario, codigo_departamento)
VALUES (102, 'Bruno Vidal', 1650, 6),
       (103, 'Clara Soler', 1850, 7);

SELECT codigo, nombre, fecha_nacimiento, salario, codigo_departamento
FROM empleados_practica
ORDER BY codigo;
```

### Insertar con una clave SERIAL

En Empresa, crea una tabla temporal con los campos de identificación de `proyectos` para comprobar cómo se genera una clave. Ejecuta las tres inserciones en este orden.

```sql
CREATE TEMP TABLE proyectos_practica (
    codigo SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

INSERT INTO proyectos_practica (nombre)
VALUES ('Inventario') RETURNING codigo, nombre;

INSERT INTO proyectos_practica (codigo, nombre)
VALUES (900, 'Archivo') RETURNING codigo, nombre;

INSERT INTO proyectos_practica (nombre)
VALUES ('Formación') RETURNING codigo, nombre;
```

Se obtienen los códigos `1`, `900` y `2`. Escribir `900` explícitamente no hace avanzar la secuencia. En los ejercicios de Juegos, omite la clave `SERIAL` y recupera el código generado con `RETURNING`.

### Insertar las filas devueltas por SELECT

En `INSERT ... SELECT`, escribe primero las columnas de destino y después el `SELECT` que proporciona sus valores. PostgreSQL los asigna por posición. La consulta debe devolver el mismo número de columnas y tipos compatibles.

```sql
INSERT INTO empleados_seleccion
    (codigo, nombre, fecha_nacimiento, salario, codigo_departamento)
SELECT codigo, nombre, fecha_nacimiento, salario, codigo_departamento
FROM empleados_practica
WHERE codigo_departamento IN (6, 7)
RETURNING codigo, nombre;
```

El resultado muestra los tres empleados copiados. Cuando una tabla referencia a otra, inserta primero las filas referenciadas. En Juegos, la categoría debe existir antes que el producto, y la compra y sus productos deben existir antes que las líneas.

### Ejercicios de INSERT en Juegos { #exercicis }

Abre otro editor SQL conectado a **Juegos** con los [datos iniciales cargados](1_introducci.md#11-cargar-juegos). Consulta el [modelo relacional](../juegos.md) para localizar las claves y los campos obligatorios.

--8<-- "exercicis_de_tot_el_tema.md:insertar"

## 2.2 DELETE

`DELETE` elimina filas completas. `WHERE` determina qué filas se borran. Al omitirlo, la tabla queda vacía y su estructura se conserva.

```sql
DELETE FROM tabla
WHERE condicion;
```

Usa primero un `SELECT` con el mismo filtro y, si las filas son las esperadas, ejecuta el borrado. `RETURNING` permite comprobar qué filas se eliminaron.

```sql
SELECT codigo, nombre
FROM empleados_seleccion
WHERE codigo_departamento = 7;

DELETE FROM empleados_seleccion
WHERE codigo_departamento = 7
RETURNING codigo, nombre;

SELECT codigo, nombre FROM empleados_seleccion ORDER BY codigo;
```

Se elimina Clara y quedan Alba y Bruno. Para vaciar esa tabla temporal puedes ejecutar `DELETE FROM empleados_seleccion;`.

En Juegos, al eliminar una compra se eliminan sus líneas por `ON DELETE CASCADE`. En cambio, la FK de una línea hacia su producto tiene `NO ACTION`. PostgreSQL rechaza el borrado de un producto que siga referenciado.

### Ejercicios de DELETE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:eliminar"

## 2.3 UPDATE

`UPDATE` cambia los valores de una o varias columnas. Separa las asignaciones con comas. Usa `WHERE` para limitar las filas. Sin ese filtro, se modifican todas.

```sql
UPDATE tabla
SET columna1 = expresion1,
    columna2 = expresion2
WHERE condicion;
```

En Empresa, revisa los salarios del departamento 6, súbelos un 5 % y comprueba el resultado. La expresión usa el salario de cada fila.

```sql
SELECT codigo, nombre, salario
FROM empleados_practica
WHERE codigo_departamento = 6;

UPDATE empleados_practica
SET salario = ROUND(salario * 1.05, 2)
WHERE codigo_departamento = 6
RETURNING codigo, nombre, salario;
```

Los salarios de Alba y Bruno pasan a 1575.00 y 1732.50. También puedes cambiar varios campos de una misma fila y asignar `NULL` a un campo opcional.

```sql
UPDATE empleados_practica
SET fecha_nacimiento = NULL,
    codigo_departamento = 7
WHERE codigo = 101
RETURNING codigo, nombre, fecha_nacimiento, codigo_departamento;
```

Para buscar valores ausentes usa `IS NULL`. La cadena vacía `''` es un valor de texto. Después de comprobar los resultados, cierra la práctica en Empresa con `ROLLBACK;`.

### Ejercicios de UPDATE en Juegos

--8<-- "exercicis_de_tot_el_tema.md:modificar"

## 2.4 Transacciones

`BEGIN` inicia una transacción, `COMMIT` confirma los cambios y `ROLLBACK` los revierte. Ejecuta las comprobaciones en la misma conexión antes de revertir. Si una sentencia falla dentro de una transacción, ejecuta `ROLLBACK` antes de comenzar otra.

### Ejercicio de transacciones en Juegos

--8<-- "exercicis_de_tot_el_tema.md:transacciones"

[Ver todos los ejercicios juntos](exercicis_de_tot_el_tema.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
