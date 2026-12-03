# Soluciones de los ejercicios 15–20 de DDL

Estas soluciones se ejecutan desde la conexión **Juegos**. Cada ejercicio crea sus objetos auxiliares, comprueba una fila válida y elimina esos objetos al terminar. Las ocho tablas definitivas de Juegos se conservan.

Los ejercicios 15–18 se comprobaron en PostgreSQL 17. Las nuevas soluciones 19 y 20 de tipos compuestos no se han ejecutado porque Docker está detenido.

[Descargar las soluciones en Word](soluciones-ddl-juegos-15-20.docx).

[Descargar las soluciones SQL](sql/juegos-ddl-ejercicios-15-20.sql).

Ejecuta cada inserción incorrecta **por separado**. Se espera un error; si utilizas una transacción y queda abortada, ejecuta `ROLLBACK` antes de continuar. Los identificadores indicados suponen que la tabla acaba de crearse y que la fila válida se inserta antes de las pruebas rechazadas.

Los `CHECK` validan valores informados: no impiden `NULL` por sí solos. En el ejercicio 19, un `CHECK` con `IS NOT NULL` exige la descripción del valor compuesto. Las columnas de PK y las declaradas `NOT NULL` también impiden nulos. Los códigos postales y teléfonos se validan por formato, no por su existencia real.

## Ejercicio 15: Jugadores

### Crear los objetos

```sql
CREATE DOMAIN codigo_postal_demo AS VARCHAR(5)
    CONSTRAINT ck_codigo_postal_demo_formato CHECK (VALUE ~ '^[0-9]{5}$');
CREATE TYPE nivel_jugador_demo AS ENUM ('Principiante', 'Intermedio', 'Experto');
CREATE TABLE jugadores_demo (
    id_jugador SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    codigo_postal codigo_postal_demo,
    nivel nivel_jugador_demo,
    fecha_alta DATE,
    CONSTRAINT ck_jugadores_demo_fecha CHECK (fecha_alta <= CURRENT_DATE)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO jugadores_demo (nombre, codigo_postal, nivel, fecha_alta)
VALUES ('Ana', '46001', 'Intermedio', CURRENT_DATE);
SELECT * FROM jugadores_demo;
```

Una fila: id_jugador = 1, nombre = Ana, codigo_postal = 46001, nivel = Intermedio y fecha_alta = fecha actual.

### Pruebas que deben fallar

**Código postal incorrecto**

```sql
INSERT INTO jugadores_demo (nombre, codigo_postal) VALUES ('Luis', '1234');
```

Resultado esperado: error `23514`. El código postal no tiene cinco dígitos.

**Nivel inexistente**

```sql
INSERT INTO jugadores_demo (nombre, nivel) VALUES ('Luis', 'Profesional');
```

Resultado esperado: error `22P02`. Profesional no pertenece al tipo enumerado.

**Fecha futura**

```sql
INSERT INTO jugadores_demo (nombre, fecha_alta) VALUES ('Luis', CURRENT_DATE + 1);
```

Resultado esperado: error `23514`. La fecha de alta supera la fecha actual.

**Nombre nulo**

```sql
INSERT INTO jugadores_demo (nombre) VALUES (NULL);
```

Resultado esperado: error `23502`. nombre es obligatorio.

### Reflexión

El tipo enumerado limita el nivel a un conjunto común de valores y evita variantes o errores de escritura propios del texto libre.

### Eliminar los objetos auxiliares

```sql
DROP TABLE jugadores_demo;
DROP TYPE nivel_jugador_demo;
DROP DOMAIN codigo_postal_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.

## Ejercicio 16: Compras

### Crear los objetos

```sql
CREATE DOMAIN referencia_pago_demo AS VARCHAR(12)
    CONSTRAINT ck_referencia_pago_demo_formato CHECK (VALUE ~ '^PG[0-9]{10}$');
