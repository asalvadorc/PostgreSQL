"""Añade DML y DQL únicamente al menú de la configuración de revisión."""

from copy import deepcopy


def on_config(config):
    navigation = deepcopy(config["nav"])
    title = "DML - Manipulación de Datos"
    if not any(title in entry for entry in navigation):
        dml = {
            title: [
                {"1. Introducción": "BD_PostgreSQL_DML/1_introducci.md"},
                {"2. Consultas de actualización (DML)": [
                    {"2.1 INSERT": "BD_PostgreSQL_DML/insert.md"},
                    {"📝 Ejercicios 0..5": "BD_PostgreSQL_DML/ejercicios_insert.md"},
                    {"2.2 DELETE": "BD_PostgreSQL_DML/delete.md"},
                    {"📝 Ejercicios 6..7": "BD_PostgreSQL_DML/ejercicios_delete.md"},
                    {"2.3 UPDATE": "BD_PostgreSQL_DML/update.md"},
                    {"📝 Ejercicios 8..11": "BD_PostgreSQL_DML/ejercicios_update.md"},
                    {"2.4 Transacciones": "BD_PostgreSQL_DML/transacciones.md"},
                    {"📝 Ejercicios 12..14": "BD_PostgreSQL_DML/ejercicios_transacciones.md"},
                ]},
                {"Ejercicios de todo el tema": "BD_PostgreSQL_DML/exercicis_de_tot_el_tema.md"},
            ]
        }
        # Mantiene el resto del menú sincronizado con la web habitual.
        position = next(
            (i + 1 for i, entry in enumerate(navigation) if any(k.startswith("DDL") for k in entry)),
            len(navigation),
        )
        navigation.insert(position, dml)
    dql_basic = {
        "DQL - Consultas (parte I)": [
            {"Introducción y preparación de Moviles": "BD_PostgreSQL_DQL/0_introducci.md"},
            {"1. La consulta SELECT": "BD_PostgreSQL_DQL/1_la_consulta_select.md"},
            {"2. Operadores y funciones de PostgreSQL": [
                {"Operadores": "BD_PostgreSQL_DQL/6_operadors.md"},
                {"Funciones": "BD_PostgreSQL_DQL/7_funcions.md"},
            ]},
            {"3. Consulta básica": "BD_PostgreSQL_DQL/2_consulta_bsica.md"},
            {"📝 Ejercicios 1..4": "BD_PostgreSQL_DQL/ejercicios_2_consulta_bsica.md"},
            {"4. Alias en las columnas": "BD_PostgreSQL_DQL/3_lies_en_les_columnes.md"},
            {"📝 Ejercicios 5..6": "BD_PostgreSQL_DQL/ejercicios_3_lies_en_les_columnes.md"},
            {"5. La cláusula WHERE": "BD_PostgreSQL_DQL/4_la_clusula_where.md"},
            {"📝 Ejercicios 7..14": "BD_PostgreSQL_DQL/ejercicios_4_la_clusula_where.md"},
            {"6. Funciones de agregado": "BD_PostgreSQL_DQL/5_funcions_dagregat.md"},
            {"📝 Ejercicios 15..20": "BD_PostgreSQL_DQL/ejercicios_5_funcions_dagregat.md"},
            {"7. La cláusula GROUP BY": "BD_PostgreSQL_DQL/6_la_clusula_group_by.md"},
            {"📝 Ejercicios 21..27": "BD_PostgreSQL_DQL/ejercicios_6_la_clusula_group_by.md"},
            {"8. La cláusula HAVING": "BD_PostgreSQL_DQL/7_la_clusula_having.md"},
            {"📝 Ejercicios 28..33": "BD_PostgreSQL_DQL/ejercicios_7_la_clusula_having.md"},
            {"9. La cláusula ORDER BY": "BD_PostgreSQL_DQL/8_la_clusula_order_by.md"},
            {"📝 Ejercicios 34..38": "BD_PostgreSQL_DQL/ejercicios_8_la_clusula_order_by.md"},
            {"10. El predicado DISTINCT": "BD_PostgreSQL_DQL/9_el_predicat_distinct.md"},
            {"📝 Ejercicios 39..43": "BD_PostgreSQL_DQL/ejercicios_9_el_predicat_distinct.md"},
            {"11. La cláusula LIMIT .. OFFSET": "BD_PostgreSQL_DQL/10_la_clusula_limit__offset.md"},
            {"📝 Ejercicios 44..48": "BD_PostgreSQL_DQL/ejercicios_10_la_clusula_limit__offset.md"},
            {"12. Consulta de creación de tablas": "BD_PostgreSQL_DQL/11_consulta_de_creaci_de_taules.md"},
            {"📝 Ejercicios 49..50": "BD_PostgreSQL_DQL/ejercicios_11_consulta_de_creaci_de_taules.md"},
            {"13. Vistas, índices y secuencias": [
                {"Índices": "BD_PostgreSQL_DQL/indices.md"},
                {"📝 Ejercicios 21..22": "BD_PostgreSQL_DQL/ejercicios_indices.md"},
                {"Vistas": "BD_PostgreSQL_DQL/vistas.md"},
                {"📝 Ejercicios 23..25": "BD_PostgreSQL_DQL/ejercicios_vistas.md"},
                {"Secuencias": "BD_PostgreSQL_DQL/secuencias.md"},
                {"📝 Ejercicios 26..27": "BD_PostgreSQL_DQL/ejercicios_secuencias.md"},
            ]},
            {"📝 Ejercicios de todo el tema": "BD_PostgreSQL_DQL/ejercicios_todo_el_tema.md"},
        ]
    }
    dql_advanced = {
        "DQL - Consultas avanzadas (parte II)": [
            {"1. Introducción": "BD_PostgreSQL_DQL_Avancat/21_introducci.md"},
            {"2. Combinaciones de tablas": "BD_PostgreSQL_DQL_Avancat/22_combinacions_de_taules.md"},
            {"📝 Ejercicios 51..63": "BD_PostgreSQL_DQL_Avancat/ejercicios_22_combinacions_de_taules.md"},
            {"3. Subconsultas": "BD_PostgreSQL_DQL_Avancat/23_subconsultes.md"},
            {"📝 Ejercicios 64..74": "BD_PostgreSQL_DQL_Avancat/ejercicios_23_subconsultes.md"},
            {"4. Consultas de operaciones de conjuntos": "BD_PostgreSQL_DQL_Avancat/24_consultes_doperacions_de_conjunts.md"},
            {"📝 Ejercicio 75": "BD_PostgreSQL_DQL_Avancat/ejercicios_24_consultes_doperacions_de_conjunts.md"},
            {"📝 Ejercicios de todo el tema": "BD_PostgreSQL_DQL_Avancat/ejercicios_todo_el_tema.md"},
        ]
    }
    position = next(i + 1 for i, entry in enumerate(navigation) if title in entry)
    for section in (dql_basic, dql_advanced):
        section_title = next(iter(section))
        existing = next((i for i, entry in enumerate(navigation) if section_title in entry), None)
        if existing is None:
            navigation.insert(position, section)
            position += 1
        else:
            position = existing + 1
    config["nav"] = navigation
    return config
