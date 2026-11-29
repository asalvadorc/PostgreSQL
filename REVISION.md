# Versión de revisión

La publicación automática genera dos versiones de los mismos apuntes:

- Web habitual: https://asalvadorc.github.io/PostgreSQL/ — DML y DQL no aparecen en el menú.
- Revisión: https://asalvadorc.github.io/PostgreSQL/revision/ — DML y DQL (parte I y parte II) aparecen con todas sus entradas y el resto del menú.

Para revisar directamente DML, una vez publicada la versión:

https://asalvadorc.github.io/PostgreSQL/revision/BD_PostgreSQL_DML/1_introducci/

La revisión es pública y no requiere contraseña. Ocultar una sección del menú de la web habitual no impide acceder a sus páginas mediante enlaces directos.

## Actualizar la revisión

Edita los apuntes en `docs/` como siempre y sube los cambios a `main` o `master`. El flujo `.github/workflows/ci.yml` publica ambas versiones juntas. No hay que mantener dos copias del contenido.

`mkdocs.revision.yml` hereda el diseño y la configuración de `mkdocs.yml`. Los menús adicionales los incorpora `scripts/revision_nav.py`.

## Comprobar en local

```console
mkdocs serve --config-file mkdocs.revision.yml
```

Abre la dirección local que muestre MkDocs. Para comprobar la web habitual, utiliza `mkdocs serve` sin la configuración de revisión.

La publicación de las dos versiones se realiza mediante el flujo de GitHub Actions. Ejecutar `mkdocs gh-deploy` directamente solo publicaría la web habitual y eliminaría la subcarpeta de revisión de esa publicación.
