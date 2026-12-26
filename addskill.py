#!/usr/bin/env python3
"""Add a skill to ~/agent-dotfiles/skills, then commit and push it.

Usage:
  python3 addskill.py <link-or-folder> [--name NAME] [--no-push]

<link-or-folder> can be:
  https://github.com/owner/repo                      (repo with one or more skills)
  https://github.com/owner/repo/tree/main/path/skill (one skill folder)
  https://.../SKILL.md                               (a single raw SKILL.md file)
  ~/Downloads/some-skill                             (a local folder with SKILL.md)
If the source holds several skills, it lists them; pick one with --name or use --name all.
"""
import argparse, re, shutil, subprocess, sys, tempfile, urllib.request
from pathlib import Path

REPO = Path(__file__).resolve().parent
SKILLS = REPO / "skills"


def run(*cmd, cwd=None):
    subprocess.run(cmd, cwd=cwd, check=True)


def skill_name(folder: Path) -> str:
    m = re.search(r"^name:\s*['\"]?([\w.-]+)", (folder / "SKILL.md").read_text(errors="ignore"), re.M)
    return m.group(1) if m else folder.name


def find_skills(root: Path) -> list[Path]:
    return sorted(p.parent for p in root.rglob("SKILL.md") if ".git" not in p.parts)


def fetch(src: str, tmp: Path) -> Path:
    local = Path(src).expanduser()
    if local.exists():
        return local
    m = re.match(r"https://github\.com/([^/]+)/([^/]+?)(?:\.git)?(?:/(?:tree|blob)/([^/]+)/(.+))?/?$", src)
    if m:
        owner, repo, branch, sub = m.groups()
        cmd = ["git", "clone", "--depth", "1", "-q"]
        if branch:
            cmd += ["--branch", branch]
        run(*cmd, f"https://github.com/{owner}/{repo}.git", str(tmp / "src"))
        path = tmp / "src" / (sub or "")
        return path.parent if path.name == "SKILL.md" else path
    if src.endswith("SKILL.md"):
        d = tmp / "single"
        d.mkdir()
        urllib.request.urlretrieve(src, d / "SKILL.md")
        return d
    sys.exit(f"Don't know how to fetch: {src}")


def main():
    ap = argparse.ArgumentParser(description="Add a skill and push it.")
    ap.add_argument("source")
    ap.add_argument("--name", help="which skill to take when the source has several, or 'all'")
    ap.add_argument("--no-push", action="store_true")
    a = ap.parse_args()

    with tempfile.TemporaryDirectory() as t:
        found = find_skills(fetch(a.source, Path(t)))
        if not found:
            sys.exit("No SKILL.md found there.")
        if len(found) > 1 and a.name != "all":
            picked = [f for f in found if a.name and a.name in (f.name, skill_name(f))]
            if not picked:
                print("Several skills found; rerun with --name <one> or --name all:")
                for f in found:
                    print("  ", skill_name(f))
                sys.exit(1)
            found = picked

        added = []
        for f in found:
            name = skill_name(f)
            dest = SKILLS / name
            if dest.exists():
                print(f"Replacing existing {name}")
                shutil.rmtree(dest)
            shutil.copytree(f, dest, ignore=shutil.ignore_patterns(".git", ".env*"))
            added.append(name)
            print(f"Added {name} -> {dest}")

    run("git", "add", "skills", cwd=REPO)
    if subprocess.run(["git", "diff", "--cached", "--quiet"], cwd=REPO).returncode == 0:
        print("Nothing changed.")
        return
    run("git", "commit", "-qm", f"Add skill: {', '.join(added)}", cwd=REPO)
    if a.no_push:
        print("Committed (not pushed).")
    else:
        run("git", "push", "-q", "origin", "main", cwd=REPO)
        print("Committed and pushed. All agents see it now.")


if __name__ == "__main__":
    main()
