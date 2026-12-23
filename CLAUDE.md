# corsoUdemyI0S

Udemy iOS course exercises: one Xcode project per `section N/<Project>/` folder.

## When adding or changing a project and committing

1. Give the project its own `README.md` (title, one-paragraph description, **What it covers** list), written from its actual code.
2. Update **"What I've learned so far"** in the root `README.md`: add new topics as rows, and add the project's name to existing rows it also covers. Every project must be named there at least once.
3. Do not edit the part between `<!-- PROJECTS:START -->` and `<!-- PROJECTS:END -->` by hand: `scripts/update-readme.sh` regenerates it on commit.

The pre-commit hook (`.githooks/pre-commit`, enabled with `git config core.hooksPath .githooks`) never blocks the commit. It runs:
- `scripts/update-learned.py`: for projects not yet named in "What I've learned so far", adds them to the rows of the topics found in their code (patterns in its `TOPICS` list) and creates their README if missing. When a new course topic shows up, add a pattern to `TOPICS`.
- `scripts/update-readme.sh`: regenerates the Projects table and the tree.
- `scripts/check-learned.sh`: only prints a warning now.

The automatic texts are generic: when committing, still check them and improve them from the actual code (steps 1 and 2).
