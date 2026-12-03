# Ejercicios: Crear Juegos y su conexión {#crear-juegos-y-su-conexion}

**Sigue los mismos pasos que acabas de utilizar para crear `empresa` en el ejemplo guiado**, cambiando el nombre de la base de datos a `juegos`.

## <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 0: Preparar Juegos y su conexión</span></span> {#ejercicio-0-preparar-juegos-y-su-conexion}

!!! ejercicio "Juegos"

    1. Desde la conexión a **postgres**, abre **Editor SQL → Nuevo script SQL** y ejecuta:

        ```sql
        CREATE DATABASE juegos;
        ```

    2. Actualiza **Bases de datos / Databases** y comprueba que aparece `juegos`. También puedes crearla en modo gráfico, como explicamos al [crear empresa](crear_bases_datos.md#crear-la-base-de-datos-empresa): elige una de las dos opciones, no ambas.
    3. Crea una **nueva conexión PostgreSQL** siguiendo los [mismos pasos de la conexión a empresa](crear_bases_datos.md#crear-la-conexion-a-empresa). Mantén `localhost`, puerto `5433`, usuario y contraseña `alumno`, pero escribe **juegos** en el campo **Base de datos**. Guarda la conexión como **Juegos**.
    4. Abre un editor SQL desde esta nueva conexión y comprueba:

        ```sql
        SELECT current_database();
        ```

        El resultado debe ser **juegos**.

Si `juegos` ya existe, no vuelvas a crearla. Conserva esta conexión: la utilizarás para los ejercicios de construcción de Juegos. Los ejemplos de los recuadros **Pruébalo** de la teoría se realizan en `empresa`, salvo que indiquen otra base de datos, como en esta actividad.

Por ahora solo hemos creado la base de datos y su conexión. Empezaremos a crear sus tablas en los [ejercicios 1 y 2 de CREATE TABLE](ejercicios_create_table.md#ejercicios-juegos).
