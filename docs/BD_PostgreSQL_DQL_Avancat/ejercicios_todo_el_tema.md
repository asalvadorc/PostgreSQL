# Enunciado y soluciones de todos los ejercicios

🦫 Ejecuta tu consulta en DBeaver y pulsa **Ver resultado** para comparar las filas y los valores. Si el enunciado no pide un orden concreto, las filas pueden aparecer en otro orden.

!!! note "Datos de referencia"

    Estos resultados corresponden a **Juegos** después del ejercicio 11 de DML y de la [carga complementaria de DQL](../BD_PostgreSQL_DQL/0_introducci.md#preparar-los-datos-de-juegos-para-los-ejercicios). Debes tener **17 productos, 11 jugadores, 13 compras y 29 líneas**.

    Los identificadores pueden variar si las secuencias no empezaron en 1. «Fecha de la práctica» representa la fecha de la compra de Alex Torres. Aquí se realizó en el cuarto trimestre. Los decimales largos se muestran redondeados a cuatro cifras.

## Ejercicios 51–63

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e51"

??? success "Ver resultado · 13 filas"

    | nombre | id_compra | fecha |
    | --- | --- | --- |
    | Alex Torres | 1 | Fecha de la práctica |
    | Juan Pérez López | 3 | 2024-01-10 |
    | Álex García Torres | 4 | 2024-01-15 |
    | Marta Sánchez Vidal | 5 | 2024-02-05 |
    | Álex García Torres | 6 | 2024-03-04 |
    | Luis Villalonga García | 7 | 2024-03-12 |
    | Sara Vidal Villalonga | 8 | 2024-03-20 |
    | Álex García Torres | 9 | 2024-07-02 |
    | Noa López Serra | 10 | 2024-09-10 |
    | Hugo Martín Ruiz | 11 | 2024-10-01 |
    | Juan Pérez López | 12 | 2024-10-15 |
    | Marta Sánchez Vidal | 13 | 2024-11-05 |
    | Álex García Torres | 14 | 2024-12-02 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e52"

??? success "Ver resultado · 29 filas"

    | nombre | id_producto | producto |
    | --- | --- | --- |
    | Alex Torres | 2 | Mando VR |
    | Juan Pérez López | 7 | Elden Ring |
    | Juan Pérez López | 11 | RZ Mouse: DeathAdder |
    | Juan Pérez López | 18 | PC Gaming: RTX 4080 |
    | Marta Sánchez Vidal | 8 | Minecraft |
    | Marta Sánchez Vidal | 14 | Mando: Xbox Wireless |
    | Marta Sánchez Vidal | 9 | PlayStation 5 |
    | Luis Villalonga García | 9 | PlayStation 5 |
    | Luis Villalonga García | 10 | Nintendo Switch |
    | Sara Vidal Villalonga | 8 | Minecraft |
    | Sara Vidal Villalonga | 16 | Figura: Hollow Knight |
    | Álex García Torres | 9 | PlayStation 5 |
    | Álex García Torres | 16 | Figura: Hollow Knight |
    | Álex García Torres | 7 | Elden Ring |
    | Álex García Torres | 12 | RZ Teclado: BlackWidow |
    | Álex García Torres | 17 | PC Gaming: RTX 4070 |
    | Álex García Torres | 11 | RZ Mouse: DeathAdder |
    | Álex García Torres | 7 | Elden Ring |
    | Álex García Torres | 8 | Minecraft |
    | Álex García Torres | 9 | PlayStation 5 |
    | Álex García Torres | 10 | Nintendo Switch |
    | Álex García Torres | 11 | RZ Mouse: DeathAdder |
    | Álex García Torres | 12 | RZ Teclado: BlackWidow |
    | Álex García Torres | 13 | Auriculares: HyperX Cloud |
    | Álex García Torres | 14 | Mando: Xbox Wireless |
    | Álex García Torres | 15 | Camiseta: Creeper |
    | Álex García Torres | 16 | Figura: Hollow Knight |
    | Noa López Serra | 11 | RZ Mouse: DeathAdder |
    | Hugo Martín Ruiz | 10 | Nintendo Switch |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e53"

??? success "Ver resultado · 24 filas"

    | id_jugador | nombre | id_producto | producto |
    | --- | --- | --- | --- |
    | 1 | Alex Torres | 2 | Mando VR |
    | 4 | Juan Pérez López | 7 | Elden Ring |
    | 4 | Juan Pérez López | 11 | RZ Mouse: DeathAdder |
    | 4 | Juan Pérez López | 18 | PC Gaming: RTX 4080 |
    | 5 | Marta Sánchez Vidal | 8 | Minecraft |
    | 5 | Marta Sánchez Vidal | 9 | PlayStation 5 |
    | 5 | Marta Sánchez Vidal | 14 | Mando: Xbox Wireless |
    | 6 | Luis Villalonga García | 9 | PlayStation 5 |
    | 6 | Luis Villalonga García | 10 | Nintendo Switch |
    | 7 | Sara Vidal Villalonga | 8 | Minecraft |
    | 7 | Sara Vidal Villalonga | 16 | Figura: Hollow Knight |
    | 8 | Álex García Torres | 7 | Elden Ring |
    | 8 | Álex García Torres | 8 | Minecraft |
    | 8 | Álex García Torres | 9 | PlayStation 5 |
    | 8 | Álex García Torres | 10 | Nintendo Switch |
    | 8 | Álex García Torres | 11 | RZ Mouse: DeathAdder |
    | 8 | Álex García Torres | 12 | RZ Teclado: BlackWidow |
    | 8 | Álex García Torres | 13 | Auriculares: HyperX Cloud |
    | 8 | Álex García Torres | 14 | Mando: Xbox Wireless |
    | 8 | Álex García Torres | 15 | Camiseta: Creeper |
    | 8 | Álex García Torres | 16 | Figura: Hollow Knight |
    | 8 | Álex García Torres | 17 | PC Gaming: RTX 4070 |
    | 9 | Noa López Serra | 11 | RZ Mouse: DeathAdder |
    | 10 | Hugo Martín Ruiz | 10 | Nintendo Switch |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e54"

??? success "Ver resultado · 11 filas"

    | id_jugador | nombre | compras |
    | --- | --- | --- |
    | 1 | Alex Torres | 1 |
    | 2 | Berta Gil | 0 |
    | 3 | Clara Roca | 0 |
    | 4 | Juan Pérez López | 2 |
    | 5 | Marta Sánchez Vidal | 2 |
    | 6 | Luis Villalonga García | 1 |
    | 7 | Sara Vidal Villalonga | 1 |
    | 8 | Álex García Torres | 4 |
    | 9 | Noa López Serra | 1 |
    | 10 | Hugo Martín Ruiz | 1 |
    | 11 | Paula Serra Gil | 0 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e55"

??? success "Ver resultado · 13 filas"

    | id_compra | fecha | id_jugador | base |
    | --- | --- | --- | --- |
    | 1 | Fecha de la práctica | 1 | 79.80 |
    | 3 | 2024-01-10 | 4 | 104.99 |
    | 4 | 2024-01-15 | 8 | 524.98 |
    | 5 | 2024-02-05 | 5 | 119.97 |
    | 6 | 2024-03-04 | 8 | 149.98 |
    | 7 | 2024-03-12 | 6 | 799.98 |
    | 8 | 2024-03-20 | 7 | 79.97 |
    | 9 | 2024-07-02 | 8 | 1344.00 |
    | 10 | 2024-09-10 | 9 | 90.00 |
    | 11 | 2024-10-01 | 10 | 299.99 |
    | 12 | 2024-10-15 | 4 | 1899.00 |
    | 13 | 2024-11-05 | 5 | 499.99 |
    | 14 | 2024-12-02 | 8 | 1219.90 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e56"

??? success "Ver resultado · 13 filas"

    | id_compra | total |
    | --- | --- |
    | 1 | 86.9022 |
    | 3 | 124.3154 |
    | 4 | 517.2543 |
    | 5 | 141.5343 |
    | 6 | 168.9541 |
    | 7 | 967.9758 |
    | 8 | 90.7161 |
    | 9 | 1461.1658 |
    | 10 | 108.9000 |
    | 11 | 344.8385 |
    | 12 | 2068.0110 |
    | 13 | 514.2397 |
    | 14 | 1466.7033 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e57"

??? success "Ver resultado · 3 filas"

    | id_vendedor | nombre |
    | --- | --- |
    | 1 | Paula Serra |
    | 2 | Mateo Vidal |
    | 4 | Alicia Damborenea |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e58"

??? success "Ver resultado · 17 filas"

    | id_producto | nombre | categoria |
    | --- | --- | --- |
    | 1 | Visor VR | Realidad virtual |
    | 2 | Mando VR | Realidad virtual |
    | 3 | Micrófono Stream USB | Streaming |
    | 4 | Luz para streaming | Streaming |
    | 6 | Figura pixelada | Merchandising |
    | 7 | Elden Ring | Videojuegos |
    | 8 | Minecraft | Videojuegos |
    | 9 | PlayStation 5 | Consolas |
    | 10 | Nintendo Switch | Consolas |
    | 11 | RZ Mouse: DeathAdder | Periféricos |
    | 12 | RZ Teclado: BlackWidow | Periféricos |
    | 13 | Auriculares: HyperX Cloud | Periféricos |
    | 14 | Mando: Xbox Wireless | Periféricos |
    | 15 | Camiseta: Creeper | Merchandising |
    | 16 | Figura: Hollow Knight | Merchandising |
    | 17 | PC Gaming: RTX 4070 | Consolas |
    | 18 | PC Gaming: RTX 4080 | Consolas |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e59"

??? success "Ver resultado · 6 filas"

    | id_categoria | descripcion | productos |
    | --- | --- | --- |
    | 1 | Realidad virtual | 2 |
    | 2 | Streaming | 2 |
    | 3 | Periféricos | 4 |
    | 4 | Merchandising | 3 |
    | 5 | Videojuegos | 2 |
    | 6 | Consolas | 4 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e60"

??? success "Ver resultado · 3 filas"

    | id_jugador | nombre |
    | --- | --- |
    | 2 | Berta Gil |
    | 3 | Clara Roca |
    | 11 | Paula Serra Gil |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e61"

??? success "Ver resultado · 17 filas"

    | id_producto | nombre | unidades |
    | --- | --- | --- |
    | 1 | Visor VR | 0 |
    | 2 | Mando VR | 2 |
    | 3 | Micrófono Stream USB | 0 |
    | 4 | Luz para streaming | 0 |
    | 6 | Figura pixelada | 0 |
    | 7 | Elden Ring | 3 |
    | 8 | Minecraft | 4 |
    | 9 | PlayStation 5 | 4 |
    | 10 | Nintendo Switch | 3 |
    | 11 | RZ Mouse: DeathAdder | 5 |
    | 12 | RZ Teclado: BlackWidow | 2 |
    | 13 | Auriculares: HyperX Cloud | 1 |
    | 14 | Mando: Xbox Wireless | 2 |
    | 15 | Camiseta: Creeper | 2 |
    | 16 | Figura: Hollow Knight | 4 |
    | 17 | PC Gaming: RTX 4070 | 1 |
    | 18 | PC Gaming: RTX 4080 | 1 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e62"

??? success "Ver resultado · 6 filas"

    | id_ciudad | nombre | jugadores |
    | --- | --- | --- |
    | 1 | Alcalá de Henares | 2 |
    | 2 | Terrassa | 1 |
    | 3 | Vila-real | 1 |
    | 4 | Madrid | 3 |
    | 5 | Barcelona | 2 |
    | 6 | Castellón de la Plana | 2 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md:e63"

??? success "Ver resultado · 0 filas"

    **0 filas.** La consulta devuelve un resultado vacío.

## Ejercicios 64–74

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e64"

??? success "Ver resultado · 1 fila"

    | maximo_compras |
    | --- |
    | 4 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e65"

??? success "Ver resultado · 1 fila"

    | compra_mas_cara | compra_mas_barata |
    | --- | --- |
    | 2068.0110 | 86.9022 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e66"

??? success "Ver resultado · 1 fila"

    | maximo_compras |
    | --- |
    | 3 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e67"

??? success "Ver resultado · 4 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |
    | 9 | PlayStation 5 | 499.99 | 6 | 2 | 6 |
    | 10 | Nintendo Switch | 299.99 | 5 | 2 | 6 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e68"

??? success "Ver resultado · 8 filas"

    | id_producto | nombre | precio | stock | stock_minimo | id_categoria |
    | --- | --- | --- | --- | --- | --- |
    | 1 | Visor VR | 249.90 | 5 | 1 | 1 |
    | 3 | Micrófono Stream USB | 83.90 | 8 | 2 | 2 |
    | 12 | RZ Teclado: BlackWidow | 89.99 | 5 | 2 | 3 |
    | 13 | Auriculares: HyperX Cloud | 69.99 | `NULL` | 2 | 3 |
    | 16 | Figura: Hollow Knight | 24.99 | 10 | 2 | 4 |
    | 7 | Elden Ring | 59.99 | 20 | 5 | 5 |
    | 18 | PC Gaming: RTX 4080 | 1899.00 | 2 | 1 | 6 |
    | 17 | PC Gaming: RTX 4070 | 1299.00 | 3 | 1 | 6 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e69"

??? success "Ver resultado · 0 filas"

    **0 filas.** La consulta devuelve un resultado vacío.

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e70"

??? success "Ver resultado · 0 filas"

    **0 filas.** La consulta devuelve un resultado vacío.

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e71"

??? success "Ver resultado · 3 filas"

    | trimestre | total_maximo |
    | --- | --- |
    | 1 | 967.9758 |
    | 3 | 1461.1658 |
    | 4 | 2068.0110 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e72"

??? success "Ver resultado · 6 filas"

    | id_vendedor | nombre | compras | total |
    | --- | --- | --- | --- |
    | 1 | Paula Serra | 0 | 0 |
    | 2 | Mateo Vidal | 1 | 86.9022 |
    | 3 | Nora Soler | 0 | 0 |
    | 4 | Alicia Damborenea | 0 | 0 |
    | 5 | Marcos Vidal | 6 | 3554.0695 |
    | 6 | Elena García | 6 | 4420.5388 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e73"

??? success "Ver resultado · 1 fila"

    | id_compra | fecha | id_jugador | id_vendedor | base_sin_descuentos | base_descuento_lineas | base_descuento_general | total |
    | --- | --- | --- | --- | --- | --- | --- | --- |
    | 12 | 2024-10-15 | 4 | 6 | 1899.00 | 1709.1000 | 1709.1000 | 2068.0110 |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md:e74"

??? success "Ver resultado · 5 filas"

    | id_categoria | nombre | unidades |
    | --- | --- | --- |
    | 1 | Mateo Vidal | 2 |
    | 3 | Elena García | 7 |
    | 4 | Elena García | 6 |
    | 5 | Elena García | 4 |
    | 6 | Marcos Vidal | 5 |

## Ejercicios 75–76c

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_24_consultes_doperacions_de_conjunts.md:e75"

??? success "Ver resultado · 11 filas"

    | nombre |
    | --- |
    | Álex García Torres |
    | Alex Torres |
    | Elena García |
    | Hugo Martín Ruiz |
    | Juan Pérez López |
    | Luis Villalonga García |
    | Marcos Vidal |
    | Marta Sánchez Vidal |
    | Mateo Vidal |
    | Noa López Serra |
    | Sara Vidal Villalonga |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_24_consultes_doperacions_de_conjunts.md:e76a"

??? success "Ver resultado · 6 filas"

    | id_ciudad | nombre |
    | --- | --- |
    | 1 | Alcalá de Henares |
    | 2 | Terrassa |
    | 3 | Vila-real |
    | 4 | Madrid |
    | 5 | Barcelona |
    | 6 | Castellón de la Plana |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_24_consultes_doperacions_de_conjunts.md:e76b"

??? success "Ver resultado · 6 filas"

    | id_ciudad | nombre |
    | --- | --- |
    | 1 | Alcalá de Henares |
    | 2 | Terrassa |
    | 3 | Vila-real |
    | 4 | Madrid |
    | 5 | Barcelona |
    | 6 | Castellón de la Plana |

--8<-- "BD_PostgreSQL_DQL_Avancat/ejercicios_24_consultes_doperacions_de_conjunts.md:e76c"

??? success "Ver resultado · 0 filas"

    **0 filas.** La consulta devuelve un resultado vacío.
