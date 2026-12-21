# corsoUdemyI0S

My exercises and projects from a Udemy iOS course.

<!-- PROJECTS:START -->
## Projects

| Section | Project | Description |
|---------|---------|-------------|
| Section 2 | [I am Rich](section%202/I%20am%20Rich/) | Shows the "I Am Rich" label and the diamond image. |
| Section 3 | [I am poor](section%203/I%20am%20poor/) | Shows the "I am poor" label and the coal image. |
| Section 4 | [Dice Game](section%204/Dice%20Game/) | Shows the GreenBackground image. |
| Section 5 | [Magic 8 Ball](section%205/Magic%208%20Ball/) | Shows the "Ask me anything..." label and the background image. |
| Section 6 | [AutoLayout](section%206/AutoLayout/) | Shows the GreenBackground image. |

All projects are built with Swift, UIKit and Storyboards (`Main.storyboard`, `AppDelegate`, `SceneDelegate`, `ViewController`), with images managed in `Assets.xcassets`.

## Repository structure

```
.
├── section 2/
│   └── I am Rich/
│       ├── I am Rich.xcodeproj
│       └── I am Rich/   # Swift sources, storyboards, assets
├── section 3/
│   └── I am poor/
│       ├── I am poor.xcodeproj
│       └── I am poor/   # Swift sources, storyboards, assets
├── section 4/
│   └── Dice Game/
│       ├── Dice Game.xcodeproj
│       └── Dice Game/   # Swift sources, storyboards, assets
├── section 5/
│   └── Magic 8 Ball/
│       ├── Magic 8 Ball.xcodeproj
│       └── Magic 8 Ball/   # Swift sources, storyboards, assets
├── section 6/
│   └── AutoLayout/
│       ├── AutoLayout.xcodeproj
│       └── AutoLayout/   # Swift sources, storyboards, assets
```
<!-- PROJECTS:END -->

## Running a project

1. Open the `.xcodeproj` of the project in Xcode.
2. Select an iOS Simulator (or a connected device).
3. Press **Run** (⌘R).

> The Projects and Repository structure sections are generated automatically
> by `scripts/update-readme.sh` on every commit (see `.githooks/pre-commit`).
