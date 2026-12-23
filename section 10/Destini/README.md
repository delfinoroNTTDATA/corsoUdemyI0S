# Destini

A choose-your-own-adventure story: each screen shows a piece of the story and two choices, and the choice you tap decides where the story goes next, until one of three endings brings you back to the start.

**What it covers**
- Auto Layout: constraints, stack views, screen sizes and rotation
- One `@IBAction` for many buttons, reading `sender.currentTitle`
- MVC pattern, structs, `mutating` methods: `Story` holds a step and its two destinations, `StoryBrain` keeps track of the current step
- Changing a button's title from code (`setTitle(_:for:)`)
