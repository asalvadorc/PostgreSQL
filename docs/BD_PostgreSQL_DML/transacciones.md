# 3. Transacciones

Una **transacción** agrupa una o varias operaciones sobre la base de datos en una unidad de trabajo. Al finalizar, puedes confirmar todos sus cambios o deshacerlos juntos.

## ¿Para qué se utilizan las transacciones?

Las transacciones permiten **evitar que una operación quede a medias** cuando necesita varias sentencias SQL.

Imagina que en **Empresa** quieres transferir 1000 € del presupuesto de la oficina Central al de la oficina Norte. Para mantener el presupuesto total de la empresa, necesitas realizar dos cambios.

1. Restar 1000 € al presupuesto de Central.
2. Sumar 1000 € al presupuesto de Norte.

Si confirmas cada cambio por separado y el segundo falla, Central habrá perdido 1000 € que Norte no habrá recibido. Al agrupar ambos cambios en una transacción, puedes comprobar el resultado antes de confirmarlos.

- Si las dos oficinas tienen los importes correctos, `COMMIT` confirma ambos cambios.
- Si la segunda sentencia falla o descubres que has modificado la oficina equivocada, `ROLLBACK` devuelve ambos presupuestos a sus valores iniciales.

Mientras la transacción esté abierta, puedes revisar los cambios en la misma sesión. **Las demás sesiones no verán esos cambios hasta que los confirmes**.

También puedes utilizar un **punto de guardado** cuando quieras deshacer solo una parte del trabajo. Por ejemplo, si ya has completado la transferencia y después quieres cambiar el responsable de una oficina, puedes crear un punto de guardado antes de cambiarlo. Si te equivocas al asignar el responsable, podrás volver a ese punto sin perder la transferencia. Los cambios que conserves seguirán pendientes de confirmación.

!!! quote sintaxis "Sintaxis básica del control de transacciones"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code>BEGIN;</code><br/><code>    <span class="ddl-option">sentencias_SQL</span></code><br/><code>{ COMMIT | ROLLBACK };</code></td></tr>
    <tr><td><code>SAVEPOINT <span class="ddl-field">nombre</span>;</code><br/><code>ROLLBACK TO SAVEPOINT <span class="ddl-field">nombre</span>;</code></td></tr>
    </tbody>
    </table>
    </div>

    - `BEGIN` inicia la transacción. A continuación, escribe una o varias sentencias SQL, cada una terminada en punto y coma.
    - `COMMIT` confirma los cambios y finaliza la transacción.
    - `ROLLBACK` deshace todos los cambios de la transacción y la finaliza.
    - `SAVEPOINT nombre` crea un punto de guardado dentro de la transacción.
    - `ROLLBACK TO SAVEPOINT nombre` deshace los cambios posteriores a ese punto y mantiene abierta la transacción.

Las llaves y la barra vertical indican que debes elegir entre `COMMIT;` y `ROLLBACK;`. Los puntos de guardado son opcionales.

Ejecuta las sentencias en la misma sesión. Si una sentencia falla, puedes volver a un punto de guardado anterior al error para continuar o ejecutar `ROLLBACK;` para cancelar toda la transacción.

## Esquema de una transacción

![Diagrama de una transacción con BEGIN, SAVEPOINT, recuperación de errores y las opciones COMMIT y ROLLBACK](transacciones.svg){ width="500" }

## Ejemplos de transacciones en Empresa

Abre un editor SQL en la conexión **Empresa**. Utiliza la tabla `oficinas` creada en los [ejemplos de INSERT](insert.md#ejemplos-de-insert-con-values). Ejecuta los ejemplos en orden, sentencia a sentencia y en la misma sesión.

!!! example practica "Pruébalo: Confirmar una nueva oficina con COMMIT"

    Abre una oficina con un presupuesto inicial de 6000 euros y confirma el alta.

    ```sql
    BEGIN;

    INSERT INTO oficinas (nombre, responsable, presupuesto)
    VALUES ('Ribera', 'Laura Costa', 6000.00);

    COMMIT;
    ```

    🦫 **Comprueba los resultados en DBeaver**. Actualiza la pestaña **Datos** de `oficinas`. La oficina Ribera debe aparecer con un presupuesto de 6000 euros. Anota su `codigo` para identificarla en las siguientes pruebas.

!!! example practica "Pruébalo: Deshacer un cambio con ROLLBACK"

    Supón que al modificar el presupuesto de Ribera escribes un cero de más.

    ```sql
    BEGIN;

    UPDATE oficinas
    SET presupuesto = 60000.00
    WHERE nombre = 'Ribera';
    ```

    Antes de confirmar el cambio, detectas el error. Deshaz la transacción.

    ```sql
    ROLLBACK;
    ```

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos**. Ribera conserva los 6000 euros porque el alta se confirmó en la transacción anterior.

!!! example practica "Pruébalo: Recuperar un punto de guardado tras un error"

    Aumenta el presupuesto de Ribera a 7500 euros. Crea un punto de guardado antes de cambiar el nombre de la oficina.

    ```sql
    BEGIN;

    UPDATE oficinas
    SET presupuesto = 7500.00
    WHERE nombre = 'Ribera';

    SAVEPOINT antes_del_nombre;
    ```

    Ejecuta por separado la siguiente sentencia. PostgreSQL la rechazará porque la columna `nombre` tiene la restricción `NOT NULL`.

    ```sql
    UPDATE oficinas
    SET nombre = NULL
    WHERE nombre = 'Ribera';
    ```

    Vuelve al punto de guardado. Así podrás conservar el aumento de presupuesto, corregir el nombre y confirmar ambos cambios.

    ```sql
    ROLLBACK TO SAVEPOINT antes_del_nombre;

    UPDATE oficinas
    SET nombre = 'Ribera Norte'
    WHERE nombre = 'Ribera';

    COMMIT;
    ```

    🦫 **Comprueba los resultados en DBeaver**. Actualiza **Datos** y localiza la fila por el código que anotaste. Ahora debe llamarse **Ribera Norte** y tener un presupuesto de **7500 euros**.


[Ver todos los ejercicios juntos](exercicis_de_tot_el_tema.md).


