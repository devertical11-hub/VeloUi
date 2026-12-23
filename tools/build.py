import base64
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
SOURCE = ROOT / "src"
ICONS = ROOT / "assets" / "icons"
OUTPUT = ROOT / "Velo.lua"
IMPORT = re.compile(r'\bimport\("([^"]+)"\)')


def icons_module():
    lines = ["return {"]
    for path in sorted(ICONS.glob("*.png")):
        data = base64.b64encode(path.read_bytes()).decode()
        lines.append(f'\t["{path.stem}"] = "{data}",')
    background = ROOT / "assets" / "background.webp.b64"
    if background.exists():
        lines.append(f'\t["background"] = "{background.read_text(encoding="ascii").strip()}",')
    loading = ROOT / "assets" / "loading.webp.b64"
    if loading.exists():
        lines.append(f'\t["loading"] = "{loading.read_text(encoding="ascii").strip()}",')
    for key in ("loading-outline", "loading-fill"):
        logo = ROOT / "assets" / f"{key}.png.b64"
        if logo.exists():
            lines.append(f'\t["{key}"] = "{logo.read_text(encoding="ascii").strip()}",')
    lines.append("}")
    return "\n".join(lines) + "\n"


def collect():
    modules = {
        path.relative_to(SOURCE).with_suffix("").as_posix(): path.read_text(encoding="utf-8")
        for path in SOURCE.rglob("*.lua")
    }
    modules["config/icons"] = icons_module()
    return modules


def order(modules):
    done, active, result = set(), [], []

    def visit(name):
        if name in done:
            return
        if name in active:
            raise SystemExit("circular import: " + " -> ".join(active + [name]))
        if name not in modules:
            raise SystemExit(f"missing module: {name} (imported by {active[-1]})")
        active.append(name)
        for dependency in IMPORT.findall(modules[name]):
            visit(dependency)
        active.pop()
        done.add(name)
        result.append(name)

    visit("init")
    unused = sorted(set(modules) - done)
    if unused:
        raise SystemExit("unused modules: " + ", ".join(unused))
    return result


def build():
    modules = collect()
    chunks = [
        "local modules, cache = {}, {}\n\n"
        "local function import(name)\n"
        "\tif cache[name] == nil then\n"
        "\t\tlocal result = modules[name]()\n"
        "\t\tcache[name] = result == nil and true or result\n"
        "\tend\n"
        "\treturn cache[name]\n"
        "end\n"
    ]
    for name in order(modules):
        body = "".join(
            "\t" + line if line.strip() else line
            for line in modules[name].splitlines(keepends=True)
        )
        chunks.append(f'modules["{name}"] = function()\n{body}end\n')
    chunks.append('return import("init")\n')
    OUTPUT.write_text("\n".join(chunks), encoding="utf-8", newline="\n")
    print(f"built {OUTPUT.name} from {len(modules)} modules")


if __name__ == "__main__":
    build()
