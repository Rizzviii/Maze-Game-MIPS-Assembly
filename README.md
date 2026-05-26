# 🎮 Maze Game — MIPS Assembly

> **A fully playable terminal maze game written in MIPS Assembly**
> Navigate hand-crafted mazes, collect coins, beat the clock, and escape through the exit.

[![Language](https://img.shields.io/badge/Language-MIPS%20Assembly-blue?style=for-the-badge)](https://en.wikipedia.org/wiki/MIPS_architecture)
[![Simulator](https://img.shields.io/badge/Simulator-MARS%204.5-orange?style=for-the-badge)](http://courses.missouristate.edu/KenVollmar/mars/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](https://opensource.org/licenses/MIT)
[![GitHub](https://img.shields.io/badge/GitHub-Rizzviii-181717?style=for-the-badge&logo=github)](https://github.com/Rizzviii)

---

## 📸 Preview

```
Score: 14    Moves: 14    Level: 1    Time: 23

####################
#                  #
################## #
#                # #
# ############## # #
# #              # #
# # ##########   # #
# #          P # # #
############ ###  E#
####################
```

---

## ✨ Features

| Feature | Description |
|---|---|
| 🗺️ 3 Levels | Three hand-crafted 10×20 mazes of increasing difficulty |
| 🏆 Score System | +1 per step taken, +10 bonus for each coin collected |
| ⏱️ Live Timer | Elapsed time tracked and displayed in seconds |
| 🪙 Coins | Collectible `C` tiles scattered across mazes for bonus points |
| 💡 Hint System | Press `H` for a suggested direction when you're stuck |
| ⏸️ Pause / Resume | Pause at any time with `P`, resume with `R` |
| 🚪 Win Detection | Reaching `E` advances you to the next level automatically |

---

## 🕹️ Controls

| Key | Action |
|---|---|
| `W` | Move Up |
| `S` | Move Down |
| `A` | Move Left |
| `D` | Move Right |
| `H` | Show Hint |
| `P` | Pause Game |
| `R` | Resume (while paused) |
| `Q` | Quit |

---

## 🚀 Getting Started

### Prerequisites

- [MARS 4.5 MIPS Simulator](http://courses.missouristate.edu/KenVollmar/mars/) — download `Mars4_5.jar`
- Java 8 or later (required to run MARS)

### Running the Game

```bash
# 1. Clone the repository
git clone https://github.com/Rizzviii/Maze-Game-MIPS-Assembly.git
cd Maze-Game-MIPS-Assembly
```

Then in MARS:

1. Open **MARS 4.5** (`java -jar Mars4_5.jar`)
2. **File → Open** → select `maze_game.asm`
3. Press **F3** to Assemble
4. Press **F5** to Run
5. Use the **Run I/O** console at the bottom to play

> ⚠️ **Input is character-by-character.** Do **not** press Enter after each key — just tap the letter directly in the Run I/O panel.

---

## 🏗️ Project Structure

```
Maze-Game-MIPS-Assembly/
├── maze_game.asm      # Full game source (single file)
├── CHANGELOG.md       # Version history and bug fix log
├── README.md          # This file
└── .gitignore         # Ignores MARS build artifacts
```

---

## 🗺️ Maze Layout

Each maze is a **10 rows × 20 columns** character grid stored as a flat byte array in the `.data` section.

| Symbol | Meaning |
|---|---|
| `#` | Wall — impassable |
| ` ` | Open path |
| `P` | Player starting position |
| `E` | Exit — reach this to complete the level |
| `C` | Coin — collect for +10 bonus score |

---

## 🔧 Implementation Notes

### Stack discipline in `checkMove`

`checkMove` calls `jal updatePlayer` internally. Without saving `$ra` first, the nested `jal` would overwrite the return address and cause the game to freeze on every valid move. The fix saves and restores `$ra` via the stack at every exit path:

```asm
checkMove:
    addi $sp,$sp,-4
    sw   $ra,0($sp)     # save before nested jal
    ...
    lw   $ra,0($sp)
    addi $sp,$sp,4
    jr   $ra
```

### Timer displayed in seconds

`syscall 30` returns the system time in **milliseconds**. The raw elapsed value is divided by 1000 before display:

```asm
li   $t2,1000
div  $t1,$t2
mflo $t1            # now in whole seconds
```

### Level 3 solvability fix

The original Level 3 had row 8 columns 13–15 set to `'#'`, splitting the maze into two disconnected regions with no path to the exit. BFS confirmed neither side could reach the other. The fix opens those three cells to create a bottom corridor:

```
Before:  ###########  ###  E#
After:   ###########        E#
```

---

## 📄 License

This project is licensed under the **MIT License** — feel free to use, modify, and distribute.

---

## 👤 Author

**Baqar Rizvi**
[![GitHub](https://img.shields.io/badge/GitHub-Rizzviii-181717?style=flat&logo=github)](https://github.com/Rizzviii)

---

## 🙏 Acknowledgements

- [Missouri State University](http://courses.missouristate.edu/KenVollmar/mars/) for the MARS MIPS simulator
- MIPS Architecture documentation and community resources

---

**Built with ❤️ by Baqar Rizvi**
If you find this useful, please ⭐ star the repo!
