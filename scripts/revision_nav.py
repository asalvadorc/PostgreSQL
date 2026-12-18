"""La revisión muestra el menú completo definido en mkdocs.yml."""


def on_config(config):
    if not config["extra"].get("revision"):
        config["nav"] = [
            section for section in config["nav"]
            if not any(title.startswith("DQL - ") for title in section)
        ]
    return config
