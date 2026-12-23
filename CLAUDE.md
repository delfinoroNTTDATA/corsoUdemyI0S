# corsoUdemyI0S

Udemy iOS course exercises: one Xcode project per `section N/<Project>/` folder.

## When adding or changing a project and committing

1. Give the project its own `README.md` (title, one-paragraph description, **What it covers** list), written from its actual code.
2. Update **"What I've learned so far"** in the root `README.md`: add new topics as rows, and add the project's name to existing rows it also covers. Every project must be named there at least once.
3. Do not edit the part between `<!-- PROJECTS:START -->` and `<!-- PROJECTS:END -->` by hand: `scripts/update-readme.sh` regenerates it on commit.

The pre-commit hook (`.githooks/pre-commit`, enabled with `git config core.hooksPath .githooks`) runs `scripts/update-readme.sh` and then `scripts/check-learned.sh`, which blocks the commit if a project is missing from "What I've learned so far".
