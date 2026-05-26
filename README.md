# Maze Game — MIPS Assembly (MARS 4.5)

A fully playable terminal maze game written in MIPS Assembly, designed to run on the [MARS 4.5](http://courses.missouristate.edu/KenVollmar/mars/) simulator. Navigate through three hand-crafted levels, collect coins, use hints, and race the clock to reach the exit.

\---

## Screenshots

```
Score: 14    Moves: 14    Level: 1    Time: 23

####################
#                  #
################## #
#                # #
# ############## # #
# #              # #
# # ########## # # #
# #          P # # #
############ ###  E#
####################
```

\---

## Features

|Feature|Description|
|-|-|
|3 Levels|Three hand-crafted mazes of increasing difficulty|
|Score System|+1 per move, +10 bonus per coin collected|
|Live Timer|Elapsed time displayed in seconds|
|Coin Collectibles|`C` tiles scattered through mazes for bonus points|
|Hint System|Press `H` to get a suggested direction|
|Pause / Resume|Press `P` to pause, `R` to resume|
|Win Detection|Detects reaching `E` and advances to next level|

\---

## Controls

|Key|Action|
|-|-|
|`W`|Move Up|
|`S`|Move Down|
|`A`|Move Left|
|`D`|Move Right|
|`H`|Show Hint|
|`P`|Pause|
|`R`|Resume (while paused)|
|`Q`|Quit|

\---

## Requirements

* [MARS 4.5 MIPS Simulator](http://courses.missouristate.edu/KenVollmar/mars/)
* Java 8 or later (required to run MARS)

\---

## How to Run

1. Download and open **MARS 4.5** (`Mars4\_5.jar`)
2. Click **File → Open** and select `maze\_game.asm`
3. Click **Assemble** (F3)
4. Click **Run** (F5)
5. Interact via the **Run I/O** console at the bottom

> \*\*Important:\*\* Input is read character-by-character. You do \*\*not\*\* need to press Enter after each keypress — just tap the letter key directly in the Run I/O panel.

\---

## Project Structure

```
Maze-Game-MIPS-Assembly/
├── maze\_game.asm      # Full game source (single file)
├── README.md          # This file
├── CHANGELOG.md       # Version history and bug fixes
└── .gitignore         # Ignores MARS build artifacts
```

\---

## Maze Layout

Each maze is a **10 × 20** character grid stored as a flat byte array in the `.data` section.

|Symbol|Meaning|
|-|-|
|`#`|Wall (impassable)|
|` `|Open path|
|`P`|Player start position|
|`E`|Exit (reach to complete level)|
|`C`|Coin (+10 score bonus)|

\---

## Implementation Notes

### Stack discipline in `checkMove`

`checkMove` uses `jal updatePlayer` internally. To prevent `$ra` from being overwritten and causing the game to freeze, the return address is saved to the stack on entry and restored before every exit path:

```asm
checkMove:
    addi $sp,$sp,-4
    sw   $ra,0($sp)
    ...
    lw   $ra,0($sp)
    addi $sp,$sp,4
    jr   $ra
```

### Timer in seconds

`syscall 30` returns the system time in **milliseconds**. The elapsed value is divided by 1000 before display:

```asm
li  $t2,1000
div $t1,$t2
mflo $t1        # now in seconds
```

\---

## Author

**Baqar** — [@Rizzviii](https://github.com/Rizzviii)

\---

## License

This project is open source under the [MIT License](https://opensource.org/licenses/MIT).

