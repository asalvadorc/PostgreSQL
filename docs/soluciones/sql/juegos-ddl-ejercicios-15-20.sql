-- Soluciones DDL de Juegos: ejercicios 15–20. PostgreSQL 17.
-- Conexión: Juegos. Ejecuta cada ejercicio en orden.
-- Las pruebas de error están comentadas: descomenta y ejecuta UNA cada vez.
-- Si trabajas dentro de una transacción que falla, ejecuta ROLLBACK antes de continuar.
-- La limpieza elimina únicamente los objetos de demostración creados aquí.

-- ============================================================
-- Ejercicio 15: Jugadores
-- ============================================================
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

INSERT INTO jugadores_demo (nombre, codigo_postal, nivel, fecha_alta)
VALUES ('Ana', '46001', 'Intermedio', CURRENT_DATE);
SELECT * FROM jugadores_demo;

-- Resultado esperado: Una fila: id_jugador = 1, nombre = Ana, codigo_postal = 46001, nivel = Intermedio y fecha_alta = fecha actual.

/* Código postal incorrecto. Error esperado: 23514. El código postal no tiene cinco dígitos.
INSERT INTO jugadores_demo (nombre, codigo_postal) VALUES ('Luis', '1234');
*/

/* Nivel inexistente. Error esperado: 22P02. Profesional no pertenece al tipo enumerado.
INSERT INTO jugadores_demo (nombre, nivel) VALUES ('Luis', 'Profesional');
*/

/* Fecha futura. Error esperado: 23514. La fecha de alta supera la fecha actual.
INSERT INTO jugadores_demo (nombre, fecha_alta) VALUES ('Luis', CURRENT_DATE + 1);
*/

/* Nombre nulo. Error esperado: 23502. nombre es obligatorio.
INSERT INTO jugadores_demo (nombre) VALUES (NULL);
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE jugadores_demo;
DROP TYPE nivel_jugador_demo;
DROP DOMAIN codigo_postal_demo;

-- ============================================================
-- Ejercicio 16: Compras
-- ============================================================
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

INSERT INTO compras_demo (fecha, importe_total, metodo_pago, referencia_pago)
VALUES (CURRENT_DATE, 59.90, 'Tarjeta', 'PG1234567890');
SELECT * FROM compras_demo;

-- Resultado esperado: Una fila: id_compra = 1, fecha = fecha actual, importe_total = 59.90, metodo_pago = Tarjeta y referencia_pago = PG1234567890.

/* Referencia incorrecta. Error esperado: 23514. La referencia no empieza por PG.
INSERT INTO compras_demo (referencia_pago) VALUES ('XX1234567890');
*/

/* Método inexistente. Error esperado: 22P02. Bizum no pertenece al tipo enumerado.
INSERT INTO compras_demo (metodo_pago) VALUES ('Bizum');
*/

/* Importe negativo. Error esperado: 23514. El importe debe ser mayor que cero.
INSERT INTO compras_demo (importe_total) VALUES (-1);
*/

/* Fecha futura. Error esperado: 23514. La fecha supera la fecha actual.
INSERT INTO compras_demo (fecha) VALUES (CURRENT_DATE + 1);
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE compras_demo;
DROP TYPE metodo_pago_demo;
DROP DOMAIN referencia_pago_demo;

-- ============================================================
-- Ejercicio 17: Líneas de compra
-- ============================================================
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

INSERT INTO lineas_compra_demo VALUES
(1, 1, 10, 2, 29.90, 20, 'Pendiente', 'Preparar el pedido');
SELECT * FROM lineas_compra_demo;

-- Resultado esperado: Una fila: PK (1, 1), id_producto = 10, cantidad = 2, precio_unitario = 29.90, descuento_linea = 20, estado_linea = Pendiente y observacion = Preparar el pedido.

/* Cantidad negativa. Error esperado: 23514. La cantidad debe ser mayor que cero.
INSERT INTO lineas_compra_demo (id_compra, num_linea, cantidad) VALUES (1, 2, -1);
*/

/* Descuento superior a 100. Error esperado: 23514. El descuento está fuera del intervalo 0–100.
INSERT INTO lineas_compra_demo (id_compra, num_linea, descuento_linea) VALUES (1, 3, 101);
*/

/* Estado inexistente. Error esperado: 22P02. Enviada no pertenece al tipo enumerado.
INSERT INTO lineas_compra_demo (id_compra, num_linea, estado_linea) VALUES (1, 4, 'Enviada');
*/

/* Observación corta. Error esperado: 23514. La observación tiene menos de diez caracteres.
INSERT INTO lineas_compra_demo (id_compra, num_linea, observacion) VALUES (1, 5, 'Corta');
*/

