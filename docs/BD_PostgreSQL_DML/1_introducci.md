# 1. DML: cargar y modificar los datos

Las sentencias DML modifican las filas de una tabla. `INSERT` añade filas, `DELETE` las elimina y `UPDATE` modifica sus valores.

Usa dos conexiones del [servidor Docker local](../entorno_postgresql.md). En **Empresa** harás los ejemplos guiados con tablas temporales basadas en la estructura creada en DDL. En **Juegos** resolverás los ejercicios con los datos iniciales cargados en las ocho tablas de la tienda. **Moviles** se utiliza en DQL.

## 1.1 Cargar Juegos

Cambia a la conexión `juegos`. Comprueba `SELECT current_database();`, abre [juegos-datos.sql](../recursos/postgresql/sql/juegos-datos.sql) y ejecútalo completo con **Alt+X**.

```sql
SELECT 'provincias' AS tabla, COUNT(*) AS filas FROM provincias
UNION ALL SELECT 'ciudades', COUNT(*) FROM ciudades
UNION ALL SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL SELECT 'productos', COUNT(*) FROM productos
UNION ALL SELECT 'jugadores', COUNT(*) FROM jugadores
UNION ALL SELECT 'vendedores', COUNT(*) FROM vendedores
UNION ALL SELECT 'compras', COUNT(*) FROM compras
UNION ALL SELECT 'lineas_compra', COUNT(*) FROM lineas_compra;
```

| Tabla | Filas esperadas |
| --- | ---: |
| provincias | 3 |
| ciudades | 6 |
| categorias | 4 |
| productos | 12 |
| jugadores | 8 |
| vendedores | 3 |
| compras | 12 |
| lineas_compra | 28 |

## 1.2 Evitar cargas duplicadas

Los archivos de datos se ejecutan sobre tablas vacías. Al ejecutarlos dos veces, las filas con claves generadas por secuencia pueden duplicarse y las líneas pueden fallar por su PK compuesta. Una transacción abortada no permite seguir ejecutando sentencias hasta `ROLLBACK`.

Si cometiste errores durante la carga, consulta el primer mensaje. Para recuperar los datos iniciales en **tu base local**, utiliza una sola de estas opciones:

- Crea una base nueva vacía y ejecuta su estructura y después sus datos.
- Si estás seguro de querer perder todos los datos de la base de prácticas, vacía **todas sus tablas** y reinicia sus secuencias antes de cargar de nuevo.

Para restablecer solo Juegos, conectado a `juegos`:

```sql
TRUNCATE lineas_compra, compras, jugadores, vendedores,
         productos, categorias, ciudades, provincias RESTART IDENTITY;
```

Estas sentencias eliminan los datos de las tablas indicadas. Después ejecuta únicamente el archivo `*-datos.sql` correspondiente. No uses `docker compose down -v`: borraría también las otras bases.

## 1.3 Conservar los datos para DQL

Realiza cada bloque de ejercicios de Juegos dentro de una transacción y termina con `ROLLBACK`. Así las consultas y los resultados del tema DQL seguirán siendo reproducibles. Las secuencias pueden avanzar aunque se reviertan las filas, por lo que debes obtener los códigos generados con `RETURNING`.

Continúa con [INSERT, DELETE y UPDATE](2_consultes_dactualitzaci.md).
