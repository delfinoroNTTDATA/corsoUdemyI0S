# Xylophone

Seven coloured keys (C to B): tapping a key plays its note and briefly dims the key.

**What it covers**
- Playing sound files from the app bundle with `AVFoundation` (`AVAudioPlayer`, `AVAudioSession`)
- One `@IBAction` for all keys, using `sender.currentTitle` to pick the `.wav` file
- Finding a resource with `Bundle.main.path(forResource:ofType:)`
- Error handling with `do` / `try` / `catch`
- Running code after a delay with `Timer.scheduledTimer` (restoring the key's `alpha`)
