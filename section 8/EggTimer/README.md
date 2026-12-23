# EggTimer

Choose **Soft**, **Medium** or **Hard**: a progress bar fills up while the egg cooks, then the title changes to "DONE!" and an alarm plays.

**What it covers**
- Dictionaries (`[String: Int]`) to map each hardness to its cooking time
- A repeating `Timer` that counts seconds, and `invalidate()` to stop or restart it
- Showing progress with `UIProgressView`
- Converting between `Int` and `Float` to compute the progress
- Playing an `.mp3` alarm with `AVAudioPlayer`
