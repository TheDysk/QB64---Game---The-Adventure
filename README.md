# The Adventure

*A top-down text-character adventure game, written in 1986 and brought back to life in QB64.*

![Language](https://img.shields.io/badge/language-QB64-blue) ![Version](https://img.shields.io/badge/version-1.1-green) ![Platform](https://img.shields.io/badge/platform-Windows-lightgrey)

---

## About

> *A member of the royal family has been abducted by a great Wizard and is being held captive somewhere in the kingdom.*

**The Adventure** is a top-down adventure game. You travel around the kingdom, find objects to help you, fight monsters (or bribe them) and track down the stronghold where the prince or princess is held.

Everything on screen is drawn with standard text characters: the landscape, the map and the commands. The game has no graphics.

It is a faithful conversion of a game I first wrote in **1986**, when I was 17.

## History

### 1986: The original

In 1986 I was a Youth Training Scheme (YTS) trainee in the I.T. department of a local council. With a couple of weeks of my placement left and no more work to do, I wrote a game. I finished it in those two weeks and it ran.

The original was written in **Microsoft BASIC V1.0** on an **ICL DRS 20 Model 50** minicomputer. That machine could only show text, so everything in the game was drawn with text characters.

### 2021: The rediscovery

The game was saved on an 8-inch floppy disc, which is probably lost. But printouts of the code listing and the map survived in an old folder. When I found the folder in 2021, the ink was fading.

To save the game I:

1. photographed every printed page with my phone
2. ran the photos through OCR (optical character recognition)
3. checked the OCR output by hand against the printouts, line by line and character by character, until the code and the map data were correct.

### 2022: The conversion

I converted the game to **QB64** (QuickBASIC 64). For the first time the source code has comments. The original had none, so I had to trace every variable and follow the game logic to understand how it worked.

- **V1.0** (June 2022): The first conversion, faithful to the 1986 final version, "warts and all".
- **V1.1** (September 2022): The first playable release after a few months of bug fixing. It works the way the 17-year-old me first imagined it.

## Getting started

### Play the ready-made executable (Windows)

1. Download [`adventure.exe`](adventure.exe) from this repository (click the file, then the **Download raw file** button).
2. Run it. No install is needed.

### Build from source

1. Download and install [QB64](https://qb64.com/) or [QB64 Phoenix Edition](https://www.qb64phoenix.com/).
2. Clone this repository:
   ```bash
   git clone https://github.com/TheDysk/QB64---Game---The-Adventure.git
   ```
3. Open `adventure V1.1 QB64 (2022 code).bas` in the QB64 IDE.
4. The second line sets the program icon with a full path from my machine:
   ```basic
   $ExeIcon:'D:\qb64-x86\TheAdventure\adventure.ico'
   ```
   Change this to wherever `adventure.ico` is on your computer, or delete the line.
5. Press **F5** to compile and run it, or choose **Run → Make EXE Only** to build a standalone executable.

## How to play

### Starting a game

1. Press any key on the title screen.
2. Choose **M** or **F**. Play as a man and you rescue the **princess** from **the Wizard**; play as a woman and you rescue the **prince** from **the Witch**.
3. Read the instructions, then press any key to begin.

You start on the east side of the kingdom with **1000 strength** and **100 gold coins**.

### Controls

Type a command and press **Enter**. The number keys match the layout of a numeric keypad, as shown by the compass on screen.

| Key | Action |
|-----|--------|
| **8** | Move north |
| **2** | Move south |
| **4** | Move west |
| **6** | Move east |
| **7** / **9** | Move north-west / north-east |
| **1** / **3** | Move south-west / south-east |
| **5** (or just Enter) | Stay where you are |
| **T** | Take the object at your location |
| **D** | Drop an object (you're then asked which one) |

When a monster appears:

| Key | Action |
|-----|--------|
| **F** | Fight the monster |
| **G** | Give it gold so it leaves you alone |

### The screen

```
 ┌──────────────┬──────────────────────────┬──────────────────────┐
 │ Map key      │ Location: LAT / LON      │ Moves                │
 │              │ ┌──────────────────────┐ │ Monsters killed      │
 │              │ │   25 × 7 view of the │ │ Strength             │
 │              │ │   map, with you (O)  │ │ Gold                 │
 │              │ │   in the centre      │ │ Objects carried (4)  │
 │              │ └──────────────────────┘ │                      │
 │              │ Object here / messages   │                      │
 ├──────────────┼──────────────────────────┼──────────────────────┤
 │ Compass      │ Commands                 │ Monster: type,       │
 │              │ Current terrain          │ strength, gold, food │
 └──────────────┴──────────────────────────┴──────────────────────┘
```

### The map

The kingdom is an 80 × 80 grid surrounded by sea. You only ever see the part around you.

| Symbol | Terrain | What happens |
|:------:|---------|--------------|
| `O` | You, the adventurer | |
| `%` | Solid ground | |
| `T` | Forest | |
| `^` | Mountains | |
| `R` | Ruins | You find some gold |
| `B` | Buildings | You find some gold |
| `D` | Druid temple | You find gold and regain strength |
| `I` | Inn | You regain strength |
| `[]` | Pit | You lose 3 strength |
| `@` | Whirlwind | You lose 5 strength |
| `.` | Water | You can't cross without a boat |
| `*` | Marsh | You can't cross without a boat |

Every move costs **4 strength**. If you head too far out to sea, you're told it's **too deep that way**.

### Monsters

Each move has about a 1 in 3 chance of a monster appearing. There are 13 kinds, from the weak **Serpent** and **Wolf** up to the **Giant** and the mighty **Dragon**:

Wraith · Worlock · Wizard · Druid · Gnome · Serpent · Wolf · Werewolf · Kraken · Balrog · Golum · Giant · Dragon

- **Fight (F):** You and the monster trade blows until one of you runs out of strength. Win, and you take its gold and eat its food to get your strength back.
- **Give gold (G):** The monster takes a random amount, up to 30 coins, and leaves you alone. You can't pay if you don't have enough.

### Objects

Seven objects are hidden around the kingdom: **a scroll, a boat, a book, a ring, a golden key, a silver key** and **a bottle**. You can carry up to four at a time. The boat lets you cross water and marshes.

### Winning

Find **the stronghold**, but watch out for the genie who blocks one of the ways in. Inside, you have to defeat a **Giant Balrog** and then the **Wizard** or **Witch** to free the prisoner. If your strength runs out, you've failed, and you can try again.

## Repository contents

| File | Description |
|------|-------------|
| `adventure V1.1 QB64 (2022 code).bas` | The QB64 source, restructured with named labels in place of line numbers and with comments added. |
| `adventure V1.1 QB64 (Original 1986 Microsoft Basic V1 code).bas` | The same game in QB64, but kept as close as possible to the 1986 listing, with its original line numbers and `GOTO`s. |
| `MAP.txt` | The map, object and monster data as recovered from the 1986 printout, with the original line numbers. |
| `Objects & Monsters - Locations.docx` | Notes on where the objects and monsters are. **Spoilers!** |
| `adventure.exe` | The compiled game for Windows. |
| `adventure.ico` | The program icon. |
| `README.md` | This file. |

## Roadmap

- [x] Recover the original code and map from the 1986 printouts
- [x] Convert to QB64 and add comments to the code
- [x] V1.0: a faithful conversion of the 1986 version
- [x] V1.1: bug fixes and the first playable release
- [x] 2026 fixes: objects (including the boat) can now be taken and dropped, so the stronghold can be reached; running out of strength ends the game; and "another game" starts afresh
- [ ] **V2**: optimised code and improved gameplay, story and controls
- [ ] Upgrade the visuals with ANSI art or bitmap graphics for the map and monsters

Ideas for further ports, just for fun: a COBOL version on x86, a Sinclair ZX81 version with chunky graphics (in assembler), a Minecraft version with command blocks, and a VBA version in Excel or Word.

## Read more

The full story is on my blog, **TheDysk**:

1. [My Adventure Game – In the beginning…](https://thedysk.blogspot.com/2021/05/my-adventure-game-in-beginning.html) (May 2021)
2. [The saga continues – Adventure V1.0](https://thedysk.blogspot.com/2022/06/the-saga-continue-adventure-v10.html) (June 2022)
3. [The Adventure V1.1 – It's here… at last](https://thedysk.blogspot.com/2022/09/adventure-v1.html) (September 2022)

## Feedback

If you find a bug, have trouble running the game or just want to share your thoughts, please [open an issue](../../issues) or leave a comment on the blog.

## Author

**Simon Round** ([TheDysk](https://github.com/TheDysk))

Copyright © 1986, 2022, 2026 Simon Round.
