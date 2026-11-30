# The Adventure

*A top-down text-character adventure game, written in 1986 and brought back to life in QB64.*

![Language](https://img.shields.io/badge/language-QB64-blue) ![Version](https://img.shields.io/badge/version-1.1-green) ![Platform](https://img.shields.io/badge/platform-Windows-lightgrey)

---

## About

**The Adventure** is a top-down adventure game. You explore a map, find objects and fight monsters. Everything on screen is drawn with standard text characters: the landscape, the map and the commands. The game has no graphics.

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

1. Download the latest executable from the [Releases](../../releases) page *(or from the link on [my blog post](https://thedysk.blogspot.com/2022/09/adventure-v1.html))*.
2. Run it. No install is needed.

### Build from source

1. Download and install [QB64](https://qb64.com/) (or [QB64 Phoenix Edition](https://www.qb64phoenix.com/)).
2. Clone this repository:
   ```bash
   git clone https://github.com/TheDysk/QB64---Game---The-Adventure.git
   ```
3. Open the `.bas` source file in the QB64 IDE.
4. Press **F5** to compile and run it, or choose **Run → Make EXE Only** to build a standalone executable.

## How to play

<!-- TODO: add the controls and commands, e.g.
| Key / command | Action |
|---------------|--------|
| ...           | Move north |
| ...           | Pick up an object |
| ...           | Fight |
-->

- Move around the map and explore.
- Find objects along the way.
- Fight the monsters you meet.

## Repository contents

<!-- TODO: check these against the actual files in the repo -->

| File | Description |
|------|-------------|
| `*.bas` | QB64 source code (with full comments) |
| `*.exe` | Compiled Windows executable |
| `README.md` | This file |

## Roadmap

- [x] Recover the original code and map from the 1986 printouts
- [x] Convert to QB64 and add comments to the code
- [x] V1.0: a faithful conversion of the 1986 version
- [x] V1.1: bug fixes and the first playable release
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

**Simon Round** ([TheDysk](https://github.com/TheDysk)). I wrote it in 1986 and converted it in 2022.

<!-- TODO: add a licence, e.g. MIT -->
