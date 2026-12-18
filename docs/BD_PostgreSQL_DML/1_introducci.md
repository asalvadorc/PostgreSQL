---
hide:
  - toc
---

# 1. DML: cargar y modificar los datos

**Sentencias DML**

En DDL creaste la estructura de las tablas. El lenguaje de manipulación de datos (DML) permite añadir, eliminar y modificar sus filas. Con `SELECT` puedes consultar los datos y comprobar el resultado de cada operación.

- `INSERT` añade filas. Por ejemplo, permite dar de alta un jugador.
- `DELETE` elimina filas completas. Con `WHERE` puedes indicar qué filas quieres borrar.
- `UPDATE` cambia valores de filas existentes. Por ejemplo, permite modificar el precio de un producto.

**Bases de datos del [servidor Docker local](../entorno_postgresql.md)**

En DML utilizarás dos conexiones locales, Empresa para los ejemplos guiados y Juegos para los ejercicios.

- **Empresa.** Es la base de pruebas. Harás los ejemplos guiados en una tabla de práctica que crearás en esta base de datos.
- **Juegos.** Partirás de las ocho tablas vacías que creaste en DDL. Introducirás sus datos con `INSERT` durante los ejercicios y los reutilizarás para practicar `DELETE` y `UPDATE`.

Continúa con [INSERT](insert.md).
