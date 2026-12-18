"""Validação estrutural local; não substitui ativação SAP."""
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

def main():
    root = Path("src")
    errors = []
    files = sorted(root.glob("**/*.xml"))
    if not files:
        errors.append("Nenhum metadado XML encontrado")
    for path in files:
        try:
            ET.parse(path)
        except ET.ParseError as exc:
            errors.append(f"{path}: {exc}")
    for path in root.glob("**/*.abap"):
        if not path.read_text(encoding="utf-8").strip():
            errors.append(f"{path}: código vazio")
        if path.name.endswith((".prog.abap", ".clas.abap")):
            if not path.with_suffix(".xml").is_file():
                errors.append(f"{path}: metadado ausente")
    for error in errors:
        print(error, file=sys.stderr)
    print(f"XML analisados: {len(files)}; erros: {len(errors)}")
    return int(bool(errors))

if __name__ == "__main__":
    sys.exit(main())
