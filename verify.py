"""verify.py - checks the files of this package.

    python verify.py

It needs Python 3.8 or later and nothing else: no PICO-8, no other
program.  Nothing in the book needs it: it is here for who wants to be
sure that these files are the ones the book was written with.

It checks:

  - every file against SHA256SUMS.txt;
  - that each step of chain/ holds its cartridge and its README;
  - that each dreadcastle.p8 under workshop/ is step 13 of the chain,
    byte for byte;
  - that each experiment is its step with its one change, and nothing
    else.

Your own copies (mycopy.p8, wherever you saved it) and the files that
the systems leave in folders are left alone.  The last line is PASS or
FAIL.
"""
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
SUMS = "SHA256SUMS.txt"
STEPS = 13
EXPERIMENTS = 39
WORKSHOP_STEPS = 2
WORKSHOP_EXPERIMENTS = 6
YOURS = {"mycopy.p8"}
SYSTEM = {".DS_Store", "Thumbs.db", "desktop.ini"}
SKIP_FOLDERS = {".git", "__pycache__"}
BYTES = {".p8", ".png"}         # always compared byte for byte

failures = []
notes = []


def fail(text):
    failures.append(text)
    print("FAIL  " + text)


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def files_here():
    found = []
    for path in sorted(ROOT.rglob("*")):
        parts = path.relative_to(ROOT).parts
        if not path.is_file() or SKIP_FOLDERS.intersection(parts):
            continue
        if path.name in SYSTEM or path.name in YOURS:
            continue
        if path.suffix in (".pyc", ".pyo"):
            continue
        found.append("/".join(parts))
    return found


def check_sums():
    listed = {}
    text = (ROOT / SUMS).read_text(encoding="utf-8")
    for line in text.splitlines():
        digest, name = line.split("  ", 1)
        listed[name] = digest
    changed_ends = 0
    for name, digest in listed.items():
        path = ROOT / name
        if not path.is_file():
            fail(f"{name}: missing")
            continue
        data = path.read_bytes()
        if sha256(data) == digest:
            continue
        same_text = sha256(data.replace(b"\r\n", b"\n")) == digest
        if same_text and path.suffix not in BYTES:
            changed_ends += 1
        elif same_text:
            fail(f"{name}: its line ends were changed (CR LF). PICO-8 "
                 "still loads it, but it is no longer the file of the "
                 "book byte for byte: take it again from the package, "
                 "downloaded as a ZIP file")
        else:
            fail(f"{name}: changed. Take it again from the package")
    if changed_ends:
        notes.append(f"{changed_ends} text files have CR LF line ends: "
                     "their words are the same")
    extra = [name for name in files_here()
             if name not in listed and name != SUMS]
    if extra:
        shown = ", ".join(extra[:8]) + (" ..." if len(extra) > 8 else "")
        notes.append(f"{len(extra)} files are not in {SUMS}: {shown}")
    print(f"{len(listed)} files listed in {SUMS}")
    return listed


def folders(path):
    return sorted(p for p in path.iterdir() if p.is_dir()
                  and p.name[:2].isdigit())


def cartridges(folder):
    return sorted(p.name for p in folder.glob("*.p8")
                  if p.name not in YOURS)


def check_chain():
    steps = folders(ROOT / "chain")
    if len(steps) != STEPS:
        fail(f"chain: {len(steps)} steps, not {STEPS}")
    for step in steps:
        number = step.name[:2]
        if cartridges(step) != [f"dreadcastle_{number}.p8"]:
            fail(f"chain/{step.name}: its one cartridge must be "
                 f"dreadcastle_{number}.p8")
        if not (step / "README.md").is_file():
            fail(f"chain/{step.name}: README.md is missing")
    print(f"{len(steps)} steps in chain")
    return steps


def check_workshop(steps):
    game = (steps[-1] / f"dreadcastle_{steps[-1].name[:2]}.p8")
    game = game.read_bytes() if game.is_file() else None
    wsteps = folders(ROOT / "workshop")
    if len(wsteps) != WORKSHOP_STEPS:
        fail(f"workshop: {len(wsteps)} steps, not {WORKSHOP_STEPS}")
    for step in wsteps:
        if cartridges(step) != ["dreadcastle.p8", "workshop.p8"]:
            fail(f"workshop/{step.name}: its cartridges must be "
                 "workshop.p8 and dreadcastle.p8")
    copies = sorted((ROOT / "workshop").rglob("dreadcastle.p8"))
    for copy in copies:
        if copy.read_bytes() != game:
            name = copy.relative_to(ROOT).as_posix()
            fail(f"{name}: it is not step {STEPS} of the chain, byte "
                 "for byte. Take it again from the package")
    print(f"{len(wsteps)} steps in workshop, {len(copies)} copies of "
          "the finished game")
    return wsteps


def one_change(step_file, changed_file, old, new):
    """True if changed_file is step_file with old made new in one
    place, and nothing else."""
    if not (step_file.is_file() and changed_file.is_file()):
        return False
    step = step_file.read_bytes().decode("utf-8")
    changed = changed_file.read_bytes().decode("utf-8")
    places = []
    at = step.find(old)
    while at >= 0:
        if step[:at] + new + step[at + len(old):] == changed:
            places.append(at)
        at = step.find(old, at + 1)
    return len(places) == 1


def check_experiments(steps, wsteps):
    by_number = {int(s.name[:2]): s for s in steps}
    listed = json.loads((ROOT / "variants/variants.json").read_text(
        encoding="utf-8"))
    if len(listed) != EXPERIMENTS:
        fail(f"variants: {len(listed)} experiments, not {EXPERIMENTS}")
    for item in listed:
        step = by_number.get(item["step"])
        folder = ROOT / "variants" / item["folder"]
        number = f"{item['step']:02d}"
        if step is None or not one_change(
                step / f"dreadcastle_{number}.p8",
                folder / f"dreadcastle_{item['id']}.p8",
                item["old"], item["new"]):
            fail(f"variants/{item['folder']}: it is not step {number} "
                 "with its one change")
        if not (folder / "README.md").is_file():
            fail(f"variants/{item['folder']}: README.md is missing")
    by_number = {int(s.name[:2]): s for s in wsteps}
    wlisted = json.loads(
        (ROOT / "workshop/variants/variants.json").read_text(
            encoding="utf-8"))["experiments"]
    if len(wlisted) != WORKSHOP_EXPERIMENTS:
        fail(f"workshop/variants: {len(wlisted)} experiments, not "
             f"{WORKSHOP_EXPERIMENTS}")
    for item in wlisted:
        step = by_number.get(item["step"])
        folder = ROOT / "workshop/variants" / item["folder"]
        if step is None or not one_change(
                step / "workshop.p8",
                folder / f"workshop_{item['id']}.p8",
                item["old"], item["new"]):
            fail(f"workshop/variants/{item['folder']}: it is not its "
                 "step with its one change")
        if not (folder / "README.md").is_file():
            fail(f"workshop/variants/{item['folder']}: README.md is "
                 "missing")
    print(f"{len(listed)} experiments of the game, {len(wlisted)} of "
          "the workshop")


def main():
    print(f"Dreadcastle for PICO-8: the files in {ROOT}")
    if not (ROOT / SUMS).is_file():
        fail(f"{SUMS} is missing: this is not the whole package")
    else:
        check_sums()
        steps = check_chain()
        if steps:
            wsteps = check_workshop(steps)
            check_experiments(steps, wsteps)
    for note in notes:
        print("note  " + note)
    if failures:
        print(f"FAIL ({len(failures)})")
        return 1
    print("PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
