#!/usr/bin/env python3
"""Generate a standalone YAML language server schema from Spring Boot metadata."""

import json
import sys
from zipfile import ZipFile


def property_schema(item):
    java_type = item.get("type", "")
    schema = {}
    if java_type in ("java.lang.Boolean", "boolean"):
        schema["type"] = "boolean"
    elif java_type in ("java.lang.Integer", "java.lang.Long", "int", "long"):
        schema["type"] = "integer"
    elif java_type in ("java.lang.Double", "java.lang.Float", "double", "float"):
        schema["type"] = "number"
    if description := item.get("description"):
        schema["description"] = description
    return schema


tree = {"$schema": "http://json-schema.org/draft-07/schema#",
        "title": "Spring Boot application configuration", "properties": {}}
properties = {}
for archive in sys.argv[1:]:
    with ZipFile(archive) as jar:
        name = "META-INF/spring-configuration-metadata.json"
        if name in jar.namelist():
            for item in json.loads(jar.read(name))["properties"]:
                properties[item["name"]] = item
if not properties:
    raise SystemExit("No Spring Boot configuration properties found")
for dotted, item in sorted(properties.items()):
    node = tree
    for part in dotted.split("."):
        node = node.setdefault("properties", {}).setdefault(part, {})
    node.update(property_schema(item))
    if node.get("properties"):
        node.pop("type", None)
print(json.dumps(tree, indent=2, ensure_ascii=False))
