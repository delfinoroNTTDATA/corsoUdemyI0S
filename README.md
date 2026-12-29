# corsoUdemyI0S

My exercises and projects from a Udemy iOS development course (iOS 13+, Swift, UIKit).
Each course section has its own folder with one small Xcode app.

## What I've learned so far

| Topic | Where |
|-------|-------|
| Creating an Xcode project, running on the Simulator | I am Rich, I am poor |
| Building a UI in Interface Builder: `UILabel`, `UIImageView`, `UIButton` | All projects |
| Images and app icons in `Assets.xcassets` | All projects |
| Linking UI to code with `@IBOutlet` and `@IBAction` | Dice Game and every later project |
| Arrays and random values (`randomElement()`, `Int.random(in:)`) | Dice Game, Magic 8 Ball, AutoLayout, Dice (Swift UI) |
| Auto Layout: constraints, stack views, screen sizes and rotation | AutoLayout, CalculatorLayout, Destini, BMI Calculator, Tipsy, Clima |
| One `@IBAction` for many buttons, reading `sender.currentTitle` | CalculatorLayout, Xylophone, EggTimer, Quizzler, Destini, Tipsy |
| Property observers (`didSet`), computed properties, `guard let`, `switch` | CalculatorLayout, FlashChat |
| Playing sounds with `AVFoundation` (`AVAudioPlayer`) and error handling with `do`/`try`/`catch` | Xylophone, EggTimer |
| `Timer`: delays, repeating countdowns, `invalidate()`, `#selector` | Xylophone, EggTimer, Quizzler |
| Dictionaries and type conversion (`Int` → `Float`) | EggTimer |
| Showing progress with `UIProgressView` | EggTimer, Quizzler |
| MVC pattern, structs, `mutating` methods | Quizzler, Destini, BMI Calculator, Tipsy |
| Changing a button's title from code (`setTitle(_:for:)`) | Destini |
| Multiple screens: segues, `performSegue`, `prepare(for:sender:)` | BMI Calculator, Tipsy, FlashChat |
| Presenting and dismissing view controllers | BMI Calculator, Tipsy, FlashChat |
| Reading input from `UISlider` | BMI Calculator |
| Reading input from `UIStepper` | Tipsy |
| Text input with `UITextField` and its delegate | Tipsy, Clima, FlashChat |
| Protocols and the delegate pattern | Clima |
| Extensions to split code by responsibility | Clima |
| Networking with `URLSession` | Clima, Hacker News |
| Parsing JSON with `Codable` / `JSONDecoder` | Clima, Hacker News |
| Updating the UI from the main thread (`DispatchQueue.main`) | Clima, FlashChat, Hacker News |
| Getting the user's location with `CoreLocation` | Clima |
| Practising the topics of the earlier projects | ByteCoin |
| Classes, inheritance and `init` | FlashChat, Hacker News |
| Lists with `UITableView`: data source, delegate, reusable cells | FlashChat |
| Firebase: authentication and Firestore | FlashChat |
| Navigation controllers and the navigation bar | FlashChat |
| Building screens with SwiftUI | I am Rich (SwiftUI), RobertoCard, Dice (Swift UI), Hacker News |

<!-- PROJECTS:START -->
## Projects

