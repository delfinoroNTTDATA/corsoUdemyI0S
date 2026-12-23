# corsoUdemyI0S

My exercises and projects from a Udemy iOS development course (iOS 13+, Swift, UIKit).
Each course section has its own folder with one small Xcode app.

## What I've learned so far

| Topic | Where |
|-------|-------|
| Creating an Xcode project, running on the Simulator | I am Rich, I am poor |
| Building a UI in Interface Builder: `UILabel`, `UIImageView`, `UIButton` | All projects |
| Images and app icons in `Assets.xcassets` | All projects |
| Linking UI to code with `@IBOutlet` and `@IBAction` | Dice Game, Magic 8 Ball, AutoLayout |
| Arrays and random values (`randomElement()`, `Int.random(in:)`) | Dice Game, Magic 8 Ball, AutoLayout |
| Auto Layout: constraints, stack views, screen sizes and rotation | AutoLayout |

<!-- PROJECTS:START -->
## Projects

| Section | Project | Description |
|---------|---------|-------------|
| Section 2 | [I am Rich](section%202/I%20am%20Rich/) | First app of the course: a single screen with an "I Am Rich" title and a diamond picture, built entirely in Interface Builder (no Swift logic). |
| Section 3 | [I am poor](section%203/I%20am%20poor/) | Course challenge: rebuild "I am Rich" from scratch as "I am poor", showing an "I am poor" title and a piece of coal (no Swift logic). |
| Section 4 | [Dice Game](section%204/Dice%20Game/) | Dicee: tap **Roll** to show two random dice faces, on a green background with the Dicee logo. |
| Section 5 | [Magic 8 Ball](section%205/Magic%208%20Ball/) | Ask the ball a question and tap **Ask**: it shows one of five random answers. The screen has an "Ask me anything..." title and starts with an empty ball. |
| Section 6 | [AutoLayout](section%206/AutoLayout/) | The Dice Game rebuilt with Auto Layout, so the screen adapts to every iPhone size and to landscape. Tap **Roll** to show two random dice. |
| Section 6 | [CalculatorLayout](section%206/CalculatorLayout/) | iOS app. |
| Section 7 | [Xylophone](section%207/Xylophone/) | iOS app. |
| Section 8 | [EggTimer](section%208/EggTimer/) | Shows the "How do you like your eggs?" label and the soft_egg image. |
| Section 9 | [Quizzler](section%209/Quizzler/) | iOS app. |

Each project folder has its own `README.md` with the iOS concepts it covers; the descriptions above come from there.

All projects are built with Swift, UIKit and Storyboards (`Main.storyboard`, `AppDelegate`, `SceneDelegate`, `ViewController`), with images managed in `Assets.xcassets`.

## Repository structure

```
.
├── section 2/
│   └── I am Rich/
│       ├── README.md   # what the app does and what it covers
│       ├── I am Rich.xcodeproj
│       └── I am Rich/   # Swift sources, storyboards, assets
├── section 3/
│   └── I am poor/
│       ├── README.md   # what the app does and what it covers
│       ├── I am poor.xcodeproj
│       └── I am poor/   # Swift sources, storyboards, assets
├── section 4/
│   └── Dice Game/
│       ├── README.md   # what the app does and what it covers
│       ├── Dice Game.xcodeproj
│       └── Dice Game/   # Swift sources, storyboards, assets
├── section 5/
│   └── Magic 8 Ball/
│       ├── README.md   # what the app does and what it covers
│       ├── Magic 8 Ball.xcodeproj
│       └── Magic 8 Ball/   # Swift sources, storyboards, assets
├── section 6/
│   └── AutoLayout/
│       ├── README.md   # what the app does and what it covers
│       ├── AutoLayout.xcodeproj
│       └── AutoLayout/   # Swift sources, storyboards, assets
│   └── CalculatorLayout/
│       ├── README.md   # what the app does and what it covers
│       ├── CalculatorLayout.xcodeproj
│       └── CalculatorLayout/   # Swift sources, storyboards, assets
├── section 7/
│   └── Xylophone/
│       ├── README.md   # what the app does and what it covers
│       ├── Xylophone.xcodeproj
│       └── Xylophone/   # Swift sources, storyboards, assets
├── section 8/
│   └── EggTimer/
│       ├── README.md   # what the app does and what it covers
│       ├── EggTimer.xcodeproj
│       └── EggTimer/   # Swift sources, storyboards, assets
├── section 9/
│   └── Quizzler/
│       ├── README.md   # what the app does and what it covers
│       ├── Quizzler.xcodeproj
│       └── Quizzler/   # Swift sources, storyboards, assets
```
<!-- PROJECTS:END -->

## Running a project

1. Open the `.xcodeproj` of the project in Xcode.
2. Select an iOS Simulator (or a connected device).
3. Press **Run** (⌘R).

> The Projects and Repository structure sections are generated automatically
> by `scripts/update-readme.sh` on every commit (see `.githooks/pre-commit`).