CREATE TYPE metodo_pago_demo AS ENUM ('Tarjeta', 'Efectivo', 'Transferencia');
CREATE TABLE compras_demo (
    id_compra SERIAL PRIMARY KEY,
    fecha DATE,
    importe_total NUMERIC(10,2),
    metodo_pago metodo_pago_demo,
    referencia_pago referencia_pago_demo,
    CONSTRAINT ck_compras_demo_importe CHECK (importe_total > 0),
    CONSTRAINT ck_compras_demo_fecha CHECK (fecha <= CURRENT_DATE)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO compras_demo (fecha, importe_total, metodo_pago, referencia_pago)
VALUES (CURRENT_DATE, 59.90, 'Tarjeta', 'PG1234567890');
SELECT * FROM compras_demo;
```

Una fila: id_compra = 1, fecha = fecha actual, importe_total = 59.90, metodo_pago = Tarjeta y referencia_pago = PG1234567890.

### Pruebas que deben fallar

**Referencia incorrecta**

```sql
INSERT INTO compras_demo (referencia_pago) VALUES ('XX1234567890');
```

Resultado esperado: error `23514`. La referencia no empieza por PG.

**Método inexistente**

```sql
INSERT INTO compras_demo (metodo_pago) VALUES ('Bizum');
```

Resultado esperado: error `22P02`. Bizum no pertenece al tipo enumerado.

**Importe negativo**

```sql
INSERT INTO compras_demo (importe_total) VALUES (-1);
```

Resultado esperado: error `23514`. El importe debe ser mayor que cero.

**Fecha futura**

```sql
INSERT INTO compras_demo (fecha) VALUES (CURRENT_DATE + 1);
```

Resultado esperado: error `23514`. La fecha supera la fecha actual.

### Reflexión

El dominio permite reutilizar la validación y mantener una definición común en todas las columnas que lo utilicen, en lugar de repetir el CHECK.

### Eliminar los objetos auxiliares

```sql
DROP TABLE compras_demo;
DROP TYPE metodo_pago_demo;
DROP DOMAIN referencia_pago_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.

## Ejercicio 17: Líneas de compra

### Crear los objetos

```sql
CREATE DOMAIN observacion_linea_demo AS VARCHAR(100)
    CONSTRAINT ck_observacion_linea_demo_longitud
        CHECK (char_length(VALUE) BETWEEN 10 AND 100);
CREATE TYPE estado_linea_demo AS ENUM ('Pendiente', 'Preparada', 'Entregada', 'Cancelada');
CREATE TABLE lineas_compra_demo (
    id_compra INTEGER,
    num_linea INTEGER,
    id_producto INTEGER,
    cantidad INTEGER CHECK (cantidad > 0),
    precio_unitario NUMERIC(10,2) CHECK (precio_unitario > 0),
    descuento_linea NUMERIC(5,2) CHECK (descuento_linea BETWEEN 0 AND 100),
    estado_linea estado_linea_demo,
    observacion observacion_linea_demo,
    CONSTRAINT pk_lineas_compra_demo PRIMARY KEY (id_compra, num_linea),
    CONSTRAINT ck_lineas_compra_demo_pendiente
        CHECK (estado_linea <> 'Pendiente' OR descuento_linea <= 50)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO lineas_compra_demo VALUES
(1, 1, 10, 2, 29.90, 20, 'Pendiente', 'Preparar el pedido');
SELECT * FROM lineas_compra_demo;
```

Una fila: PK (1, 1), id_producto = 10, cantidad = 2, precio_unitario = 29.90, descuento_linea = 20, estado_linea = Pendiente y observacion = Preparar el pedido.

### Pruebas que deben fallar

**Cantidad negativa**

```sql
INSERT INTO lineas_compra_demo (id_compra, num_linea, cantidad) VALUES (1, 2, -1);
```

Resultado esperado: error `23514`. La cantidad debe ser mayor que cero.

**Descuento superior a 100**

```sql
INSERT INTO lineas_compra_demo (id_compra, num_linea, descuento_linea) VALUES (1, 3, 101);
```

Resultado esperado: error `23514`. El descuento está fuera del intervalo 0–100.

**Estado inexistente**

```sql
INSERT INTO lineas_compra_demo (id_compra, num_linea, estado_linea) VALUES (1, 4, 'Enviada');
```

Resultado esperado: error `22P02`. Enviada no pertenece al tipo enumerado.

**Observación corta**

```sql
INSERT INTO lineas_compra_demo (id_compra, num_linea, observacion) VALUES (1, 5, 'Corta');
```

Resultado esperado: error `23514`. La observación tiene menos de diez caracteres.

**Descuento de una línea pendiente**

```sql
INSERT INTO lineas_compra_demo (id_compra, num_linea, descuento_linea, estado_linea) VALUES (1, 6, 60, 'Pendiente');
```

Resultado esperado: error `23514`. Una línea pendiente no puede superar el 50 % de descuento.

### Reflexión

El tipo enumerado mantiene estados coherentes y evita variantes como pendiente y Pendiente. El CHECK de tabla relaciona estado y descuento: si el estado no es Pendiente, basta con respetar el intervalo general 0–100.

### Eliminar los objetos auxiliares

```sql
DROP TABLE lineas_compra_demo;
DROP TYPE estado_linea_demo;
DROP DOMAIN observacion_linea_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.

## Ejercicio 18: Vendedores

### Crear los objetos

```sql
CREATE DOMAIN telefono_vendedor_demo AS VARCHAR(9)
    CONSTRAINT ck_telefono_vendedor_demo_formato CHECK (VALUE ~ '^[0-9]{9}$');
CREATE TYPE categoria_vendedor_demo AS ENUM ('Junior', 'Senior', 'Supervisor', 'Gerente');
CREATE TABLE vendedores_demo (
    id_vendedor SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    telefono telefono_vendedor_demo,
    categoria categoria_vendedor_demo,
    salario NUMERIC(10,2) CHECK (salario > 0),
    CONSTRAINT ck_vendedores_demo_gerente
        CHECK (categoria <> 'Gerente' OR salario >= 2000)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO vendedores_demo (nombre, telefono, categoria, salario)
VALUES ('Marta', '612345678', 'Gerente', 2400);
SELECT * FROM vendedores_demo;
```

Una fila: id_vendedor = 1, nombre = Marta, telefono = 612345678, categoria = Gerente y salario = 2400.00.

### Pruebas que deben fallar

**Teléfono incorrecto**

```sql
INSERT INTO vendedores_demo (nombre, telefono) VALUES ('Luis', '61234A678');
```

Resultado esperado: error `23514`. El teléfono contiene un carácter que no es un dígito.

**Categoría inexistente**

```sql
INSERT INTO vendedores_demo (nombre, categoria) VALUES ('Luis', 'Experto');
```

Resultado esperado: error `22P02`. Experto no pertenece al tipo enumerado.

**Salario negativo**

```sql
INSERT INTO vendedores_demo (nombre, salario) VALUES ('Luis', -100);
```

Resultado esperado: error `23514`. El salario debe ser mayor que cero.

**Salario de gerente insuficiente**

```sql
INSERT INTO vendedores_demo (nombre, categoria, salario) VALUES ('Luis', 'Gerente', 1999);
```

Resultado esperado: error `23514`. Un gerente debe cobrar al menos 2000.

**Nombre nulo**

```sql
INSERT INTO vendedores_demo (nombre) VALUES (NULL);
```

Resultado esperado: error `23502`. nombre es obligatorio.

### Reflexión

Un dominio para teléfonos centraliza el formato y permite reutilizarlo en empleados, clientes o proveedores. El formato de nueve dígitos no comprueba que el número exista ni que esté asignado.

### Eliminar los objetos auxiliares

```sql
DROP TABLE vendedores_demo;
DROP TYPE categoria_vendedor_demo;
DROP DOMAIN telefono_vendedor_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.

## Ejercicio 19: Tipos compuestos para categorías de productos

### Crear los objetos

```sql
CREATE DOMAIN codigo_categoria_demo AS VARCHAR(5)
    CONSTRAINT ck_codigo_categoria_demo_formato CHECK (VALUE ~ '^[A-Z]{3}[0-9]{2}$');
CREATE TYPE estado_categoria_demo AS ENUM ('Activa', 'Inactiva', 'Promocion');
CREATE TYPE datos_categoria_demo AS (
    descripcion VARCHAR(100),
    codigo_categoria codigo_categoria_demo,
    estado estado_categoria_demo
);
CREATE TABLE categorias_demo (
    id_categoria SERIAL PRIMARY KEY,
    datos datos_categoria_demo,
    CONSTRAINT ck_categoria_descripcion_obligatoria
        CHECK ((datos).descripcion IS NOT NULL),
    CONSTRAINT ck_categoria_descripcion_longitud
        CHECK (char_length((datos).descripcion) >= 3),
    CONSTRAINT ck_categoria_promocion
        CHECK ((datos).estado <> 'Promocion'
            OR char_length((datos).descripcion) >= 10)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios gaming', 'ACC15', 'Promocion'));
SELECT id_categoria, (datos).descripcion, (datos).codigo_categoria, (datos).estado
FROM categorias_demo;
```

Una fila: id_categoria = 1, descripcion = Accesorios gaming, codigo_categoria = ACC15 y estado = Promocion. La consulta accede por separado a los componentes de datos.

### Pruebas que deben fallar

**Código incorrecto**

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios', 'AC115', 'Activa'));
```

Resultado esperado: error `23514`. El código no tiene tres letras mayúsculas seguidas de dos dígitos.

**Estado inexistente**

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios', 'ACC15', 'Oferta'));
```

Resultado esperado: error `22P02`. Oferta no pertenece al tipo enumerado.

**Descripción corta**

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW('PC', 'ACC15', 'Activa'));
```

Resultado esperado: error `23514`. La descripción tiene menos de tres caracteres.

**Descripción de promoción insuficiente**

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW('Juegos', 'ACC15', 'Promocion'));
```

Resultado esperado: error `23514`. Una categoría en promoción necesita una descripción de al menos diez caracteres.

**Descripción nula**

```sql
INSERT INTO categorias_demo (datos)
VALUES (ROW(NULL, 'ACC15', 'Activa'));
```

Resultado esperado: error `23514`. El CHECK exige que el componente descripcion esté informado.

### Reflexión

El dominio valida un valor reutilizable y el enumerado limita las etiquetas. El compuesto agrupa campos con sus tipos; no almacena filas ni permite declarar NOT NULL o CHECK dentro de CREATE TYPE. Por eso las condiciones sobre descripcion se definen en la tabla que utiliza datos.

### Eliminar los objetos auxiliares

```sql
DROP TABLE categorias_demo;
DROP TYPE datos_categoria_demo;
DROP TYPE estado_categoria_demo;
DROP DOMAIN codigo_categoria_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.

## Ejercicio 20: Tipos compuestos para productos

### Crear los objetos

```sql
CREATE DOMAIN nivel_edad_demo AS SMALLINT
    CONSTRAINT ck_nivel_edad_demo_valores CHECK (VALUE IN (3, 7, 12, 16, 18));
CREATE TYPE clasificacion_producto_demo AS ENUM
    ('Videojuego', 'Juego de mesa', 'Accesorio', 'Merchandising');
CREATE TYPE ficha_producto_demo AS (
    precio NUMERIC(10,2),
    stock INTEGER,
    nivel_edad nivel_edad_demo,
    clasificacion clasificacion_producto_demo
);
CREATE TABLE productos_demo2 (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    ficha ficha_producto_demo,
    CONSTRAINT ck_ficha_precio CHECK ((ficha).precio > 0),
    CONSTRAINT ck_ficha_stock CHECK ((ficha).stock >= 0),
    CONSTRAINT ck_ficha_merchandising
        CHECK ((ficha).clasificacion <> 'Merchandising' OR (ficha).precio >= 5)
);
```

### Fila válida y resultado esperado

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Figura coleccionable', ROW(14.95, 10, 12, 'Merchandising'));
SELECT id_producto, nombre, (ficha).precio, (ficha).stock,
       (ficha).nivel_edad, (ficha).clasificacion FROM productos_demo2;
```

Una fila: id_producto = 1, nombre = Figura coleccionable, precio = 14.95, stock = 10, nivel_edad = 12 y clasificacion = Merchandising. La consulta muestra los componentes de ficha por separado.

### Pruebas que deben fallar

**Edad no permitida**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, 1, 10, 'Videojuego'));
```

Resultado esperado: error `23514`. El nivel de edad no está entre los valores del dominio.

**Clasificación inexistente**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, 1, 12, 'Hardware'));
```

