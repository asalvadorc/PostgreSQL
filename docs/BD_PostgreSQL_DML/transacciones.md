# 2.4 Transacciones

En Juegos, continúa en la misma transacción de los [ejercicios anteriores](update.md).

`BEGIN` inicia una transacción, `COMMIT` confirma los cambios y `ROLLBACK` los revierte. Ejecuta las comprobaciones en la misma conexión antes de revertir. Si una sentencia falla dentro de una transacción, ejecuta `ROLLBACK` antes de comenzar otra.

Para probar un error sin perder lo hecho antes, crea un punto de guardado con `SAVEPOINT nombre` y, tras el error, ejecuta `ROLLBACK TO SAVEPOINT nombre`. Así puedes continuar en la misma transacción.

## Esquema de una transacción

<div class="transaccion-diagrama" role="img" aria-label="Se inicia la transacción y se inserta una compra. Un punto de guardado permite recuperar un error en una línea. Después, COMMIT confirma la compra y ROLLBACK revierte toda la transacción.">
  <div class="transaccion-paso transaccion-inicio"><strong>BEGIN</strong><span>Inicia la transacción</span></div>
  <div class="transaccion-flecha" aria-hidden="true">↓</div>
  <div class="transaccion-paso"><strong>Insertar una compra</strong><span>El cambio queda pendiente</span></div>
  <div class="transaccion-flecha" aria-hidden="true">↓</div>
  <div class="transaccion-paso transaccion-punto"><strong>SAVEPOINT</strong><span>Marca un punto de guardado</span></div>
  <div class="transaccion-flecha" aria-hidden="true">↓</div>
  <div class="transaccion-paso transaccion-error"><strong>Error al insertar una línea</strong><span>La compra se ha insertado antes del punto de guardado</span></div>
  <div class="transaccion-flecha" aria-hidden="true">↓</div>
  <div class="transaccion-paso transaccion-punto"><strong>ROLLBACK TO SAVEPOINT</strong><span>Recupera el punto de guardado y permite continuar</span></div>
  <div class="transaccion-flecha" aria-hidden="true">↓</div>
  <div class="transaccion-opciones">
    <div class="transaccion-paso transaccion-confirmar"><strong>COMMIT</strong><span>Confirma la compra</span></div>
    <div class="transaccion-paso transaccion-revertir"><strong>ROLLBACK</strong><span>Revierte toda la transacción, incluida la compra</span></div>
  </div>
</div>

Después de volver al punto de guardado, también puedes corregir los datos e insertar una línea válida antes de terminar la transacción.

## Ejercicio de transacciones en Juegos

--8<-- "exercicis_de_tot_el_tema.md:transacciones"

[Ver todos los ejercicios juntos](exercicis_de_tot_el_tema.md).

Adaptación de los apuntes previos de [consultas de actualización](https://asalvadorc.github.io/BBDD_PostgreSQL_DML/2_consultes_dactualitzaci/#exercicis), con licencia [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).
