# Resultados de los ejercicios de DQL básico

[Ver los enunciados](ejercicios_todo_el_tema.md)

🦫 Ejecuta tu consulta en DBeaver y despliega el ejercicio para comparar las filas y los valores. Si el enunciado no pide un orden concreto, las filas pueden aparecer en otro orden.

!!! note "Datos de referencia"

    Estos resultados corresponden a **Juegos** después del ejercicio 11 de DML y de la [carga complementaria de DQL](../BD_PostgreSQL_DQL/0_introducci.md#preparar-los-datos-de-juegos-para-los-ejercicios). Debes tener **17 productos, 11 jugadores, 13 compras y 29 líneas**.

    Los identificadores pueden variar si las secuencias no empezaron en 1. «Fecha de la práctica» representa la fecha de la compra de Alex Torres. Aquí se realizó en el cuarto trimestre. Los decimales largos se muestran redondeados a cuatro cifras.

## 1–4 · Consultas básicas

??? success "Ejercicio 1 · 17 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 1 | Visor VR | 249.90 | 5 | 1 | 1 |
    | 2 | Mando VR | 39.90 | 8 | `NULL` | 1 |
    | 3 | Micrófono Stream USB | 83.90 | 8 | 2 | 2 |
    | 4 | Luz para streaming | 26.15 | 12 | 3 | 2 |
    | 6 | Figura pixelada | 18.50 | 6 | 2 | 4 |
    | 7 | Elden Ring | 59.99 | 20 | 5 | 5 |
    | 8 | Minecraft | 29.99 | 30 | 5 | 5 |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 8 | 2 | 3 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | `NULL` | 2 | 3 |
    | 14 | Mando: Xbox Wireless | 59.99 | 7 | `NULL` | 3 |
    | 15 | Camiseta: Creeper | 19.99 | 15 | 3 | 4 |
    | 16 | Figura: Hollow Knight | 24.99 | 10 | 2 | 4 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |

??? success "Ejercicio 2 · 6 filas"

    | id_vendedor | nombre | id_ciudad |
    | --- | --- | --- |
    | 1 | Paula Serra | 1 |
    | 2 | Mateo Vidal | 2 |
    | 3 | Nora Soler | 3 |
    | 4 | Alicia Damborenea | 4 |
    | 5 | Marcos Vidal | 5 |
    | 6 | Elena García | 6 |

??? success "Ejercicio 3 · 17 filas"

    | id_producto | nombre | precio | precio_incrementado |
    | --- | --- | --- | --- |
    | 1 | Visor VR | 249.90 | 262.3950 |
    | 2 | Mando VR | 39.90 | 41.8950 |
    | 3 | Micrófono Stream USB | 83.90 | 88.0950 |
    | 4 | Luz para streaming | 26.15 | 27.4575 |
    | 6 | Figura pixelada | 18.50 | 19.4250 |
    | 7 | Elden Ring | 59.99 | 62.9895 |
    | 8 | Minecraft | 29.99 | 31.4895 |
    | 9 | PlayStation 5 | 499.99 | 524.9895 |
    | 10 | Nintendo Switch | 299.99 | 314.9895 |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 47.2500 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 94.4895 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | 73.4895 |
    | 14 | Mando: Xbox Wireless | 59.99 | 62.9895 |
    | 15 | Camiseta: Creeper | 19.99 | 20.9895 |
    | 16 | Figura: Hollow Knight | 24.99 | 26.2395 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 1363.9500 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 1993.9500 |

??? success "Ejercicio 4 · 11 filas"

    | jugador |
    | --- |
    | Alex Torres. Calle Sol 10 (sin CP) |
    | Berta Gil. (sin dirección) (sin CP) |
    | Clara Roca. Calle Mayor 7 (sin CP) |
    | Juan Pérez López. Calle Mayor 10 (28001) |
    | Marta Sánchez Vidal. Avinguda Diagonal 50 (08001) |
    | Luis Villalonga García. Calle del Mar 5 (12001) |
    | Sara Vidal Villalonga. (sin dirección) (28002) |
    | Álex García Torres. Calle Sol 8 (sin CP) |
    | Noa López Serra. (sin dirección) (12002) |
    | Hugo Martín Ruiz. Calle Luna 4 (08002) |
    | Paula Serra Gil. Calle Estación 2 (28801) |

    En esta presentación, los datos ausentes se indican con «sin dirección» y «sin CP».

## 5–6 · Alias

??? success "Ejercicio 5 · 13 filas"

    | Número Compra | Fecha | Código Vendedor |
    | --- | --- | --- |
    | 1 | Fecha de la práctica | 2 |
    | 3 | 2024-01-10 | 5 |
    | 4 | 2024-01-15 | 6 |
    | 5 | 2024-02-05 | 5 |
    | 6 | 2024-03-04 | 6 |
    | 7 | 2024-03-12 | 5 |
    | 8 | 2024-03-20 | 6 |
    | 9 | 2024-07-02 | 5 |
    | 10 | 2024-09-10 | 6 |
    | 11 | 2024-10-01 | 5 |
    | 12 | 2024-10-15 | 6 |
    | 13 | 2024-11-05 | 5 |
    | 14 | 2024-12-02 | 6 |

??? success "Ejercicio 6 · 17 filas"

    | Código | Producto | Precio | Stock | Stock mínimo | Categoría |
    | --- | --- | --- | --- | --- | --- |
    | 1 | Visor VR | 249.90 | 5 | 1 | 1 |
    | 2 | Mando VR | 39.90 | 8 | `NULL` | 1 |
    | 3 | Micrófono Stream USB | 83.90 | 8 | 2 | 2 |
    | 4 | Luz para streaming | 26.15 | 12 | 3 | 2 |
    | 6 | Figura pixelada | 18.50 | 6 | 2 | 4 |
    | 7 | Elden Ring | 59.99 | 20 | 5 | 5 |
    | 8 | Minecraft | 29.99 | 30 | 5 | 5 |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 8 | 2 | 3 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | `NULL` | 2 | 3 |
    | 14 | Mando: Xbox Wireless | 59.99 | 7 | `NULL` | 3 |
    | 15 | Camiseta: Creeper | 19.99 | 15 | 3 | 4 |
    | 16 | Figura: Hollow Knight | 24.99 | 10 | 2 | 4 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |

## 7–14 · Filtros

??? success "Ejercicio 7 · 3 filas"

    | id_jugador | nombre | direccion | codigo_postal | id_ciudad |
    | --- | --- | --- | --- | --- |
    | 4 | Juan Pérez López | Calle Mayor 10 | 28001 | 4 |
    | 7 | Sara Vidal Villalonga | `NULL` | 28002 | 4 |
    | 8 | Álex García Torres | Calle Sol 8 | `NULL` | 4 |

??? success "Ejercicio 8 · 3 filas"

    | id_compra | fecha | id_jugador | id_vendedor | iva | descuento |
    | --- | --- | --- | --- | --- | --- |
    | 6 | 2024-03-04 | 8 | 6 | 21.00 | 5.00 |
    | 7 | 2024-03-12 | 6 | 5 | 21.00 | `NULL` |
    | 8 | 2024-03-20 | 7 | 6 | 21.00 | 0.00 |

??? success "Ejercicio 9 · 4 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |

??? success "Ejercicio 10 · 3 filas"

    | id_jugador | nombre | direccion | codigo_postal | id_ciudad |
    | --- | --- | --- | --- | --- |
    | 2 | Berta Gil | `NULL` | `NULL` | 2 |
    | 7 | Sara Vidal Villalonga | `NULL` | 28002 | 4 |
    | 9 | Noa López Serra | `NULL` | 12002 | 6 |

??? success "Ejercicio 11 · 2 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 2 | Mando VR | 39.90 | 8 | `NULL` | 1 |
    | 14 | Mando: Xbox Wireless | 59.99 | 7 | `NULL` | 3 |

??? success "Ejercicio 12 · 2 filas"

    | id_jugador | nombre | direccion | codigo_postal | id_ciudad |
    | --- | --- | --- | --- | --- |
    | 6 | Luis Villalonga García | Calle del Mar 5 | 12001 | 6 |
    | 7 | Sara Vidal Villalonga | `NULL` | 28002 | 4 |

??? success "Ejercicio 13 · 9 filas"

    | id_jugador | nombre | direccion | codigo_postal | id_ciudad |
    | --- | --- | --- | --- | --- |
    | 1 | Alex Torres | Calle Sol 10 | `NULL` | 1 |
    | 2 | Berta Gil | `NULL` | `NULL` | 2 |
    | 3 | Clara Roca | Calle Mayor 7 | `NULL` | 3 |
    | 4 | Juan Pérez López | Calle Mayor 10 | 28001 | 4 |
    | 5 | Marta Sánchez Vidal | Avinguda Diagonal 50 | 08001 | 5 |
    | 8 | Álex García Torres | Calle Sol 8 | `NULL` | 4 |
    | 9 | Noa López Serra | `NULL` | 12002 | 6 |
    | 10 | Hugo Martín Ruiz | Calle Luna 4 | 08002 | 5 |
    | 11 | Paula Serra Gil | Calle Estación 2 | 28801 | 1 |

??? success "Ejercicio 14 · 2 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 8 | 2 | 3 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |

## 15–20 · Funciones de agregado

??? success "Ejercicio 15 · 1 fila"

    | jugadores_sin_datos |
    | --- |
    | 6 |

??? success "Ejercicio 16 · 1 fila"

    | apariciones | unidades |
    | --- | --- |
    | 3 | 3 |

??? success "Ejercicio 17 · 1 fila"

    | stock_medio |
    | --- |
    | 9.3750 |

??? success "Ejercicio 18 · 1 fila"

    | stock_medio |
    | --- |
    | 8.8235 |

??? success "Ejercicio 19 · 1 fila"

    | compras |
    | --- |
    | 2 |

??? success "Ejercicio 20 · 1 fila"

    | maximo | minimo | media |
    | --- | --- | --- |
    | 15.00 | 0.00 | 4.5833 |

## 21–27 · Agrupaciones

??? success "Ejercicio 21 · 3 filas"

    | provincia | jugadores |
    | --- | --- |
    | Madrid | 5 |
    | Barcelona | 3 |
    | Castellón | 3 |

??? success "Ejercicio 22 · 11 filas"

    | ciudad | codigo_postal | jugadores |
    | --- | --- | --- |
    | Alcalá de Henares | 28801 | 1 |
    | Alcalá de Henares | `NULL` | 1 |
    | Terrassa | `NULL` | 1 |
    | Vila-real | `NULL` | 1 |
    | Madrid | 28001 | 1 |
    | Madrid | 28002 | 1 |
    | Madrid | `NULL` | 1 |
    | Barcelona | 08001 | 1 |
    | Barcelona | 08002 | 1 |
    | Castellón de la Plana | 12001 | 1 |
    | Castellón de la Plana | 12002 | 1 |

??? success "Ejercicio 23 · 10 filas"

    | id_vendedor | id_jugador | compras |
    | --- | --- | --- |
    | 2 | 1 | 1 |
    | 5 | 4 | 1 |
    | 5 | 5 | 2 |
    | 5 | 6 | 1 |
    | 5 | 8 | 1 |
    | 5 | 10 | 1 |
    | 6 | 4 | 1 |
    | 6 | 7 | 1 |
    | 6 | 8 | 3 |
    | 6 | 9 | 1 |

??? success "Ejercicio 24 · 3 filas"

    | trimestre | compras |
    | --- | --- |
    | 1 | 6 |
    | 3 | 2 |
    | 4 | 5 |

    Si hiciste la práctica en otro trimestre, cuenta la compra de Alex Torres en el trimestre correspondiente.

??? success "Ejercicio 25 · 13 filas"

    | id_producto | lineas | unidades | maxima | minima |
    | --- | --- | --- | --- | --- |
    | 2 | 1 | 2 | 2 | 2 |
    | 7 | 3 | 3 | 1 | 1 |
    | 8 | 3 | 4 | 2 | 1 |
    | 9 | 4 | 4 | 1 | 1 |
    | 10 | 3 | 3 | 1 | 1 |
    | 11 | 4 | 5 | 2 | 1 |
    | 12 | 2 | 2 | 1 | 1 |
    | 13 | 1 | 1 | 1 | 1 |
    | 14 | 2 | 2 | 1 | 1 |
    | 15 | 1 | 2 | 2 | 2 |
    | 16 | 3 | 4 | 2 | 1 |
    | 17 | 1 | 1 | 1 | 1 |
    | 18 | 1 | 1 | 1 | 1 |

??? success "Ejercicio 26 · 6 filas"

    | id_categoria | descripcion | productos | precio_medio |
    | --- | --- | --- | --- |
    | 1 | Realidad virtual | 2 | 144.9000 |
    | 2 | Streaming | 2 | 55.0250 |
    | 3 | Periféricos | 4 | 66.2425 |
    | 4 | Merchandising | 3 | 21.1600 |
    | 5 | Videojuegos | 2 | 44.9900 |
    | 6 | Consolas | 4 | 999.4950 |

??? success "Ejercicio 27 · 13 filas"

    | id_compra | base |
    | --- | --- |
    | 1 | 79.80 |
    | 3 | 104.99 |
    | 4 | 524.98 |
    | 5 | 119.97 |
    | 6 | 149.98 |
    | 7 | 799.98 |
    | 8 | 79.97 |
    | 9 | 1344.00 |
    | 10 | 90.00 |
    | 11 | 299.99 |
    | 12 | 1899.00 |
    | 13 | 499.99 |
    | 14 | 1219.90 |

## 28–33 · Filtros de grupos

??? success "Ejercicio 28 · 6 filas"

    | id_producto | media |
    | --- | --- |
    | 7 | 1.0000 |
    | 8 | 1.3333 |
    | 9 | 1.0000 |
    | 10 | 1.0000 |
    | 11 | 1.2500 |
    | 16 | 1.3333 |

??? success "Ejercicio 29 · 1 fila"

    | nombre | jugadores |
    | --- | --- |
    | Madrid | 3 |

??? success "Ejercicio 30 · 1 fila"

    | id_categoria | descripcion | productos_caros |
    | --- | --- | --- |
    | 6 | Consolas | 2 |

??? success "Ejercicio 31 · 3 filas"

    | id_jugador | compras |
    | --- | --- |
    | 4 | 2 |
    | 5 | 2 |
    | 8 | 4 |

??? success "Ejercicio 32 · 1 fila"

    | id_jugador | compras |
    | --- | --- |
    | 8 | 2 |

??? success "Ejercicio 33 · 1 fila"

    | id_compra | base | base_con_descuentos |
    | --- | --- | --- |
    | 14 | 1219.90 | 1212.1515 |

## 34–38 · Ordenación

??? success "Ejercicio 34 · 11 filas"

    | id_jugador | nombre | direccion | codigo_postal | id_ciudad |
    | --- | --- | --- | --- | --- |
    | 11 | Paula Serra Gil | Calle Estación 2 | 28801 | 1 |
    | 1 | Alex Torres | Calle Sol 10 | `NULL` | 1 |
    | 2 | Berta Gil | `NULL` | `NULL` | 2 |
    | 3 | Clara Roca | Calle Mayor 7 | `NULL` | 3 |
    | 4 | Juan Pérez López | Calle Mayor 10 | 28001 | 4 |
    | 7 | Sara Vidal Villalonga | `NULL` | 28002 | 4 |
    | 8 | Álex García Torres | Calle Sol 8 | `NULL` | 4 |
    | 5 | Marta Sánchez Vidal | Avinguda Diagonal 50 | 08001 | 5 |
    | 10 | Hugo Martín Ruiz | Calle Luna 4 | 08002 | 5 |
    | 6 | Luis Villalonga García | Calle del Mar 5 | 12001 | 6 |
    | 9 | Noa López Serra | `NULL` | 12002 | 6 |

??? success "Ejercicio 35 · 17 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 1 | Visor VR | 249.90 | 5 | 1 | 1 |
    | 2 | Mando VR | 39.90 | 8 | `NULL` | 1 |
    | 3 | Micrófono Stream USB | 83.90 | 8 | 2 | 2 |
    | 4 | Luz para streaming | 26.15 | 12 | 3 | 2 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |
    | 14 | Mando: Xbox Wireless | 59.99 | 7 | `NULL` | 3 |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 8 | 2 | 3 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | `NULL` | 2 | 3 |
    | 6 | Figura pixelada | 18.50 | 6 | 2 | 4 |
    | 16 | Figura: Hollow Knight | 24.99 | 10 | 2 | 4 |
    | 15 | Camiseta: Creeper | 19.99 | 15 | 3 | 4 |
    | 7 | Elden Ring | 59.99 | 20 | 5 | 5 |
    | 8 | Minecraft | 29.99 | 30 | 5 | 5 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |

??? success "Ejercicio 36 · 1 fila"

    | id_compra | base | base_con_descuentos |
    | --- | --- | --- |
    | 14 | 1219.90 | 1212.1515 |

??? success "Ejercicio 37 · 17 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 8 | Minecraft | 29.99 | 30 | 5 | 5 |
    | 7 | Elden Ring | 59.99 | 20 | 5 | 5 |
    | 15 | Camiseta: Creeper | 19.99 | 15 | 3 | 4 |
    | 4 | Luz para streaming | 26.15 | 12 | 3 | 2 |
    | 2 | Mando VR | 39.90 | 8 | `NULL` | 1 |
    | 16 | Figura: Hollow Knight | 24.99 | 10 | 2 | 4 |
    | 14 | Mando: Xbox Wireless | 59.99 | 7 | `NULL` | 3 |
    | 3 | Micrófono Stream USB | 83.90 | 8 | 2 | 2 |
    | 11 | RZ Mouse: DeathAdder | 45.00 | 8 | 2 | 3 |
    | 1 | Visor VR | 249.90 | 5 | 1 | 1 |
    | 6 | Figura pixelada | 18.50 | 6 | 2 | 4 |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | `NULL` | 2 | 3 |

??? success "Ejercicio 38 · 2 filas"

    | id_vendedor | compras |
    | --- | --- |
    | 5 | 3 |
    | 6 | 3 |

## 39–43 · Valores distintos

??? success "Ejercicio 39 · 2 filas"

    | id_vendedor | nombre |
    | --- | --- |
    | 5 | Marcos Vidal |
    | 6 | Elena García |

??? success "Ejercicio 40 · 4 filas"

    | id_vendedor | descuento_linea |
    | --- | --- |
    | 5 | 0.00 |
    | 5 | 5.00 |
    | 6 | 0.00 |
    | 6 | 10.00 |

??? success "Ejercicio 41 · 3 filas"

    | id_jefe |
    | --- |
    | 1 |
    | 2 |
    | 4 |

??? success "Ejercicio 42 · 3 filas"

    | id_producto | descuento_linea |
    | --- | --- |
    | 11 | 0.00 |
    | 11 | 5.00 |
    | 12 | `NULL` |

??? success "Ejercicio 43 · 1 fila"

    | ciudades |
    | --- |
    | 6 |

## 44–48 · Límites y desplazamientos

??? success "Ejercicio 44 · 2 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |

??? success "Ejercicio 45 · 3 filas"

    | id_ciudad | nombre | jugadores |
    | --- | --- | --- |
    | 4 | Madrid | 3 |
    | 1 | Alcalá de Henares | 2 |
    | 5 | Barcelona | 2 |

??? success "Ejercicio 46 · 1 fila"

    | id_vendedor | nombre | compras |
    | --- | --- | --- |
    | 1 | Paula Serra | 0 |

??? success "Ejercicio 47 · 3 filas"

    | id_compra | base |
    | --- | --- |
    | 12 | 1899.00 |
    | 9 | 1344.00 |
    | 14 | 1219.90 |

??? success "Ejercicio 48 · 10 filas"

    | id_compra | base |
    | --- | --- |
    | 7 | 799.98 |
    | 4 | 524.98 |
    | 13 | 499.99 |
    | 11 | 299.99 |
    | 6 | 149.98 |
    | 5 | 119.97 |
    | 3 | 104.99 |
    | 10 | 90.00 |
    | 8 | 79.97 |
    | 1 | 79.80 |

## 49–50 · Copia de tablas

??? success "Ejercicio 49 · 1 fila"

    | filas_copiadas |
    | --- |
    | 17 |

??? success "Ejercicio 50 · Comparación de las dos tablas"

    **Copia con los valores nulos sustituidos por cero**

    | maximo | minimo | media |
    | --- | --- | --- |
    | 30 | 0 | 8.8235 |

    **Tabla original de productos**

    | maximo | minimo | media |
    | --- | --- | --- |
    | 30 | 2 | 9.3750 |
