# 12. Crear una tabla a partir de una consulta

Después de estudiar DDL y DML, puedes utilizar el resultado de un `SELECT` para crear una copia de trabajo. PostgreSQL admite `SELECT ... INTO`, pero para crear tablas suele ser más claro `CREATE TABLE ... AS SELECT`.

!!! example practica "Pruébalo: Crear una tabla con SELECT"

    ```sql
    CREATE TEMP TABLE empresas_copia AS
    SELECT * FROM empresas;

    SELECT * FROM empresas_copia;
    DROP TABLE empresas_copia;
    ```

Ejecuta el ejemplo en `moviles`. `TEMP` limita la tabla a la sesión actual. Los campos y los datos proceden de la consulta; no se copian automáticamente las PK, FK, índices o valores por defecto de las tablas originales.

Otro ejemplo en Moviles:

!!! example practica "Pruébalo: Crear una tabla con SELECT"

    ```sql
    CREATE TEMP TABLE resumen_empresas AS
    SELECT id_empresa, COUNT(*) AS moviles,
           MIN(precio) AS precio_minimo, MAX(precio) AS precio_maximo
    FROM moviles
    GROUP BY id_empresa;

    SELECT * FROM resumen_empresas ORDER BY id_empresa;
    DROP TABLE resumen_empresas;
    ```

Puedes utilizar alias para definir nombres de columnas legibles. Si la tabla destino ya existe, PostgreSQL devuelve un error; no abre un diálogo para reemplazarla. Para preparar la consulta, ejecuta primero solo el `SELECT` y comprueba sus resultados.

[Practica con los ejercicios de este apartado](ejercicios_11_consulta_de_creaci_de_taules.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

