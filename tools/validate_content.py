#!/usr/bin/env python3
"""Validate mission structure and relative Markdown links."""

from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
LINK = re.compile(r"(?<!!)\[[^]]+\]\(([^)]+)\)")
REQUIRED = (
    "index.md",
    "microlecciones",
    "laboratorios",
    "casos-empresariales",
    "produccion/errores-frecuentes.md",
    "evaluacion/preguntas.md",
    "evaluacion/respuestas.md",
)


def main() -> int:
    errors: list[str] = []
    missions = sorted((ROOT / "docs" / "misiones").glob("[0-9][0-9]-*"))
    for mission in missions:
        for relative in REQUIRED:
            if not (mission / relative).exists():
                errors.append(f"{mission.relative_to(ROOT)}: falta {relative}")
        for lesson in (mission / "microlecciones").glob("*.md"):
            if "**Tiempo estimado:**" not in lesson.read_text(encoding="utf-8"):
                errors.append(f"{lesson.relative_to(ROOT)}: falta tiempo estimado")

    for source in ROOT.rglob("*.md"):
        if ".git" in source.parts:
            continue
        for raw in LINK.findall(source.read_text(encoding="utf-8")):
            target = raw.split("#", 1)[0].strip()
            if not target or "://" in target or target.startswith("mailto:"):
                continue
            if not (source.parent / target).resolve().exists():
                errors.append(f"{source.relative_to(ROOT)}: enlace roto a {raw}")

    if errors:
        print("Content validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1
    print("Content validation passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
