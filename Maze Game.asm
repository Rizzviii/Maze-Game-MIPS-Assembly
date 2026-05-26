# MAZE GAME - MARS 4.5
# Controls: W/A/S/D = move, H = hint, P = pause, Q = quit
# Reach E to win. Collect C for bonus score.

.data

title:      .asciiz "\n========== MAZE GAME ==========\n"
menu:       .asciiz "1. Start Game\n2. Instructions\n3. Exit\nChoose: "
instructions: .asciiz "\nCONTROLS:\nW = UP\nS = DOWN\nA = LEFT\nD = RIGHT\nH = HINT\nP = PAUSE\nQ = QUIT\nReach E to win.\nCollect C for bonus score.\n\n"
pauseMsg:   .asciiz "\nGAME PAUSED - PRESS R TO RESUME\n"
wallMsg:    .asciiz "\n[!] WALL HIT!\n"
coinMsg:    .asciiz "\n[+] COIN COLLECTED!\n"
winMsg:     .asciiz "\nLEVEL COMPLETE!\n"
finalMsg:   .asciiz "\nCONGRATULATIONS! YOU COMPLETED ALL LEVELS!\n"
scoreTxt:   .asciiz "\nScore: "
movesTxt:   .asciiz "\nMoves: "
levelTxt:   .asciiz "\nLevel: "
timeTxt:    .asciiz "\nTime: "
hintUp:     .asciiz "\nHINT: TRY MOVING UP\n"
hintDown:   .asciiz "\nHINT: TRY MOVING DOWN\n"
hintLeft:   .asciiz "\nHINT: TRY MOVING LEFT\n"
hintRight:  .asciiz "\nHINT: TRY MOVING RIGHT\n"
newline:    .asciiz "\n"

playerRow:  .word 1
playerCol:  .word 1
score:      .word 0
moves:      .word 0
level:      .word 1
startTime:  .word 0
mazePtr:    .word 0

# Each maze is 10 rows x 20 cols. P = player start, E = exit, C = coin, # = wall.

maze1:
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'
.byte '#','P',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ','#'
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#',' ','#'
.byte '#',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ','#',' ','#'
.byte '#',' ','#','#','#','#','#','#','#','#','#','#','#','#','#','#',' ','#',' ','#'
.byte '#',' ','#',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ','#',' ','#',' ','#'
.byte '#',' ','#',' ','#','#','#','#','#','#','#','#','#','#',' ','#',' ','#',' ','#'
.byte '#',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ','#',' ',' ',' ','#',' ','#'
.byte '#','#','#','#','#','#','#','#','#','#','#','#',' ','#','#','#',' ','#','E','#'
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'

maze2:
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'
.byte '#','P',' ',' ','#',' ',' ',' ',' ',' ',' ',' ','#',' ',' ',' ',' ',' ',' ','#'
.byte '#',' ','#',' ','#',' ','#','#','#','#','#',' ','#',' ','#','#','#','#',' ','#'
.byte '#',' ','#',' ',' ',' ','#',' ',' ',' ','#',' ',' ',' ',' ',' ',' ','#',' ','#'
.byte '#',' ','#','#','#','#','#',' ','#',' ','#','#','#','#','#','#',' ','#',' ','#'
.byte '#',' ',' ',' ',' ',' ',' ',' ','#',' ',' ',' ',' ',' ',' ','#',' ','#',' ','#'
.byte '#','#','#','#','#','#','#',' ','#','#','#','#','#','#',' ','#',' ','#',' ','#'
.byte '#',' ',' ',' ',' ',' ','#',' ',' ',' ',' ',' ',' ','#',' ',' ',' ','#',' ','#'
.byte '#',' ','#','#','#',' ','#','#','#','#','#','#',' ','#','#','#',' ',' ','E','#'
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'