/* Descuento de una línea pendiente. Error esperado: 23514. Una línea pendiente no puede superar el 50 % de descuento.
INSERT INTO lineas_compra_demo (id_compra, num_linea, descuento_linea, estado_linea) VALUES (1, 6, 60, 'Pendiente');
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE lineas_compra_demo;
DROP TYPE estado_linea_demo;
DROP DOMAIN observacion_linea_demo;

-- ============================================================
-- Ejercicio 18: Vendedores
-- ============================================================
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

INSERT INTO vendedores_demo (nombre, telefono, categoria, salario)
VALUES ('Marta', '612345678', 'Gerente', 2400);
SELECT * FROM vendedores_demo;

-- Resultado esperado: Una fila: id_vendedor = 1, nombre = Marta, telefono = 612345678, categoria = Gerente y salario = 2400.00.

/* Teléfono incorrecto. Error esperado: 23514. El teléfono contiene un carácter que no es un dígito.
INSERT INTO vendedores_demo (nombre, telefono) VALUES ('Luis', '61234A678');
*/

/* Categoría inexistente. Error esperado: 22P02. Experto no pertenece al tipo enumerado.
INSERT INTO vendedores_demo (nombre, categoria) VALUES ('Luis', 'Experto');
*/

/* Salario negativo. Error esperado: 23514. El salario debe ser mayor que cero.
INSERT INTO vendedores_demo (nombre, salario) VALUES ('Luis', -100);
*/

/* Salario de gerente insuficiente. Error esperado: 23514. Un gerente debe cobrar al menos 2000.
INSERT INTO vendedores_demo (nombre, categoria, salario) VALUES ('Luis', 'Gerente', 1999);
*/

/* Nombre nulo. Error esperado: 23502. nombre es obligatorio.
INSERT INTO vendedores_demo (nombre) VALUES (NULL);
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE vendedores_demo;
DROP TYPE categoria_vendedor_demo;
DROP DOMAIN telefono_vendedor_demo;

-- ============================================================
-- Ejercicio 19: Tipos compuestos para categorías de productos
-- ============================================================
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

INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios gaming', 'ACC15', 'Promocion'));
SELECT id_categoria, (datos).descripcion, (datos).codigo_categoria, (datos).estado
FROM categorias_demo;

-- Resultado esperado: Una fila: id_categoria = 1, descripcion = Accesorios gaming, codigo_categoria = ACC15 y estado = Promocion. La consulta accede por separado a los componentes de datos.

/* Código incorrecto. Error esperado: 23514. El código no tiene tres letras mayúsculas seguidas de dos dígitos.
INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios', 'AC115', 'Activa'));
*/

/* Estado inexistente. Error esperado: 22P02. Oferta no pertenece al tipo enumerado.
INSERT INTO categorias_demo (datos)
VALUES (ROW('Accesorios', 'ACC15', 'Oferta'));
*/

/* Descripción corta. Error esperado: 23514. La descripción tiene menos de tres caracteres.
INSERT INTO categorias_demo (datos)
VALUES (ROW('PC', 'ACC15', 'Activa'));
*/

/* Descripción de promoción insuficiente. Error esperado: 23514. Una categoría en promoción necesita una descripción de al menos diez caracteres.
INSERT INTO categorias_demo (datos)
VALUES (ROW('Juegos', 'ACC15', 'Promocion'));
*/

/* Descripción nula. Error esperado: 23514. El CHECK exige que el componente descripcion esté informado.
INSERT INTO categorias_demo (datos)
VALUES (ROW(NULL, 'ACC15', 'Activa'));
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE categorias_demo;
DROP TYPE datos_categoria_demo;
DROP TYPE estado_categoria_demo;
DROP DOMAIN codigo_categoria_demo;

-- ============================================================
-- Ejercicio 20: Tipos compuestos para productos
-- ============================================================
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

INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Figura coleccionable', ROW(14.95, 10, 12, 'Merchandising'));
SELECT id_producto, nombre, (ficha).precio, (ficha).stock,
       (ficha).nivel_edad, (ficha).clasificacion FROM productos_demo2;

-- Resultado esperado: Una fila: id_producto = 1, nombre = Figura coleccionable, precio = 14.95, stock = 10, nivel_edad = 12 y clasificacion = Merchandising. La consulta muestra los componentes de ficha por separado.

/* Edad no permitida. Error esperado: 23514. El nivel de edad no está entre los valores del dominio.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, 1, 10, 'Videojuego'));
*/

/* Clasificación inexistente. Error esperado: 22P02. Hardware no pertenece al tipo enumerado.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, 1, 12, 'Hardware'));
*/

/* Precio negativo. Error esperado: 23514. El precio debe ser mayor que cero.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(-1, 1, 12, 'Videojuego'));
*/

/* Precio de merchandising insuficiente. Error esperado: 23514. Un producto de Merchandising debe costar al menos cinco euros.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Llavero', ROW(4.99, 1, 3, 'Merchandising'));
*/

/* Stock negativo. Error esperado: 23514. El stock debe ser no negativo.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES ('Juego', ROW(10, -1, 12, 'Videojuego'));
*/

/* Nombre nulo. Error esperado: 23502. nombre es obligatorio.
INSERT INTO productos_demo2 (nombre, ficha)
VALUES (NULL, ROW(10, 1, 12, 'Videojuego'));
*/

-- Limpiar los objetos de este ejercicio.
DROP TABLE productos_demo2;
DROP TYPE ficha_producto_demo;
DROP TYPE clasificacion_producto_demo;
DROP DOMAIN nivel_edad_demo;
