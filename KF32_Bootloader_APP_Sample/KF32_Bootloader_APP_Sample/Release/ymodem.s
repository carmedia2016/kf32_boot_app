	.file	"ymodem.c"
	.section .text$Receive_Byte
	.align	1
	.type	Receive_Byte, @function
Receive_Byte:
	PUSH	r6
	LD	r1,#327679
	LD	r4,#1073744512
	MOV	r3,#1
	MOV	r6,#1
	LSL	r6,#11
.L6:
	LD.w	r5,[r4+#2]
	ANL	r5,r5,r3
	JZ	.L2
	LD.w	r5,[r4+#2]
	SET	r5,#16
	ST.w	[r4+#2],r5
.L3:
	LD	r2,#1073744512
	LD.w	r5,[r4+#2]
	ANL	r5,r5,r3
	JNZ	.L3
	LD.w	r5,[r2+#2]
	CLR	r5,#16
	ST.w	[r2+#2],r5
.L2:
	LD.w	r5,[r4+#2]
	ANL	r5,r5,r6
	JNZ	.L13
	SUB	r1,r1,#1
	JNZ	.L6
	MOV	r0,#0
	NOT	r0,r0
	POP	r6
	JMP	lr
.L13:
	LD	r5,#1073744512
	LD.w	r5,[r5+#3]
	ST.b	[r0],r5
	MOV	r0,#0
	POP	r6
	JMP	lr
	.size	Receive_Byte, .-Receive_Byte
	.section .text$Send_Byte
	.align	1
	.type	Send_Byte, @function
Send_Byte:
	PUSH	{r6, lr}
	MOV	r1,r0
	LD	r0,#1073744512
	LD	r5,#USART_SendData
	LJMP	r5
	LD	r6,#USART_Get_Transmitter_Empty_Flag
.L15:
	LD	r0,#1073744512
	LJMP	r6
	CMP	r0,#0
	JZ	.L15
	POP	{r6, pc}
	.size	Send_Byte, .-Send_Byte
	.section .text$Ymodem_Receive
	.align	1
	.export	Ymodem_Receive
	.type	Ymodem_Receive, @function
Ymodem_Receive:
	PUSH	{r6, r7, r8, r9, r10, r11, r12, lr}
	SUB	sp,#12
	MOV	r7,r0
	MOV	r8,#0
	MOV	r11,r8
	MOV	r10,r8
	LD	r6,#Receive_Byte
	LD	r4,#Send_Byte
	MOV	r9,r4
	MOV	r12,r6
	ADD	r5,r0,#3
	ST.w	[sp+#2],r5
.L67:
	MOV	r5,#0
	ST.h	[sp],r5
	MOV	r4,sp
	ADD	r0,r4,#4
	LJMP	r6
	CMP	r0,#0
	JNZ	.L22
	LD.b	r5,[sp+#4]
	CMP	r5,#4
	JZ	.L25
	CMP	r5,#4
	JHI	.L28
	CMP	r5,#1
	JZ	.L23
	CMP	r5,#2
	JZ	.L70
.L22:
	CMP	r11,#0
	JZ	.L47
	ADD	r10,#1
.L47:
	CMP	r10,#5
	JGT	.L71
	MOV	r0,#67
	LJMP	r9
	JMP	.L67
.L28:
	CMP	r5,#65
	JZ	.L27
	CMP	r5,#97
	JZ	.L27
	CMP	r5,#24
	JNZ	.L22
	MOV	r5,sp
	ADD	r0,r5,#4
	LJMP	r12
	CMP	r0,#0
	JNZ	.L22
	LD.b	r5,[sp+#4]
	CMP	r5,#24
	JNZ	.L22
	MOV	r7,r0
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#9
	LD	r5,#GPIO_Toggle_Output_Data_Config
	LJMP	r5
	MOV	r0,#6
	LJMP	r9
	MOV	r0,r7
	ADD	sp,#12
	POP	{r6, r7, r8, r9, r10, r11, r12, pc}
.L27:
	MOV	r0,#24
	LJMP	r9
	MOV	r0,#24
	LJMP	r9
	MOV	r0,#2
	NOT	r0,r0
.L66:
	ADD	sp,#12
	POP	{r6, r7, r8, r9, r10, r11, r12, pc}
.L70:
	MOV	r4,#1
	LSL	r4,#10
	ST.h	[sp],r4
.L29:
	ST.b	[r7],r5
	MOV	r5,#1
	ST.h	[sp+#1],r5
	LD.h	r5,[sp]
	ZXT.h	r5,r5
	LD.h	r4,[sp+#1]
	ZXT.h	r4,r4
	ADD	r5,r5,#4
	CMP	r4,r5
	JLE	.L57
	JMP	.L33
.L72:
	LD.h	r5,[sp+#1]
	ADD	r5,r5,#1
	ZXT.h	r5,r5
	ST.h	[sp+#1],r5
	LD.h	r4,[sp]
	ZXT.h	r4,r4
	LD.h	r5,[sp+#1]
	ZXT.h	r5,r5
	ADD	r4,r4,#4
	CMP	r4,r5
	JLT	.L33
.L57:
	LD.h	r0,[sp+#1]
	ZXT.h	r0,r0
	ADD	r0,r7,r0
	LJMP	r6
	CMP	r0,#0
	JZ	.L72
	JMP	.L22
.L33:
	LD.b	r5,[r7+#2]
	NOT	r5,r5
	LD.b	r4,[r7+#1]
	ZXT.b	r5,r5
	CMP	r4,r5
	JNZ	.L22
	LD.h	r10,[sp]
	ZXT.h	r10,r10
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#9
	LD	r4,#GPIO_Toggle_Output_Data_Config
	LJMP	r4
	CMP	r10,#0
	JNZ	.L65
	MOV	r0,#6
	LJMP	r9
	MOV	r0,#100
.L73:
	ADD	sp,#12
	POP	{r6, r7, r8, r9, r10, r11, r12, pc}
.L65:
	LD.b	r4,[r7+#1]
	ZXT.b	r5,r8
	CMP	r4,r5
	JZ	.L37
	MOV	r0,#21
	LJMP	r9
	MOV	r10,#0
	JMP	.L67
.L23:
	MOV	r4,#128
	ST.h	[sp],r4
	JMP	.L29
.L25:
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#9
	LD	r5,#GPIO_Toggle_Output_Data_Config
	LJMP	r5
	MOV	r0,#6
	LJMP	r9
	MOV	r0,#100
	JMP	.L73
.L37:
	CMP	r8,#0
	JNZ	.L39
	LD.b	r4,[r7+#3]
	CMP	r4,#0
	JZ	.L40
	ADD	r3,r7,#4
	MOV	r5,r8
	LD	r2,#file_name
	MOV	r1,#255
	ADD	r1,r1,#1
	JMP	.L42
.L74:
	CMP	r5,r1
	JZ	.L41
.L42:
	ST.b	[r2+r5],r4
	ADD	r5,r5,#1
	LD.b	r4,[r3++]
	CMP	r4,#0
	JNZ	.L74
.L41:
	MOV	r10,#0
	//++++
	PUSH r2
	ADD r2,r5 
	ST.B [r2],r10
	POP r2
	//replace_ST.x [r2+r5],r10
	MOV	r0,#6
	LJMP	r9
	MOV	r0,#67
	LJMP	r9
	MOV	r8,#1
	MOV	r11,r8
	JMP	.L67
.L39:
	MOV	r5,r8
	SUB	r4,r5,#1
	MOV	r5,#7
	ANL	r4,r4,r5
	MOV	r10,r4
	LSL	r0,r4,r5
	LD	r4,#test
	ADD	r0,r4,r0
	LD.w	r1,[sp+#2]
	MOV	r2,#128
	LD	r5,#memcpy
	LJMP	r5
	CMP	r10,#7
	JZ	.L75
.L43:
	MOV	r0,#6
	LD	r5,#Send_Byte
	MOV	r10,r5
	LJMP	r9
	ADD	r8,#1
	CMP	r8,#80
	JHI	.L76
	MOV	r11,#1
	MOV	r10,#0
	JMP	.L67
.L71:
	MOV	r0,#24
	LJMP	r9
	MOV	r0,#24
	LJMP	r9
	MOV	r0,#0
	JMP	.L66
.L75:
	LD	r4,#FlashDestination
	MOV	r10,r4
	LD.w	r0,[r4]
	LD	r1,#test
	MOV	r2,#128
	LD	r5,#FLASH_PageWrite_fun
	LJMP	r5
	MOV	r5,#1
	LSL	r5,#10
	LD.w	r4,[r10]
	ADD	r5,r4,r5
	ST.w	[r10],r5
	JMP	.L43
.L76:
	MOV	r0,#24
	LJMP	r10
	MOV	r0,#24
	LJMP	r10
	MOV	r0,#100
	JMP	.L66
.L40:
	MOV	r0,#6
	LJMP	r9
	MOV	r0,r8
	JMP	.L66
	.size	Ymodem_Receive, .-Ymodem_Receive
	.section .text$UpdateCRC16
	.align	1
	.export	UpdateCRC16
	.type	UpdateCRC16, @function
UpdateCRC16:
	ZXT.b	r1,r1
	ZXT.h	r0,r0
	MOV	r4,#255
	ADD	r4,r4,#1
	ORL	r5,r1,r4
	MOV	r2,#255
	ADD	r2,r2,#1
	MOV	r4,#1
	LSL	r4,#16
	LD	r1,#4129
.L80:
	ADD	r0,r0,r0
	ADD	r5,r5,r5
	ANL	r3,r5,r2
	JZ	.L78
	ADD	r0,r0,#1
.L78:
	ANL	r3,r0,r4
	JZ	.L79
	XRL	r0,r0,r1
.L79:
	ANL	r3,r5,r4
	JZ	.L80
	ZXT.h	r0,r0
	JMP	lr
	.size	UpdateCRC16, .-UpdateCRC16
	.section .text$Cal_CRC16
	.align	1
	.export	Cal_CRC16
	.type	Cal_CRC16, @function
Cal_CRC16:
	PUSH	{r6, r7, r8}
	ADD	r7,r0,r1
	MOV	r5,#0
	CMP	r7,r0
	JLS	.L92
	MOV	r1,#255
	ADD	r1,r1,#1
	MOV	r3,#1
	LSL	r3,#16
	LD	r6,#4129
	LD	r4,#65535
	MOV	r8,r4
.L96:
	LD.b	r4,[r0++]
	SET	r4,#8
.L95:
	ADD	r5,r5,r5
	ADD	r4,r4,r4
	ANL	r2,r4,r1
	JZ	.L93
	ADD	r5,r5,#1
.L93:
	ANL	r2,r5,r3
	JZ	.L94
	XRL	r5,r5,r6
.L94:
	ANL	r2,r4,r3
	JZ	.L95
	ANL	r5,r8
	CMP	r0,r7
	JNZ	.L96
.L92:
	MOV	r4,#8
	MOV	r2,#1
	LSL	r2,#16
	LD	r1,#4129
.L98:
	ADD	r5,r5,r5
	ANL	r3,r5,r2
	JZ	.L97
	XRL	r5,r5,r1
.L97:
	SUB	r4,r4,#1
	JNZ	.L98
	ZXT.h	r0,r5
	MOV	r4,#8
	MOV	r2,#1
	LSL	r2,#16
	LD	r1,#4129
.L100:
	ADD	r0,r0,r0
	ANL	r3,r0,r2
	JZ	.L99
	XRL	r0,r0,r1
.L99:
	SUB	r4,r4,#1
	JNZ	.L100
	ZXT.h	r0,r0
	POP	{r6, r7, r8}
	JMP	lr
	.size	Cal_CRC16, .-Cal_CRC16
	.section .text$CalChecksum
	.align	1
	.export	CalChecksum
	.type	CalChecksum, @function
CalChecksum:
	ADD	r1,r0,r1
	CMP	r1,r0
	JLS	.L124
	MOV	r5,#0
.L123:
	LD.b	r4,[r0++]
	ADD	r5,r5,r4
	CMP	r0,r1
	JNZ	.L123
	ZXT.b	r0,r5
	JMP	lr
.L124:
	MOV	r0,#0
	JMP	lr
	.size	CalChecksum, .-CalChecksum
	.comm	test,1024
	.export	FlashDestination
	.section .data$FlashDestination
	.align	2
	.type	FlashDestination, @object
	.size	FlashDestination, 4
FlashDestination:
	.long	32768
	.comm	file_name,256