maze3:
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'
.byte '#','P',' ','#',' ',' ',' ',' ','#',' ',' ',' ',' ',' ','#',' ',' ',' ',' ','#'
.byte '#',' ',' ','#',' ','#','#',' ','#',' ','#','#','#',' ','#',' ','#','#',' ','#'
.byte '#','#',' ','#',' ',' ','#',' ',' ',' ','#',' ',' ',' ','#',' ',' ','#',' ','#'
.byte '#',' ',' ','#','#',' ','#','#','#','#','#',' ','#','#','#','#',' ','#',' ','#'
.byte '#',' ','#',' ',' ',' ',' ',' ',' ',' ',' ',' ','#',' ',' ','#',' ',' ',' ','#'
.byte '#',' ','#','#','#','#','#','#','#','#','#','#','#',' ','#','#','#','#',' ','#'
.byte '#',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ',' ','#',' ',' ',' ',' ','#',' ','#'
.byte '#','#','#','#','#','#','#','#','#','#','#',' ',' ',' ',' ',' ',' ',' ','E','#'
.byte '#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#','#'

.text
.globl main

main:
menuLoop:
    li $v0,4
    la $a0,title
    syscall
    li $v0,4
    la $a0,menu
    syscall
    li $v0,5
    syscall
    move $t0,$v0
    beq $t0,1,startGame
    beq $t0,2,showInstructions
    beq $t0,3,exitGame
    j menuLoop

showInstructions:
    li $v0,4
    la $a0,instructions
    syscall
    j menuLoop

startGame:
    li $t0,1
    sw $t0,level
    sw $t0,playerRow
    sw $t0,playerCol
    li $t0,0
    sw $t0,score
    sw $t0,moves
    la $t0,maze1
    sw $t0,mazePtr
    li $v0,30
    syscall
    sw $a0,startTime
    j gameLoop

gameLoop:
    jal printHUD
    jal printMaze
    li $v0,12
    syscall
    move $t0,$v0
    li $t1,'q'
    beq $t0,$t1,exitGame
    li $t1,'p'
    beq $t0,$t1,pauseGame
    li $t1,'h'
    beq $t0,$t1,showHint
    li $t1,'w'
    beq $t0,$t1,moveUp
    li $t1,'s'
    beq $t0,$t1,moveDown
    li $t1,'a'
    beq $t0,$t1,moveLeft
    li $t1,'d'
    beq $t0,$t1,moveRight
    j gameLoop

printHUD:
    li $v0,4
    la $a0,scoreTxt
    syscall
    li $v0,1
    lw $a0,score
    syscall
    li $v0,4
    la $a0,movesTxt
    syscall
    li $v0,1
    lw $a0,moves
    syscall
    li $v0,4
    la $a0,levelTxt
    syscall
    li $v0,1
    lw $a0,level
    syscall
    li $v0,30              # get current time in ms
    syscall
    lw $t0,startTime
    sub $t1,$a0,$t0
    li $t2,1000            # convert ms to seconds
    div $t1,$t2
    mflo $t1
    li $v0,4
    la $a0,timeTxt
    syscall
    li $v0,1
    move $a0,$t1
    syscall
    li $v0,4
    la $a0,newline
    syscall
    jr $ra

printMaze:
    lw $t0,mazePtr
    li $t1,0
rowLoop:
    beq $t1,10,mazeDone
    li $t2,0
colLoop:
    beq $t2,20,nextRow
    mul $t3,$t1,20
    add $t3,$t3,$t2
    add $t4,$t0,$t3
    lb $a0,0($t4)
    li $v0,11
    syscall
    addi $t2,$t2,1
    j colLoop
nextRow:
    li $v0,4
    la $a0,newline
    syscall
    addi $t1,$t1,1
    j rowLoop
mazeDone:
    jr $ra

moveUp:
    lw $t2,playerRow
    lw $t3,playerCol
    addi $t2,$t2,-1
    jal checkMove
    j gameLoop

moveDown:
    lw $t2,playerRow
    lw $t3,playerCol
    addi $t2,$t2,1
    jal checkMove
    j gameLoop

moveLeft:
    lw $t2,playerRow
    lw $t3,playerCol
    addi $t3,$t3,-1
    jal checkMove
    j gameLoop

moveRight:
    lw $t2,playerRow
    lw $t3,playerCol
    addi $t3,$t3,1
    jal checkMove
    j gameLoop

