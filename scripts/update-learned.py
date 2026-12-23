#!/usr/bin/env python3
"""Fill in "What I've learned so far" in README.md automatically.

For every project in a "section N/<Project>" folder that is not yet named in
that section, look at its Swift code and storyboards, find the iOS topics it
uses (from the TOPICS list below) and:
  - add the project's name to the rows of those topics, adding new rows when
    a topic is not in the table yet;
  - create the project's README.md, if it has none, with a "What it covers"
    list made from the same topics.

Prints the paths of the files it changed or created, one per line, so the
pre-commit hook can `git add` them. Projects already named in the section are
left alone, so rows written by hand are never touched.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
README = ROOT / "README.md"
HEADING = "## What I've learned so far"

# (regex searched in the project's .swift and .storyboard files, topic row text).
# Keep the texts identical to the rows already in README.md so they merge.
TOPICS = [
    (r"randomElement\(|\.random\(in:", "Arrays and random values (`randomElement()`, `Int.random(in:)`)"),
    (r"<stackView", "Auto Layout: constraints, stack views, screen sizes and rotation"),
    (r"sender\.currentTitle", "One `@IBAction` for many buttons, reading `sender.currentTitle`"),
    (r"didSet|\bget\s*\{", "Property observers (`didSet`), computed properties, `guard let`, `switch`"),
    (r"AVAudioPlayer", "Playing sounds with `AVFoundation` (`AVAudioPlayer`) and error handling with `do`/`try`/`catch`"),
    (r"Timer\.scheduledTimer", "`Timer`: delays, repeating countdowns, `invalidate()`, `#selector`"),
    (r"\[\s*String\s*:\s*\w+\s*\]", "Dictionaries and type conversion (`Int` → `Float`)"),
    (r"UIProgressView", "Showing progress with `UIProgressView`"),
    (r"mutating func", "MVC pattern, structs, `mutating` methods"),
    (r"\.setTitle\(", "Changing a button's title from code (`setTitle(_:for:)`)"),
    (r"\bclass\s+\w+\s*:\s*(?!UIViewController\b|UIResponder\b)\w+|\bsuper\.init|override init", "Classes, inheritance and `init`"),
    (r"performSegue|prepare\(for segue|<segue ", "Multiple screens: segues, `performSegue`, `prepare(for:sender:)`"),
    (r"\bdismiss\(|present\(", "Presenting and dismissing view controllers"),
    (r"UISlider", "Reading input from `UISlider`"),
    (r"UIStepper", "Reading input from `UIStepper`"),
    (r"UITextField", "Text input with `UITextField` and its delegate"),
    (r"\bprotocol\s+\w+", "Protocols and the delegate pattern"),
    (r"\bextension\s+\w+", "Extensions to split code by responsibility"),
    (r"URLSession", "Networking with `URLSession`"),
    (r"Codable|Decodable|JSONDecoder", "Parsing JSON with `Codable` / `JSONDecoder`"),
    (r"DispatchQueue\.main", "Updating the UI from the main thread (`DispatchQueue.main`)"),
    (r"CLLocationManager", "Getting the user's location with `CoreLocation`"),
    (r"UIPickerView", "Choosing from a list with `UIPickerView`"),
    (r"UITableView", "Lists with `UITableView`: data source, delegate, reusable cells"),
    (r"UserDefaults", "Saving small data with `UserDefaults`"),
    (r"NSPersistentContainer|NSManagedObject", "Saving data with Core Data"),
    (r"import Firebase|FirebaseAuth|Firestore", "Firebase: authentication and Firestore"),
    (r"UINavigationController|navigationController", "Navigation controllers and the navigation bar"),
    (r"import SwiftUI", "Building screens with SwiftUI"),
]
FALLBACK = "Practising the topics of the earlier projects"


def projects():
    """(section folder, project name, project dir), sorted by section number."""
    found = []
    for xcodeproj in ROOT.glob("section */*/*.xcodeproj"):
        d = xcodeproj.parent
        num = re.search(r"\d+", d.parent.name)
        found.append((int(num.group()) if num else 0, d.name, d))
    return [(d.parent.name, name, d) for _, name, d in sorted(set(found))]


def topics_for(project_dir):
    text = ""
    for f in list(project_dir.rglob("*.swift")) + list(project_dir.rglob("*.storyboard")):
        if f.name in ("AppDelegate.swift", "SceneDelegate.swift", "LaunchScreen.storyboard"):
            continue
        text += f.read_text(errors="ignore") + "\n"
    return [topic for pattern, topic in TOPICS if re.search(pattern, text)]


def write_project_readme(section, name, project_dir, topics):
    path = project_dir / "README.md"
    if path.exists():
        return None
    texts = []
    for sb in project_dir.rglob("Main.storyboard"):
        s = sb.read_text(errors="ignore")
        texts += re.findall(r'<label[^>]*\btext="([^"]+)"', s)
        texts += re.findall(r'<state key="normal" title="([^"]+)"', s)
    desc = f"{name}, the {section} project of the course."
    if texts:
        shown = ", ".join(f'"{t}"' for t in dict.fromkeys(texts) if t.strip())[:200]
        desc += f" Its screen shows {shown}."
    covers = topics or [FALLBACK]
    body = f"# {name}\n\n{desc}\n\n**What it covers**\n" + "".join(f"- {t}\n" for t in covers)
    path.write_text(body)
    return path


def main():
    lines = README.read_text().split("\n")
    try:
        start = lines.index(HEADING)
    except ValueError:
        print("update-learned: no \"What I've learned so far\" section in README.md", file=sys.stderr)
        return 0
    end = start + 1
    while end < len(lines) and not (lines[end].startswith("## ") or lines[end].startswith("<!--")):
        end += 1
    section = lines[start:end]
    # Table rows (skip header and separator).
    row_idx = [i for i, l in enumerate(section) if l.startswith("|") and not re.match(r"^\|[-\s|]+\|$", l)][1:]
    section_text = "\n".join(section)

    changed = []
    for sec, name, d in projects():
        if name in section_text:
            continue
        topics = topics_for(d) or [FALLBACK]
        for topic in topics:
            for i in row_idx:
                cells = [c.strip() for c in section[i].strip("|").split("|")]
                if cells[0] == topic:
                    if "every later project" not in cells[1] and cells[1] != "All projects":
                        cells[1] += f", {name}"
                    section[i] = f"| {cells[0]} | {cells[1]} |"
                    break
            else:
                last = row_idx[-1] if row_idx else len(section) - 1
                section.insert(last + 1, f"| {topic} | {name} |")
                row_idx.append(last + 1)
        # Every project must be named at least once, even when it only fell
        # under an "every later project" row.
        if name not in "\n".join(section):
            section.insert(row_idx[-1] + 1, f"| {FALLBACK} | {name} |")
            row_idx.append(row_idx[-1] + 1)
        section_text = "\n".join(section)
        created = write_project_readme(sec, name, d, topics_for(d))
        if created:
            changed.append(created)

    new = "\n".join(lines[:start] + section + lines[end:])
    if new != README.read_text():
        README.write_text(new)
        changed.append(README)
    for p in changed:
        print(p)
    return 0


if __name__ == "__main__":
    sys.exit(main())
