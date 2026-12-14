"""Check the installable boundaries of the collection. Requires PyYAML."""
from pathlib import Path
import re
import sys
import yaml

root = Path(__file__).resolve().parents[1]
base = root / "skills"
errors = []
folders = sorted(p for p in base.iterdir() if not p.name.startswith("."))
if not folders:
    errors.append("No skill directories")
for folder in folders:
    name = folder.name
    try:
        if len(name) > 64 or not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", name):
            raise ValueError("Invalid directory name")
        entry = folder / "SKILL.md"
        if list(folder.rglob("SKILL.md")) != [entry]:
            raise ValueError("Expected one SKILL.md at the skill root")
        for path in folder.rglob("*"):
            if path.is_symlink():
                raise ValueError(f"Symlink cannot be packaged reliably: {path}")
        text = entry.read_text(encoding="utf-8")
        match = re.fullmatch(r"---\n(.*?)\n---\n(.+)", text, re.S)
        if not match or not match[2].strip():
            raise ValueError("Missing frontmatter or body")
        fields = yaml.safe_load(match[1])
        if not isinstance(fields, dict) or fields.get("name") != name:
            raise ValueError("name must match the directory")
        desc = fields.get("description")
        if not isinstance(desc, str) or not 0 < len(desc.strip()) <= 1024:
            raise ValueError("Expected a description of 1 to 1024 characters")
        for doc in folder.rglob("*.md"):
            for link in re.findall(r"\]\(([^)\s]+)\)", doc.read_text(encoding="utf-8")):
                target = link.partition("#")[0]
                if not target or target.startswith(("https://", "http://", "mailto:")):
                    continue
                resource = (doc.parent / target).resolve()
                if not resource.is_relative_to(folder.resolve()) or not resource.is_file():
                    raise ValueError(f"Broken or unbundled resource in {doc.name}: {link}")
        ui = folder / "agents/openai.yaml"
        if ui.exists():
            metadata = yaml.safe_load(ui.read_text(encoding="utf-8"))
            prompt = metadata.get("interface", {}).get("default_prompt")
            if prompt and "$" + name not in prompt:
                raise ValueError("Use the correct invocation name in default_prompt")
        print(f"{name}: description {len(desc)} chars, entry {len(text.encode())} bytes")
    except (OSError, ValueError, TypeError, AttributeError, yaml.YAMLError) as exc:
        errors.append(f"{name}: {exc}")
if errors:
    sys.exit("\n".join(errors))