Resultado esperado: error `22P02`. Hardware no pertenece al tipo enumerado.

**Precio negativo**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(-1, 1, 12, 'Videojuego'));
```

Resultado esperado: error `23514`. El precio debe ser mayor que cero.

**Precio de merchandising insuficiente**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Llavero', ROW(4.99, 1, 3, 'Merchandising'));
```

Resultado esperado: error `23514`. Un producto de Merchandising debe costar al menos cinco euros.

**Stock negativo**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, -1, 12, 'Videojuego'));
```

Resultado esperado: error `23514`. El stock debe ser no negativo.

**Nombre nulo**

```sql
INSERT INTO productos_demo2 (nombre, ficha)
VALUES (NULL, ROW(10, 1, 12, 'Videojuego'));
```

Resultado esperado: error `23502`. nombre es obligatorio.

### Reflexión

Un tipo compuesto permite reutilizar la misma estructura de ficha como tipo de una columna. CREATE TYPE define campos y tipos, mientras que CREATE TABLE crea el objeto que almacena las filas. Los dominios y enumerados utilizados dentro de la ficha siguen comprobando sus valores.

### Eliminar los objetos auxiliares

```sql
DROP TABLE productos_demo2;
DROP TYPE ficha_producto_demo;
DROP TYPE clasificacion_producto_demo;
DROP DOMAIN nivel_edad_demo;
```

La limpieza debe terminar sin errores y conservar las tablas definitivas de Juegos.