| Section | Project | Description |
|---------|---------|-------------|
| Section 2 | [I am Rich](section%202/I%20am%20Rich/) | First app of the course: a single screen with an "I Am Rich" title and a diamond picture, built entirely in Interface Builder (no Swift logic). |
| Section 3 | [I am poor](section%203/I%20am%20poor/) | Course challenge: rebuild "I am Rich" from scratch as "I am poor", showing an "I am poor" title and a piece of coal (no Swift logic). |
| Section 4 | [Dice Game](section%204/Dice%20Game/) | Dicee: tap **Roll** to show two random dice faces, on a green background with the Dicee logo. |
| Section 5 | [Magic 8 Ball](section%205/Magic%208%20Ball/) | Ask the ball a question and tap **Ask**: it shows one of five random answers. The screen has an "Ask me anything..." title and starts with an empty ball. |
| Section 6 | [AutoLayout](section%206/AutoLayout/) | The Dice Game rebuilt with Auto Layout, so the screen adapts to every iPhone size and to landscape. Tap **Roll** to show two random dice. |
| Section 6 | [CalculatorLayout](section%206/CalculatorLayout/) | A calculator screen built with nested stack views, then made to work: digits, decimal point, **AC**, **+/-**, **%** and the four operations, with chained calculations and a division-by-zero "Error". |
| Section 7 | [Xylophone](section%207/Xylophone/) | Seven coloured keys (C to B): tapping a key plays its note and briefly dims the key. |
| Section 8 | [EggTimer](section%208/EggTimer/) | Choose **Soft**, **Medium** or **Hard**: a progress bar fills up while the egg cooks, then the title changes to "DONE!" and an alarm plays. |
| Section 9 | [Quizzler](section%209/Quizzler/) | A true/false quiz: answer each question with **True** or **False**, the button flashes green or red, and the score and progress bar update. The quiz restarts after the last question. |
| Section 10 | [Destini](section%2010/Destini/) | A choose-your-own-adventure story: each screen shows a piece of the story and two choices, and the choice you tap decides where the story goes next, until one of three endings brings you back to the start. |
| Section 11 | [BMI Calculator](section%2011/BMI%20Calculator/) | BMI Calculator, the section 11 project of the course. Its screen shows "CALCULATE YOUR BMI", "Height", "0m", "Weight", "0Kg", "YOUR RESULT", "19.5", "EAT SOME MORE SNACKS!", "CALCULATE", "RECALCULATE". |
| Section 12 | [Tipsy](section%2012/Tipsy/) | Tipsy, the section 12 project of the course. Its screen shows "Select tip", "Choose Split", "2", "Enter bill total", "56.32", "Total per person", "Split between 2 people, with 10% tip.", "0%", "10%", "20%", "Calculate", "Recalculate". |
| Section 13 | [Clima](section%2013/Clima/) | iOS app. |
| Section 14 | [ByteCoin](section%2014/ByteCoin/) | iOS app. |
| Section 15 | [FlashChat](section%2015/FlashChat/) | FlashChat, the section 15 project of the course. Its screen shows "Log In", "Register". |
| Section 17 | [RobertoCard](section%2017/RobertoCard/) | RobertoCard, the section 17 project of the course. |
| Section 17 | [Dice (Swift UI)](section%2017/Dice%20(Swift%20UI)/) | Dice (Swift UI), the section 17 project of the course. |
| Section 17 | [Hacker News](section%2017/Hacker%20News/) | Hacker News, the section 17 project of the course. |
| Section 17 | [I am Rich (SwiftUI)](section%2017/I%20am%20Rich%20(SwiftUI)/) | I am Rich (SwiftUI), the section 17 project of the course. |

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
├── section 10/
│   └── Destini/
│       ├── README.md   # what the app does and what it covers
│       ├── Destini.xcodeproj
│       └── Destini/   # Swift sources, storyboards, assets
├── section 11/
│   └── BMI Calculator/
│       ├── README.md   # what the app does and what it covers
│       ├── BMI Calculator.xcodeproj
│       └── BMI Calculator/   # Swift sources, storyboards, assets
├── section 12/
│   └── Tipsy/
│       ├── README.md   # what the app does and what it covers
│       ├── Tipsy.xcodeproj
│       └── Tipsy/   # Swift sources, storyboards, assets
├── section 13/
│   └── Clima/
│       ├── README.md   # what the app does and what it covers
│       ├── Clima.xcodeproj
│       └── Clima/   # Swift sources, storyboards, assets
├── section 14/
│   └── ByteCoin/
│       ├── README.md   # what the app does and what it covers
│       ├── ByteCoin.xcodeproj
│       └── ByteCoin/   # Swift sources, storyboards, assets
├── section 15/
│   └── FlashChat/
│       ├── README.md   # what the app does and what it covers
│       ├── FlashChat.xcodeproj
│       └── FlashChat/   # Swift sources, storyboards, assets
├── section 17/
│   └── RobertoCard/
│       ├── README.md   # what the app does and what it covers
│       ├── RobertoCard.xcodeproj
│       └── RobertoCard/   # Swift sources, storyboards, assets
│   └── Dice (Swift UI)/
│       ├── README.md   # what the app does and what it covers
│       ├── Dice (Swift UI).xcodeproj
│       └── Dice (Swift UI)/   # Swift sources, storyboards, assets
│   └── Hacker News/
│       ├── README.md   # what the app does and what it covers
│       ├── Hacker News.xcodeproj
│       └── Hacker News/   # Swift sources, storyboards, assets
│   └── I am Rich (SwiftUI)/
│       ├── README.md   # what the app does and what it covers
│       ├── I am Rich (SwiftUI).xcodeproj
│       └── I am Rich (SwiftUI)/   # Swift sources, storyboards, assets
```
<!-- PROJECTS:END -->

## Running a project

1. Open the `.xcodeproj` of the project in Xcode.
2. Select an iOS Simulator (or a connected device).
3. Press **Run** (⌘R).

> The Projects and Repository structure sections are generated automatically
> by `scripts/update-readme.sh` on every commit (see `.githooks/pre-commit`).
> New projects are also added to "What I've learned so far" automatically by
> `scripts/update-learned.py`, from the iOS topics found in their code; it also
> creates the project's `README.md` if it is missing. Rows can then be edited by hand.
