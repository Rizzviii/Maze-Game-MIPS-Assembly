# Changelog

All notable changes to this project are documented here.

---

## [1.0.0] — 2026-05-26

### Initial release
- Three playable levels with hand-crafted 10×20 mazes
- Player movement via W/A/S/D keys
- Score system (+1 per move, +10 per coin)
- Live timer displayed in seconds
- Hint system (H key) suggesting a valid direction
- Pause/resume functionality (P/R keys)
- Level progression with win detection

### Bug fixes (applied before release)

#### Movement freeze on valid moves (`D` key and others)
- **Cause:** `checkMove` called `jal updatePlayer` without saving `$ra` first, overwriting the return address and causing execution to jump to garbage after `updatePlayer` returned.
- **Fix:** Added stack save/restore of `$ra` at the entry and all exit points of `checkMove`.

#### Timer displaying milliseconds instead of seconds
- **Cause:** `syscall 30` returns time in milliseconds; the raw elapsed value was printed directly.
- **Fix:** Added `div $t1,$t2 / mflo $t1` (÷ 1000) before displaying the time.

#### Level 3 unsolvable
- **Cause:** Row 8 of `maze3` had wall tiles at columns 13–15, splitting the maze into two disconnected regions. The player could never reach the exit.
- **Fix:** Changed columns 13, 14, and 15 of row 8 from `'#'` to `' '`, opening a corridor at the bottom that connects both halves.
