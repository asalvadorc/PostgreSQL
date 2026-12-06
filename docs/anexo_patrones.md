# Anexo de expresiones regulares y patrones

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

Los anclajes `^` y `$` permiten validar el formato completo. Por ejemplo, `'abc123' ~ '[0-9]{3}'` devuelve `true` porque encuentra `123`, mientras que `'abc123' ~ '^[0-9]{3}$'` devuelve `false`.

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
