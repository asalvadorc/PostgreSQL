# 2.4 Transacciones

En Juegos, continúa en la misma transacción de los [ejercicios anteriores](update.md).

`BEGIN` inicia una transacción, `COMMIT` confirma los cambios y `ROLLBACK` los revierte. Ejecuta las comprobaciones en la misma conexión antes de revertir. Si una sentencia falla dentro de una transacción, ejecuta `ROLLBACK` antes de comenzar otra.

Para probar un error sin perder lo hecho antes, crea un punto de guardado con `SAVEPOINT nombre` y, tras el error, ejecuta `ROLLBACK TO SAVEPOINT nombre`. Así puedes continuar en la misma transacción.

## Ejercicio de transacciones en Juegos

--8<-- "exercicis_de_tot_el_tema.md:transacciones"

[Ver todos los ejercicios juntos](exercicis_de_tot_el_tema.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
