# 5. La cláusula WHERE

Nos servirá para establecer filtros. Sólo saldrán las filas que satisfagan la
condición del filtro.

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> <span class="ddl-field">&lt;columnas&gt;</span></code><br/><code>  <span class="ddl-option">FROM</span> <span class="ddl-field">&lt;tablas&gt;</span></code><br/><code>  <span class="ddl-option">WHERE</span> <span class="ddl-field">&lt;condicion&gt;</span>;</code></td></tr>
    </tbody></table>
    </div>


La condición podrá ser una o más de una, unidas en este caso por los operadores
lógicos **AND** , **OR** y **NOT**. Cada condición será una comparación entre
expresiones, donde pueden entrar columnas, constantes, parámetros, funciones válidas
de PostgreSQL, ... unidas por operadores aritméticos. Los operadores que se pueden
utilizar para hacer las comparaciones son:

![](where.png)
<!--
  * **<  <=    =   >= > <> (!=)** (distinto)

  * **BETWEEN** _valor1_**AND** _valor2_ (los valores comprendidos entre valor1 y valor2)

  * **IN** (_lista_de_valors_) si el valor con el que se compara está en la lista de valores (entre paréntesis y valores separados por comas)

  * También podemos utilizar **LIKE** en la condición. En los ejemplos 4, 7 y 8 se ve su utilización. El operador LIKE se utiliza junto con los caracteres "**comodino**": 
  * **%** (equivale a 0 o más caracteres, los que sea)
  * **_** (1 y sólo un carácter, eso sí, lo que sea).

  * **IS [NOT]** es un operador especial para comparar con el valor nulo (**NULL**).
-->
Recordemos por otro lado cómo se escriben las constantes:

  * las constantes **numéricas** van tal cual, sin comillas ni nada (con el **punto** decimal, y no coma decimal)

  * las constantes **alfanuméricas** (de texto) van entre comillas simples

  * las constantes de fecha van entre comillas simples, y PostgreSQL ya hará la conversión

  * por último el valor nulo se escribe **NULL**

## Ejemplos

1) Mostrar las empresas cuya sede está en **Japón**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM empresas
      WHERE sede LIKE '%Japón%';
    ```

2) Mostrar todas las empresas de **Corea del Sur** (id_pais = 2).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM empresas
      WHERE id_pais = 2;
    ```

3) Mostrar los móviles de la empresa **Xiaomi** con un precio superior a **40 €**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM moviles
      WHERE id_empresa = 3 AND precio > 40;
    ```

4) Mostrar los productos de las categorías **1, 2 o 3**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM productos
      WHERE id_categoria = 1 OR id_categoria = 2 OR id_categoria = 3;
    ```

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM productos
      WHERE id_categoria >= 1 AND id_categoria <= 3;
    ```

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM productos
      WHERE id_categoria BETWEEN 1 AND 3;
    ```

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM productos
      WHERE id_categoria IN (1, 2, 3);
    ```

5) Mostrar los móviles de la empresa **O'Reilly Mobile** (Ejemplo de cómo manejar la comilla simple doblándola).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM empresas
      WHERE nombre = 'O''Reilly Mobile';
    ```

6) Mostrar el modelo de los móviles que comienzan por **i**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo
      FROM moviles
      WHERE modelo LIKE 'i%';
    ```

7) Mostrar los móviles que tienen exactamente **5** caracteres en su modelo (usando `_`).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM moviles
      WHERE modelo LIKE '_____';
    ```

8) Mostrar todos los móviles cuyo modelo solo consta de una palabra (no tienen espacios en blanco).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM moviles
      WHERE modelo NOT LIKE '% %';
    ```

9) Mostrar a los vendedores que no tienen asignado un jefe (id_jefe es nulo).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT *
      FROM vendedores
      WHERE id_jefe IS NULL;
    ```

[Practica con los ejercicios de este apartado](ejercicios_4_la_clusula_where.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

