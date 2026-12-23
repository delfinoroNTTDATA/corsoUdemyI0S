# Quizzler

A true/false quiz: answer each question with **True** or **False**, the button flashes green or red, and the score and progress bar update. The quiz restarts after the last question.

**What it covers**
- The MVC pattern: `Model` (`Question`, `QuizBrain`), `View` (`Main.storyboard`) and `Controller` (`ViewController`) folders
- Structs with properties, an initializer and methods; `mutating` methods
- Keeping the quiz logic in `QuizBrain` and the UI updates in the controller
- Calling a method after a delay with `Timer` and `#selector` (`@objc func updateUI`)
- String interpolation for the score label
