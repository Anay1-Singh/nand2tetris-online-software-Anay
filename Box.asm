
// Nand2Tetris Capstone
// K = 12
// Draw black box while key is pressed

(LOOP)
@KBD
D=M
@DRAW
D;JGT

// Clear the box
@16768
D=A
@R13
M=D

@20
D=A
@R14
M=D

(CLEAR)
@R13
A=M
M=0

@R13
D=M
@32
D=D+A
@R13
M=D

@R14
M=M-1
D=M
@CLEAR
D;JGT

@LOOP
0;JMP

// Draw the box
(DRAW)
@16768
D=A
@R13
M=D

@20
D=A
@R14
M=D

(DRAWLOOP)
@R13
A=M
M=-1

@R13
D=M
@32
D=D+A
@R13
M=D

@R14
M=M-1
D=M
@DRAWLOOP
D;JGT

@LOOP
0;JMP

