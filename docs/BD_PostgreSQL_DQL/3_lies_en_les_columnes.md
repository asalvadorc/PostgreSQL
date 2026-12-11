# 4. Alias ​​en las columnas

Tenemos también la posibilidad de dar nombres (_**alias**_) a las columnas que
aparecerán en la cabecera de las columnas correspondientes en el resultado.

!!! quote sintaxis "Sintaxis"

    <div class="syntax-table-wrap">
    <table class="syntax-table syntax-completa">
    <tbody>
    <tr><td><code><span class="ddl-option">SELECT</span> columna1 [<span class="ddl-option">AS</span> alias1] [ , columna2 [<span class="ddl-option">AS</span> alias2] ]</code><br/><code>  <span class="ddl-option">FROM</span> tabla;</code></td></tr>
    </tbody></table>
    </div>


Si queremos que en la cabecera aparezcan más de una palabra, deberemos cerrarlas
con comillas dobles ( **"** ).

Por ejemplo:

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_movil AS "Código Móvil" , modelo
      FROM moviles;
    ```
   
Es especialmente útil la utilización de sobrenombre cuando ponemos una expresión, en
cuenta de una única columna. Si no ponemos sobrenombre, aparece en la cabecera una
algo parecido a **?column?**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo || ' (' || fecha_lanzamiento || ')' AS "Móvil (Lanzamiento)"
      FROM moviles;
    ```

Y aparte de su valor estético, más adelante veremos sentencias SQL en las que
obligatoriamente deberemos poner alias en las columnas que sean el resultado
de una expresión.

## Ejemplos

  1) Mostrar de los móviles, el modelo y el precio, éste último con el nombre **Costo**.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT modelo, precio AS Costo
      FROM moviles;
    ```

  2) Mostrar todos los campos de la tabla **categorias** de forma elegante.

!!! example practica "Pruébalo: Ejecutar la consulta"

    ```sql
    SELECT id_categoria AS "Código Categoría", descripcion AS "Categoría"
      FROM categorias;
    ```

[Practica con los ejercicios de este apartado](ejercicios_3_lies_en_les_columnes.md).

Licenciado bajo la [Licencia Creative Commons Reconocimiento NoComercial
CompartirIgual 3.0](http://creativecommons.org/licenses/by-nc-sa/3.0/)

