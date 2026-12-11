# Ejercicios 23–25

<!-- --8<-- [start:contenido] -->
Utiliza las tablas de Juegos construidas en DDL y cargadas en DML. Crea las vistas y consulta sus resultados con los datos disponibles. Conserva los índices de los ejercicios 21–22.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 23: Vista resumen_compras</span></span> {#ejercicio-23-vista-resumen_compras}

!!! ejercicio "Juegos"

    Crea la vista `resumen_compras` con las bases sin descuentos, con descuento de líneas, con descuento general y el total con IVA. Calcula primero `SUM(cantidad * precio_unitario)`. Para el descuento de líneas, suma `cantidad * precio_unitario * (1 - COALESCE(descuento_linea, 0) / 100.0)`; después multiplica por `(1 - COALESCE(descuento, 0) / 100.0)` y, al final, por `(1 + COALESCE(iva, 0) / 100.0)`. La columna del importe final debe llamarse `total`.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 24: Vista resumen_vendedores</span></span> {#ejercicio-24-vista-resumen_vendedores}

!!! ejercicio "Juegos"

    Crea `resumen_vendedores`: código y nombre del vendedor, total de unidades vendidas y base de sus compras tras los descuentos. Evita duplicar el importe de una compra al reunirla con sus líneas.

### <span class="exercise-title"><span class="exercise-icon">📝</span><span>Ejercicio 25: Vista resumen_categorias</span></span> {#ejercicio-25-vista-resumen_categorias}

!!! ejercicio "Juegos"

    Crea `resumen_categorias`: categoría, unidades vendidas e importe de líneas tras aplicar solo `descuento_linea`.

**Antes de continuar:** Comprueba que las tres vistas aparecen en DBeaver y consulta sus resultados. Los datos deben proceder de la carga de DML; no los vuelvas a insertar.
<!-- --8<-- [end:contenido] -->
