# La restricción CHECK

`CHECK` permite expresar una **condición que deben cumplir los datos de una fila**. La condición se escribe entre paréntesis y puede incluir comparaciones, operadores lógicos y funciones. Se comprueba al insertar o modificar los datos.

Un `CHECK` rechaza una fila cuando la condición es falsa. Si la condición da como resultado `NULL`, la fila se acepta. Para impedir que una columna tenga valores nulos, añade también la restricción `NOT NULL`.

!!! quote sintaxis "Sintaxis de CHECK"

    <p><code><span class="ddl-constraint">CHECK</span> (<span class="ddl-constraint">condicion</span>)</code></p>

    - <code class="ddl-constraint">condicion</code>: expresión lógica sobre una o varias columnas de la misma fila.
    - Los paréntesis de <code class="ddl-constraint">CHECK (condicion)</code> son obligatorios.

**Formas habituales de construir la condición**

Los siguientes fragmentos muestran distintas reglas posibles.

| Recurso | Sintaxis de la condición | Ejemplo de restricción |
| --- | --- | --- |
| Comparación | `=`, `<>`, `<`, `<=`, `>`, `>=` | `CHECK (salario >= 0)` |
| Intervalo | `campo BETWEEN minimo AND maximo` | `CHECK (salario BETWEEN 0 AND 10000)` |
| Lista de valores | `campo IN (valor1, valor2, ...)` | `CHECK (parentesco IN ('hijo', 'hija', 'conyuge', 'otro'))` |
| Varias condiciones obligatorias | `condicion1 AND condicion2` | `CHECK (salario >= 0 AND salario <= 10000)` |
| Condiciones alternativas | `condicion1 OR condicion2` | `CHECK (codigo_departamento <> 1 OR salario >= 1500)` |
| Negación | `NOT (condicion)` | `CHECK (NOT (parentesco = 'otro'))` |
| Patrón de texto | `campo LIKE 'patron'` | `CHECK (nombre LIKE 'A%')` |
| Expresión regular | `campo ~ 'patron'` | `CHECK (telefono ~ '^[0-9]{9}$')` |
| Función sobre un valor | `funcion(campo)` dentro de una condición | `CHECK (char_length(nombre) >= 3)` |



`BETWEEN` incluye los dos extremos. También pueden utilizarse `NOT BETWEEN`, `NOT IN` y `NOT LIKE`.

**Combinar condiciones con AND y OR**

`AND` exige que se cumplan ambas condiciones; `OR` admite que se cumpla una de ellas. Utiliza paréntesis para dejar clara la agrupación, especialmente cuando se mezclan ambos operadores.

Por ejemplo, esta restricción exige que los empleados del departamento 1 tengan un salario de al menos 1500:

```sql
CHECK (codigo_departamento <> 1 OR salario >= 1500)
```

Si el departamento es distinto de 1, la primera condición permite la fila. Si es 1, debe cumplirse la condición del salario. Esta forma permite expresar una regla del tipo **«si ocurre A, entonces debe cumplirse B»**.

**CHECK y los valores nulos**

`CHECK` rechaza la fila cuando la condición resulta **falsa**. Si resulta verdadera o desconocida por un `NULL`, la acepta. Por eso `CHECK (salario >= 0)` no impide un salario nulo.

La condición puede utilizar una o varias columnas de **la misma fila**, pero no consultar otras filas o tablas mediante subconsultas.

Consulta la [documentación de CHECK en PostgreSQL 17](https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-CHECK-CONSTRAINTS).

## Patrones y expresiones regulares

Una restricción `CHECK` puede validar el formato de un texto al insertar o modificar datos. Dentro de la condición, `LIKE` compara el texto con un patrón de comodines y `~` comprueba si el texto contiene una coincidencia con una expresión regular.

## Patrones con LIKE dentro de CHECK

`LIKE` compara el patrón con el texto completo. `%` representa cero o más caracteres y `_` representa exactamente un carácter.

