-- Ejecutar en Empresa con las tablas de DDL vacías.
-- Continúa en este editor y ejecuta ROLLBACK al terminar los ejemplos de UPDATE.
BEGIN;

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
