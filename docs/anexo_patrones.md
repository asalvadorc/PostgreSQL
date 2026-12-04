# Anexo de expresiones regulares y patrones

Una restricción `CHECK` puede validar el formato de un texto al insertar o modificar datos. Dentro de la condición, `LIKE` compara el texto con un patrón de comodines y `~` comprueba si el texto contiene una coincidencia con una expresión regular.

## Patrones con LIKE dentro de CHECK

`LIKE` compara el patrón con el texto completo. `%` representa cero o más caracteres y `_` representa exactamente un carácter.

| Condición de validación | Admite textos que… | Ejemplo |
| --- | --- | --- |
| `CHECK (nombre LIKE 'Pro%')` | Empiezan por `Pro`. | `Producto` |
| `CHECK (nombre LIKE '%Pro')` | Terminan en `Pro`. | `Mando Pro` |
| `CHECK (nombre LIKE '%Pro%')` | Contienen `Pro` en cualquier posición. | `Mando Pro XL` |
| `CHECK (referencia LIKE 'PG__')` | Empiezan por `PG` y tienen dos caracteres más. | `PG01`, `PGAB` |

Para exigir un guion bajo literal después de `PG`, puedes elegir `!` como carácter de escape y escribir `!_` en el patrón.

```sql
CHECK (referencia LIKE 'PG!_%' ESCAPE '!')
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
CREATE TABLE telefonos_prueba (
    telefono TEXT NOT NULL CHECK (telefono ~ '^[0-9]{9}$')
);

CREATE DOMAIN dom_codigo_postal AS VARCHAR(5)
    CHECK (VALUE ~ '^[0-9]{5}$');
```

Un `CHECK` rechaza el valor cuando la condición devuelve `false`. Al comparar `NULL` con un patrón, el resultado es `NULL` y la restricción lo acepta. Declara `NOT NULL` en la columna si el dato es obligatorio. Guarda códigos postales y otros identificadores como texto para conservar ceros iniciales como el de `08001`.

| Formato de los ejercicios | Expresión regular | Válido | No válido |
| --- | --- | --- | --- |
| Código de barras de 13 dígitos | `^[0-9]{13}$` | `0123456789012` | `123456789012` |
| Código postal de 5 dígitos | `^[0-9]{5}$` | `08001` | `08A01` |
| Referencia de pago con `PG` y 10 dígitos | `^PG[0-9]{10}$` | `PG0000000001` | `PG000000000A` |
| Código de categoría con 3 letras mayúsculas y 2 dígitos | `^[A-Z]{3}[0-9]{2}$` | `RPG01` | `RPG001` |

`CHECK (referencia LIKE 'PG__________')` exige el prefijo `PG` y diez caracteres después. Si esos diez caracteres deben ser dígitos, usa `CHECK (referencia ~ '^PG[0-9]{10}$')`.

Consulta la documentación de [patrones](https://www.postgresql.org/docs/17/functions-matching.html) y [restricciones](https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-CHECK-CONSTRAINTS) de PostgreSQL 17.
