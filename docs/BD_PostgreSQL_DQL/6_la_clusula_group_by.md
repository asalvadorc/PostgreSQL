# 7. La cláusula GROUP BY

Agrupa todas las filas con valores iguales de una o unas columnas

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>  <span class="ddl-option">FROM</span> <span class="ddl-field">&lt;tablas&gt;</span></code><br/><code>  <span class="ddl-option">GROUP BY</span> <span class="ddl-field">&lt;columnas&gt;</span></code></td></tr>
    </tbody></table>
    </div>


Por cada fila con valores iguales de las columnas de la cláusula **GROUP BY** ,
saca sólo una, es decir, las agrupa.

Las **funciones de agregado** cogen todo su sentido y potencia combinadas con **GROUP BY**: devolverán un valor por cada grupo. Así, por ejemplo, esta sentencia sacará cuántos móviles hay en cada empresa:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      GROUP BY id_empresa;
    ```

> Si queremos excluir filas para que no entren en las agrupaciones, lo haremos por medio de la cláusula **WHERE**. Por ejemplo, contar solo los móviles con un precio superior a 30 € por cada empresa:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      WHERE precio > 30
      GROUP BY id_empresa;
    ```

Cuando tenemos agrupaciones de filas, bien porque utilizamos la cláusula GROUP BY, bien porque entre las columnas que se eligen en el SELECT hay alguna función de agregado, o ambas cosas a la vez, se pueden cometer errores con una relativa facilidad. Cuando hay una agrupación **todas las columnas que seleccionamos con el SELECT tendrán que estar en el GROUP BY, o bien estar dentro de una función de agregado**. De lo contrario nos dará error.

Por ejemplo, esta consulta funciona bien, puesto que nos dice la empresa y el número de móviles que tiene cada una:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      GROUP BY id_empresa;
    ```

Pero ésta no:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*), modelo
      FROM moviles
      GROUP BY id_empresa;
    ```

Es sintácticamente incorrecta: si agrupamos todos los móviles de la misma empresa, ¿cómo podemos mostrar el modelo individual de cada móvil en la misma fila?

Por ejemplo, esta consulta nos da el precio del móvil más caro de cada empresa:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, MAX(precio)
      FROM moviles
      GROUP BY id_empresa;
    ```

Pero si intentamos mostrar también el modelo del móvil más caro de cada empresa:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, MAX(precio), modelo
      FROM moviles
      GROUP BY id_empresa;
    ```

Nos daría un error de sintaxis porque `modelo` no está en la cláusula GROUP BY ni en una función de agregado.

## Ejemplos

  1) Contar el número de empresas de cada país.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_pais, COUNT(*)
      FROM empresas
      GROUP BY id_pais;
    ```

  2) Contar el número de empresas en cada sede (país/ciudad).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT sede, COUNT(*)
      FROM empresas
      GROUP BY sede;
    ```

  3) Calcular el precio máximo, mínimo y medio de los móviles de cada empresa.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, MAX(precio), MIN(precio), AVG(precio)
      FROM moviles
      GROUP BY id_empresa;
    ```

  4) Agrupar por múltiples campos: Contar productos por categoría y nivel de stock.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_categoria, stock, COUNT(*)
      FROM productos
      GROUP BY id_categoria, stock;
    ```

[Practica con los ejercicios de este apartado](ejercicios_6_la_clusula_group_by.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

