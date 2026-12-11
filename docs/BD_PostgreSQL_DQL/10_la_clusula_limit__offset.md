# 11. La cláusula LIMIT .. OFFSET

Por medio de la cláusula **LIMIT - OFFSET** podremos hacer que no aparezcan todas
las filas que devuelve la sentencia, sino unas cuantas.

  * **LIMIT número** : especificaremos cuántas filas queremos que se devuelvan
  * **OFFSET número** : especificaremos a partir de qué posición queremos que se devuelvan las filas

Sin OFFSET se toman las primeras filas; con OFFSET se omiten tantas filas iniciales como indique su valor. Ordena antes con `ORDER BY` para que la selección tenga sentido, por ejemplo para consultar los móviles más caros. Añade un criterio de desempate, como `id_movil`, si necesitas una paginación reproducible.

!!! note "Nota"
    En SQL de Access no existe la cláusula LIMIT. Para hacer cosas similar
    dispone del predicado <b>TOP</b> , que se pone inmediatamente después del SELECT,
    pero siempre sacará las primeras, no tiene posibilidad de OFFSET.


!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>  <span class="ddl-option">FROM</span> <span class="ddl-field">&lt;tablas&gt;</span></code><br/><code>  [<span class="ddl-option">LIMIT</span> n] [<span class="ddl-option">OFFSET</span> m]</code></td></tr>
    </tbody></table>
    </div>


`LIMIT n` devuelve como máximo `n` filas. `OFFSET m` omite las primeras `m` filas. Las dos cláusulas son opcionales y se pueden utilizar de forma independiente. Con `OFFSET` sin `LIMIT`, se muestran todas las filas restantes.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
    FROM moviles
    ORDER BY precio DESC, id_movil
    OFFSET 3;
    ```

Esta consulta omite los tres primeros móviles del orden indicado y muestra los demás.

Por ejemplo, si queremos mostrar los 10 móviles más caros, deberemos coger los 10 primeros, ordenando por precio en forma descendente:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
      FROM moviles
      ORDER BY precio DESC
      LIMIT 10;
    ```

Si quisiéramos saltar algunos resultados, podemos usar OFFSET. Por ejemplo, mostrar los móviles del 4º al 13º más caros (saltando los 3 primeros):

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
      FROM moviles
      ORDER BY precio DESC
      LIMIT 10 OFFSET 3;
    ```

Aunque es mejor asegurarse de que los valores no sean nulos si no queremos sorpresas:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
      FROM moviles
      WHERE precio IS NOT NULL
      ORDER BY precio DESC
      LIMIT 10;
    ```

Si quisiéramos mostrar todos los móviles excepto los 3 más caros, podemos poner OFFSET sin LIMIT:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
      FROM moviles
      ORDER BY precio DESC
      OFFSET 3;
    ```

## Ejemplos

  1) Mostrar los 5 móviles con mayor precio.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio
      FROM moviles
      ORDER BY precio DESC
      LIMIT 5;
    ```

  2) Mostrar las 4 empresas con más móviles en el catálogo.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      GROUP BY id_empresa
      ORDER BY 2 DESC
      LIMIT 4;
    ```

  3) Mostrar las 10 empresas con más móviles, saltándonos los 3 primeros.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      GROUP BY id_empresa
      ORDER BY 2 DESC
      LIMIT 10 OFFSET 3;
    ```

[Practica con los ejercicios de este apartado](ejercicios_10_la_clusula_limit__offset.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

