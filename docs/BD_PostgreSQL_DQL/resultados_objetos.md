# Resultados de índices, vistas y secuencias

## Objetos de la base de datos

Estos ejercicios tienen numeración propia. En DBeaver, actualiza el esquema antes de comprobar los objetos.

??? success "Ejercicio 21 · Índice de jugadores"

    En **jugadores → Índices**, aparece `i_jugadores_nombre` sobre `nombre`.

??? success "Ejercicio 22 · Índice de vendedores"

    En **vendedores → Índices**, aparece `i_vendedores_cp_direccion` con `codigo_postal` ascendente y `direccion` descendente, en ese orden.

??? success "Ejercicio 23 · resumen_compras"

    | id_compra | fecha | id_jugador | id_vendedor | base_sin_descuentos | base_descuento_lineas | base_descuento_general | total |
    | --- | --- | --- | --- | --- | --- | --- | --- |
    | 1 | Fecha de la práctica | 1 | 2 | 79.80 | 79.8000 | 71.8200 | 86.9022 |
    | 3 | 2024-01-10 | 4 | 5 | 104.99 | 102.7400 | 102.7400 | 124.3154 |
    | 4 | 2024-01-15 | 8 | 6 | 524.98 | 474.9810 | 427.4829 | 517.2543 |
    | 5 | 2024-02-05 | 5 | 5 | 119.97 | 116.9705 | 116.9705 | 141.5343 |
    | 6 | 2024-03-04 | 8 | 6 | 149.98 | 146.9805 | 139.6315 | 168.9541 |
    | 7 | 2024-03-12 | 6 | 5 | 799.98 | 799.9800 | 799.9800 | 967.9758 |
    | 8 | 2024-03-20 | 7 | 6 | 79.97 | 74.9720 | 74.9720 | 90.7161 |
    | 9 | 2024-07-02 | 8 | 5 | 1344.00 | 1341.7500 | 1207.5750 | 1461.1658 |
    | 10 | 2024-09-10 | 9 | 6 | 90.00 | 90.0000 | 90.0000 | 108.9000 |
    | 11 | 2024-10-01 | 10 | 5 | 299.99 | 299.9900 | 284.9905 | 344.8385 |
    | 12 | 2024-10-15 | 4 | 6 | 1899.00 | 1709.1000 | 1709.1000 | 2068.0110 |
    | 13 | 2024-11-05 | 5 | 5 | 499.99 | 499.9900 | 424.9915 | 514.2397 |
    | 14 | 2024-12-02 | 8 | 6 | 1219.90 | 1212.1515 | 1212.1515 | 1466.7033 |

??? success "Ejercicio 24 · resumen_vendedores"

    | id_vendedor | nombre | unidades | importe |
    | --- | --- | --- | --- |
    | 2 | Mateo Vidal | 2 | 71.8200 |
    | 5 | Marcos Vidal | 11 | 2937.2475 |
    | 6 | Elena García | 21 | 3653.3379 |

??? success "Ejercicio 25 · resumen_categorias"

    | descripcion | unidades | importe |
    | --- | --- | --- |
    | Consolas | 9 | 5858.0310 |
    | Merchandising | 6 | 132.4430 |
    | Periféricos | 10 | 585.2005 |
    | Realidad virtual | 2 | 79.8000 |
    | Videojuegos | 7 | 293.9310 |

??? success "Ejercicio 26 · Secuencia explícita"

    Los dos vendedores reciben los códigos **1000** y **1005**. El último valor de la secuencia en esa sesión es **1005**.

??? success "Ejercicio 27 · Secuencia por defecto"

    Los dos jugadores reciben los códigos **2000** y **2001** de forma automática al omitir el identificador.

