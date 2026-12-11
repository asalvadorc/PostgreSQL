# 10. El predicado DISTINCT

Por defecto, si no especificamos lo contrario, saldrán _todas_ las filas de la tabla o tablas que cumplan las condiciones. Así, por ejemplo, si de la tabla de móviles quisiéramos mostrar únicamente el ID de la empresa, nos saldría por ejemplo el 1 (Apple) en tantas filas como móviles de Apple tengamos (concretamente 3 en nuestros datos iniciales).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT ALL id_empresa
      FROM moviles;
    ```

Este resultado no es el más útil si queremos una lista de "Empresas que tienen móviles en el catálogo". Sería mejor si saliera el ID 1 solo una vez. Esto lo conseguiremos con el predicado **DISTINCT**.

En definitiva lo que hará el predicado DISTINCT será mostrar las filas distintas
del resultado que pedimos. Si sólo pedimos un campo, sacará los valores
diferentes de este campo. Si pedimos más de un campo, sacará los valores diferentes
para el conjunto de los campos (es decir las filas diferentes, que en un campo pueden
coincidir, pero no en el conjunto de todos los campos)

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-option">DISTINCT</span> <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>  <span class="ddl-option">FROM</span> <span class="ddl-field">&lt;tablas&gt;</span>;</code></td></tr>
    </tbody></table>
    </div>


Así, en el ejemplo anterior:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT DISTINCT id_empresa
      FROM moviles;
    ```

Existe una variante del DISTINCT que soporta PostgreSQL: poner el DISTINCT dentro de una función de agregado, como por ejemplo **COUNT**. El resultado es que contará los valores diferentes del campo.

Así, por ejemplo, si queremos contar cuántas empresas diferentes tienen móviles en el catálogo, la consulta es:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT COUNT(DISTINCT id_empresa)
      FROM moviles;
    ```

## Ejemplos

  1) Mostrar las sedes (países/ciudades) donde se encuentran las empresas.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT DISTINCT sede
      FROM empresas;
    ```

  2) Mostrar los distintos países que tienen empresas registradas.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT DISTINCT id_pais
      FROM empresas;
    ```

  3) Mostrar las distintas combinaciones de país y sede de las empresas.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT DISTINCT id_pais, sede
      FROM empresas
      ORDER BY 1;
    ```

[Practica con los ejercicios de este apartado](ejercicios_9_el_predicat_distinct.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

