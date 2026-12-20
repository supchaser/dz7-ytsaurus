"""Загрузка визитов и событий в локальный кластер YTsaurus."""
import json
from pathlib import Path

import yt.wrapper as yt


DATA = Path(__file__).resolve().parent / "data"
ROOT = "//home/lab"
SCHEMAS = {
    "sessions": {"session_id": "int64", "user_id": "int64", "visit_date": "string",
                 "channel": "string", "device": "string"},
    "events": {"event_id": "int64", "session_id": "int64", "step_no": "int64",
               "event_type": "string", "page": "string"},
}


def load():
    client = yt.YtClient(proxy="localhost:80", config={"proxy": {"enable_proxy_discovery": False}})
    client.create("map_node", ROOT, recursive=True, ignore_existing=True)
    for name, fields in SCHEMAS.items():
        path = f"{ROOT}/{name}"
        schema = [{"name": key, "type": kind, "required": True} for key, kind in fields.items()]
        client.create("table", path, attributes={"schema": schema}, ignore_existing=True)
        with (DATA / f"{name}.jsonl").open(encoding="utf-8") as source:
            rows = (json.loads(line) for line in source if line.strip())
            client.write_table(path, rows, format="json")
        print(f"Загружена таблица {path}")


if __name__ == "__main__":
    load()