checkMove:
    # Save $ra: nested jal to updatePlayer would otherwise overwrite it
    addi $sp,$sp,-4
    sw $ra,0($sp)
    mul $t4,$t2,20
    add $t4,$t4,$t3
    lw $t5,mazePtr
    add $t5,$t5,$t4
    lb $t6,0($t5)
    li $t7,'#'
    beq $t6,$t7,wallHit
    li $t7,'C'
    beq $t6,$t7,collectCoin
    li $t7,'E'
    beq $t6,$t7,gameWon
    jal updatePlayer
    lw $ra,0($sp)
    addi $sp,$sp,4
    jr $ra

updatePlayer:
    lw $t0,playerRow        # erase player's current position
    lw $t1,playerCol
    mul $t4,$t0,20
    add $t4,$t4,$t1
    lw $t5,mazePtr
    add $t5,$t5,$t4
    li $t6,' '
    sb $t6,0($t5)
    sw $t2,playerRow        # save new position ($t2=row, $t3=col)
    sw $t3,playerCol
    mul $t4,$t2,20          # draw P at new position
    add $t4,$t4,$t3
    lw $t5,mazePtr
    add $t5,$t5,$t4
    li $t6,'P'
    sb $t6,0($t5)
    lw $t7,moves            # moves++
    addi $t7,$t7,1
    sw $t7,moves
    lw $t8,score            # score++
    addi $t8,$t8,1
    sw $t8,score
    jr $ra

wallHit:
    li $v0,4
    la $a0,wallMsg
    syscall
    lw $ra,0($sp)
    addi $sp,$sp,4
    jr $ra

collectCoin:
    li $v0,4
    la $a0,coinMsg
    syscall
    lw $t0,score            # +10 bonus score for coin
    addi $t0,$t0,10
    sw $t0,score
    jal updatePlayer
    lw $ra,0($sp)
    addi $sp,$sp,4
    jr $ra

showHint:
    lw $t0,playerRow
    lw $t1,playerCol
    addi $t2,$t1,1          # check right
    mul $t3,$t0,20
    add $t3,$t3,$t2
    lw $t4,mazePtr
    add $t4,$t4,$t3
    lb $t5,0($t4)
    li $t6,'#'
    bne $t5,$t6,hintRightShow
    addi $t2,$t0,1          # check down
    mul $t3,$t2,20
    add $t3,$t3,$t1
    lw $t4,mazePtr
    add $t4,$t4,$t3
    lb $t5,0($t4)
    li $t6,'#'
    bne $t5,$t6,hintDownShow
    addi $t2,$t1,-1         # check left
    mul $t3,$t0,20
    add $t3,$t3,$t2
    lw $t4,mazePtr
    add $t4,$t4,$t3
    lb $t5,0($t4)
    li $t6,'#'
    bne $t5,$t6,hintLeftShow
    li $v0,4                # default: hint up
    la $a0,hintUp
    syscall
    j gameLoop

hintRightShow:
    li $v0,4
    la $a0,hintRight
    syscall
    j gameLoop

hintDownShow:
    li $v0,4
    la $a0,hintDown
    syscall
    j gameLoop

hintLeftShow:
    li $v0,4
    la $a0,hintLeft
    syscall
    j gameLoop

pauseGame:
    li $v0,4
    la $a0,pauseMsg
    syscall
pauseLoop:
    li $v0,12
    syscall
    move $t0,$v0
    li $t1,'r'
    beq $t0,$t1,gameLoop
    j pauseLoop

gameWon:
    lw $ra,0($sp)           # restore $ra saved in checkMove
    addi $sp,$sp,4
    li $v0,4
    la $a0,winMsg
    syscall
    lw $t0,level
    addi $t0,$t0,1
    sw $t0,level
    li $t1,2
    beq $t0,$t1,loadLevel2
    li $t1,3
    beq $t0,$t1,loadLevel3
    li $t1,4
    beq $t0,$t1,finalVictory
    j gameLoop

loadLevel2:
    la $t0,maze2
    sw $t0,mazePtr
    li $t1,1
    sw $t1,playerRow
    sw $t1,playerCol
    j gameLoop

loadLevel3:
    la $t0,maze3
    sw $t0,mazePtr
    li $t1,1
    sw $t1,playerRow
    sw $t1,playerCol
    j gameLoop

finalVictory:
    li $v0,4
    la $a0,finalMsg
    syscall
    li $v0,10
    syscall

exitGame:
    li $v0,10
    syscall