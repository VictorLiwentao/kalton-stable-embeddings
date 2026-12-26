"""Check the release files, run any finite examples and rebuild the papers."""
import argparse
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def build(source):
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        shutil.copyfile(source, folder / "paper.tex")
        for _ in range(2):
            result = subprocess.run(
                ["pdflatex", "-no-shell-escape", "-interaction=nonstopmode",
                 "-halt-on-error", "paper.tex"],
                cwd=folder, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                text=True, errors="replace")
            if result.returncode:
                print(result.stdout[-2400:])
                result.check_returncode()
        log = (folder / "paper.log").read_text(errors="replace")
        if "undefined references" in log or "LaTeX Warning: Citation" in log:
            raise RuntimeError(f"Unresolved references in {source}")
        same = digest(source.with_suffix(".pdf")) == digest(folder / "paper.pdf")
        print(source.parent.name, "PDF rebuilt.",
              "Byte-identical." if same else "PDF differs. Check the TeX version.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-tex", action="store_true", help="Skip PDF compilation")
    args = parser.parse_args()
    files = []
    for line in (ROOT / "SHA256SUMS").read_text().splitlines():
        expected, name = line.split(maxsplit=1)
        if digest(ROOT / name) != expected:
            raise ValueError(f"Checksum mismatch for {name}")
        files.append(ROOT / name)
    print(f"Verified {len(files)} file checksums.", flush=True)
    for source in files:
        if source.name == "check.py":
            subprocess.run([sys.executable, source.name], cwd=source.parent, check=True)
        if source.name == "paper.tex" and not args.no_tex:
            build(source)
    print("These checks concern the files and examples only.")


if __name__ == "__main__":
    main()
