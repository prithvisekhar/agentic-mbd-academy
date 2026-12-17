"""Copy Markdown walkthroughs from examples/ into docs/examples/ before mkdocs build.
Single source of truth stays in examples/. Do not edit docs/examples/ by hand."""
import pathlib, shutil
root = pathlib.Path(__file__).resolve().parent.parent
src, dst = root / "examples", root / "docs" / "examples"
if dst.exists():
    shutil.rmtree(dst)
for md in src.rglob("*.md"):
    if "reference-solution" in md.parts:
        continue  # keep solutions out of the public reading flow
    out = dst / md.relative_to(src)
    out.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(md, out)
for name in ["common"]:
    for md in (root / name).rglob("*.md"):
        out = root / "docs" / name / md.relative_to(root / name)
        out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(md, out)
print("Docs synced.")
