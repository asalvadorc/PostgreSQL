# 7. La cláusula HAVING
![alt text](image.png)

Esta cláusula acompaña normalmente a la de **GROUP BY**, y servirá pera
poder elegir algunos grupos que cumplan una determinada condición.

**Funciones numéricas**{.azul}

También podríamos decir que el HAVING está en el GROUP BY, lo que el WHERE está en el SELECT

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>  <span class="ddl-option">FROM</span> <span class="ddl-field">&lt;tablas&gt;</span></code><br/><code>  [<span class="ddl-option">GROUP BY</span> <span class="ddl-field">&lt;columnas&gt;</span>]</code><br/><code>  <span class="ddl-option">HAVING</span> <span class="ddl-field">&lt;condicion&gt;</span></code></td></tr>
    </tbody></table>
    </div>


Únicamente comentaremos el caso en el que acompaña al GROUP BY. Y como hemos dicho, el
que hace es filtrar los grupos: de los grupos resultantes del GROUP BY, sólo saldrán
quienes cumplan la condición.

Esta condición contendrá alguna función de agregado o contendrá columnas
incluidas en el GROUP BY. Fíjese que es lógico, ya que sirve para elegir
grupos una vez hechos, y entonces ya no se podrá ir a un elemento del grupo.

Por ejemplo, esta sentencia servirá para sacar las empresas que tienen más de 2 móviles registrados en la plataforma:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      GROUP BY id_empresa
      HAVING COUNT(*) > 2;
    ```

## Ejemplos

  1) Sacar aquellas empresas que tienen más de un móvil que comienza por la palabra 'iPhone'. De momento solo sacaremos el ID de la empresa.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*)
      FROM moviles
      WHERE modelo LIKE 'iPhone%'
      GROUP BY id_empresa
      HAVING COUNT(*) > 1;
    ```

  2) Calcular el precio máximo, el mínimo y el precio medio de los móviles de aquellas empresas que tienen más de 2 móviles en el catálogo.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, COUNT(*) AS "Número de móviles", MAX(precio) AS Máximo, MIN(precio) AS Mínimo, AVG(precio) AS Media
      FROM moviles
      GROUP BY id_empresa
      HAVING COUNT(*) > 2;
    ```

  3) Sacar el precio medio de aquellas empresas cuya media de precios de móviles es superior a 50 €.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_empresa, AVG(precio) AS "Precio Medio"
      FROM moviles
      GROUP BY id_empresa
      HAVING AVG(precio) > 50;
    ```

[Practica con los ejercicios de este apartado](ejercicios_7_la_clusula_having.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

