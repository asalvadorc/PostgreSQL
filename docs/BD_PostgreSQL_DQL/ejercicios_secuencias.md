# Ejercicios 26–27

<!-- --8<-- [start:contenido] -->
Estos ejercicios son independientes de las tablas definitivas de Juegos. Cambia a la conexión **Empresa** y guarda las sentencias en `03_objetos_empresa.sql`. Ejecuta las comprobaciones en el mismo editor y elimina solo los objetos de demostración.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 26: Utilizar NEXTVAL explícitamente</span></span> {#ejercicio-26-utilizar-nextval-explicitamente}

!!! ejercicio "Empresa"

    En `empresa`, crea `vendedores_demo` con `id_vendedor INTEGER PRIMARY KEY` y `nombre VARCHAR(150)`. Crea una secuencia `seq_vendedores_demo` que empiece en 1000 y avance de 5 en 5. Inserta dos vendedores indicando **NEXTVAL explícitamente** como valor del código. Consulta los registros y utiliza `CURRVAL` para comprobar el último valor generado en la misma sesión. Elimina primero la tabla y después la secuencia.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 27: Utilizar NEXTVAL como DEFAULT</span></span> {#ejercicio-27-utilizar-nextval-como-default}

!!! ejercicio "Empresa"

    En `empresa`, crea `seq_jugadores_demo`, con inicio 2000 e incremento 1, y una tabla `jugadores_demo` con código entero como PK y nombre. Define el código con **DEFAULT nextval(...)**. Inserta dos jugadores omitiendo el código y comprueba los valores generados. Explica la diferencia respecto al ejercicio 26 y elimina la tabla y la secuencia en el orden adecuado.

**Antes de continuar:** Compara la llamada explícita a NEXTVAL con su uso como valor DEFAULT. Al terminar no deben quedar las tablas ni las secuencias de estos ejercicios.
<!-- --8<-- [end:contenido] -->
