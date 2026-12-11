# 6. Funciones de agregado

Las **funciones de agregado**, o funciones de dominio agregado, son aquellas que
sacan un resultado a partir de los valores de un determinado campo en un conjunto de
filas. Así tendremos una función para **sumar** los valores de una columna, o
**contar** -los, o mostrar la **media** , o el **máximo** , ...

Actuarán sobre un conjunto de filas determinado, que en principio supondremos que
es toda la tabla (todas las filas de la tabla). En la siguiente pregunta, veremos
que el conjunto de filas sobre el que se calcula una función de agregado, el
podremos cambiar con la cláusula **GROUP BY**.

!!! quote sintaxis "Sintaxis de las funciones de agregado"

    - `COUNT(*)` cuenta las filas. `COUNT(expresion)` cuenta los valores no nulos.

    - `SUM(expresion)` calcula la suma e ignora los valores nulos.

    - `AVG(expresion)` calcula la media e ignora los valores nulos.

    - `VAR_SAMP(expresion)` calcula la varianza de una muestra.

    - `STDDEV(expresion)` calcula la desviación típica de una muestra.

    - `MAX(expresion)` obtiene el valor máximo.

    - `MIN(expresion)` obtiene el valor mínimo.

Por ejemplo, si queremos saber el número de móviles en la plataforma:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT COUNT(*) AS "Número de Juegos"
      FROM moviles;
    ```


!!! note "Nota"
      Es interesante la utilización de alias, para que no aparezcan cabeceras como _**count**_
  

  1) Contar el número total de móviles registrados.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT Count(*)
      FROM moviles;
    ```

  2) Contar el número de móviles de la empresa con ID **1** (Apple).

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT Count(*)
      FROM moviles
      WHERE id_empresa = 1;
    ```

  3) Calcular el precio medio de los móviles de las empresas **2** y **3**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT AVG(precio)
      FROM moviles
      WHERE id_empresa = 2 OR id_empresa = 3;
    ```

  4) Calcular el precio medio de todos los móviles aplicando un descuento teórico del 10%.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT AVG(precio * 0.9)
      FROM moviles;
    ```

  5) Calcular el precio máximo y mínimo de todos los móviles.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT MAX(precio), MIN(precio)
      FROM moviles;
    ```

[Practica con los ejercicios de este apartado](ejercicios_5_funcions_dagregat.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