| Condición de validación | Admite textos que… | Ejemplo |
| --- | --- | --- |
| `CHECK (etiqueta LIKE 'Sala%')` | Empiezan por `Sala`. | `Sala Norte` |
| `CHECK (archivo LIKE '%.pdf')` | Terminan en `.pdf`. | `plano.pdf` |
| `CHECK (titulo LIKE '%taller%')` | Contienen `taller` en cualquier posición. | `Horario del taller` |
| `CHECK (sector LIKE 'A_')` | Empiezan por `A` y tienen un carácter más. | `A3`, `AB` |

Para exigir un guion bajo literal después de `aula`, puedes elegir `!` como carácter de escape y escribir `!_` en el patrón.

```sql
CHECK (etiqueta LIKE 'aula!_%' ESCAPE '!')
```

## Expresiones regulares con ~

Una expresión regular puede indicar qué caracteres se admiten, cuántas veces aparecen y dónde deben aparecer. `~` busca una coincidencia en cualquier posición, `~*` hace lo mismo sin distinguir mayúsculas de minúsculas y `!~` comprueba que no haya coincidencia.

| Símbolo | Significado |
| --- | --- |
| `^` y `$` | Inicio y final del texto, respectivamente. |
| `[0-9]` | Un dígito del 0 al 9. |
| `[A-Z]` | Una letra mayúscula del rango A–Z. |
| `.` | Un carácter cualquiera. |
| `{n}` | Exactamente `n` repeticiones del elemento anterior. |
| `*`, `+` y `?` | Cero o más, una o más, y cero o una repetición, respectivamente. |

Los anclajes `^` y `$` permiten validar el formato completo. Por ejemplo, `'abc123' ~ '[0-9]{3}'` devuelve `true` porque encuentra tres dígitos consecutivos (`123`) dentro del texto.

En cambio, `'abc123' ~ '^[0-9]{3}$'` devuelve `false` porque el texto empieza por `abc`. El anclaje `^` exige que los tres dígitos aparezcan al principio del texto y `$` exige que el texto termine justo después del tercer dígito. Por tanto, solo se aceptan textos formados por exactamente tres dígitos.

## Validar formatos con CHECK

En una restricción de columna se usa el nombre de la columna. En un dominio se usa `VALUE` para representar el valor que se valida.

```sql
CREATE TABLE planos (
    archivo TEXT NOT NULL CHECK (archivo ~ '^[a-z]+[.]pdf$')
);

CREATE DOMAIN dom_casilla AS TEXT
    CHECK (VALUE ~ '^[A-H][1-8]$');
```

Un `CHECK` rechaza el valor cuando la condición devuelve `false`. Al comparar `NULL` con un patrón, el resultado es `NULL` y la restricción lo acepta. Declara `NOT NULL` en la columna si el dato es obligatorio. Guarda como texto los identificadores cuyos ceros iniciales sean significativos, como el número de taquilla `0042`.

| Formato | Expresión regular | Válido | No válido |
| --- | --- | --- | --- |
| Archivo con nombre en minúsculas y extensión `.pdf` | `^[a-z]+[.]pdf$` | `plano.pdf` | `Plano.pdf` |
| Casilla de ajedrez con letra mayúscula | `^[A-H][1-8]$` | `D4` | `D9` |
| Taquilla con cuatro dígitos | `^[0-9]{4}$` | `0042` | `A042` |
| Planta de un edificio con un dígito y un sufijo `B` opcional | `^[0-9]B?$` | `3B` | `3C` |

`CHECK (sector LIKE 'A_')` admite cualquier carácter después de `A`. Si ese carácter debe ser un dígito, usa `CHECK (sector ~ '^A[0-9]$')`.

Consulta la documentación de [patrones](https://www.postgresql.org/docs/17/functions-matching.html) y [restricciones](https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-CHECK-CONSTRAINTS) de PostgreSQL 17.
