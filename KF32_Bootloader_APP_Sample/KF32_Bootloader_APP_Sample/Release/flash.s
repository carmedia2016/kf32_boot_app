	.file	"flash.c"
	.section .text$FLASH_WriteCODE_ONE
	.align	1
	.export	FLASH_WriteCODE_ONE
	.type	FLASH_WriteCODE_ONE, @function
FLASH_WriteCODE_ONE:
	PUSH	{r6, r7, lr}
	MOV	r6,r0
	MOV	r7,r1
	MOV	r0,#0
	MOV	r1,r6
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	LD	r0,#flash_write
	MOV	r4,#21
	ST.w	[r0],r4
	MOV	r4,#0
	ST.w	[r0+#1],r4
	ST.w	[r0+#2],r6
	MOV	r4,#1
	ST.w	[r0+#3],r4
	ST.w	[r0+#4],r7
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	POP	{r6, r7, pc}
	.size	FLASH_WriteCODE_ONE, .-FLASH_WriteCODE_ONE
	.section .text$FLASH_HALFPAGE_WRITECODE_fun
	.align	1
	.export	FLASH_HALFPAGE_WRITECODE_fun
	.type	FLASH_HALFPAGE_WRITECODE_fun, @function
FLASH_HALFPAGE_WRITECODE_fun:
	PUSH	{r6, r7, r8, lr}
	MOV	r6,r0
	MOV	r7,r1
	MOV	r8,r2
	MOV	r0,#0
	MOV	r1,r6
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	LD	r0,#flash_write
	MOV	r4,#5
	ST.w	[r0],r4
	MOV	r4,#0
	ST.w	[r0+#1],r4
	ST.w	[r0+#2],r6
	MOV	r5,r8
	ST.w	[r0+#3],r5
	ST.w	[r0+#4],r7
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	POP	{r6, r7, r8, pc}
	.size	FLASH_HALFPAGE_WRITECODE_fun, .-FLASH_HALFPAGE_WRITECODE_fun
	.section .text$FLASH_PageWrite_fun
	.align	1
	.export	FLASH_PageWrite_fun
	.type	FLASH_PageWrite_fun, @function
FLASH_PageWrite_fun:
	PUSH	{r6, r7, r8, r9, r10, r11, lr}
	SUB	sp,#4
	MOV	r9,r0
	MOV	r6,r1
	ZXT.b	r7,r2
	MOV	r0,#0
	MOV	r1,r9
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	MOV	r5,#0
	ST.b	[sp],r5
	LD.b	r5,[sp]
	CMP	r7,r5
	JLS	.L16
	MOV	r5,r6
	LD	r2,#Flash_Buff1.5137
.L5:
	LD.b	r4,[sp]
	LD.w	r3,[r5++]
	LSL	r4,#2
	ST.w	[r2+r4],r3
	MOV	r6,r5
	LD.b	r4,[sp]
	ADD	r4,r4,#1
	ZXT.b	r4,r4
	ST.b	[sp],r4
	LD.b	r4,[sp]
	CMP	r7,r4
	JHI	.L5
.L4:
	LD	r1,#flash_write
	MOV	r8,r1
	MOV	r5,#5
	ST.w	[r1],r5
	MOV	r11,#0
	MOV	r4,r11
	ST.w	[r1+#1],r4
	MOV	r3,r9
	ST.w	[r1+#2],r3
	MOV	r5,#63
	ST.w	[r1+#3],r5
	ST.w	[r1+#4],r2
	MOV	r0,r1
	LD	r1,#FLASH_Program_Configuration_RAM
	MOV	r10,r1
	LJMP	r1
	ST.b	[sp],r11
	LD.b	r5,[sp]
	LD	r3,#Flash_Buff2.5138
	CMP	r7,r5
	JLS	.L8
.L7:
	LD.b	r5,[sp]
	LD.w	r4,[r6++]
	LSL	r5,#2
	ST.w	[r3+r5],r4
	LD.b	r5,[sp]
	ADD	r5,r5,#1
	ZXT.b	r5,r5
	ST.b	[sp],r5
	LD.b	r5,[sp]
	CMP	r7,r5
	JHI	.L7
.L8:
	MOV	r5,#5
	ST.w	[r8],r5
	MOV	r5,#0
	MOV	r2,r8
	ST.w	[r2+#1],r5
	MOV	r5,#1
	LSL	r5,#9
	ADD	r5,r9
	ST.w	[r2+#2],r5
	MOV	r5,#63
	ST.w	[r2+#3],r5
	ST.w	[r2+#4],r3
	LD	r0,#flash_write
	LJMP	r10
	ADD	sp,#4
	POP	{r6, r7, r8, r9, r10, r11, pc}
.L16:
	LD	r2,#Flash_Buff1.5137
	JMP	.L4
	.size	FLASH_PageWrite_fun, .-FLASH_PageWrite_fun
	.section .text$FLASH_READCODE_fun
	.align	1
	.export	FLASH_READCODE_fun
	.type	FLASH_READCODE_fun, @function
FLASH_READCODE_fun:
	PUSH	{r6, r7, r8, r9, lr}
	SUB	sp,#4
	MOV	r7,r2
	MOV	r5,#0
	ST.w	[sp],r5
	LD.w	r5,[sp]
	CMP	r2,r5
	JLS	.L17
	MOV	r6,r1
	SUB	r0,r0,r1
	MOV	r9,r0
	LD	r5,#Read_Flash_or_CFR_RAM
	MOV	r8,r5
.L19:
	MOV	r5,r9
	ADD	r0,r6,r5
	MOV	r1,#0
	LJMP	r8
	ST.w	[r6++],r0
	LD.w	r5,[sp]
	ADD	r5,r5,#1
	ST.w	[sp],r5
	LD.w	r5,[sp]
	CMP	r7,r5
	JHI	.L19
.L17:
	ADD	sp,#4
	POP	{r6, r7, r8, r9, pc}
	.size	FLASH_READCODE_fun, .-FLASH_READCODE_fun
	.section .text$FLASH_WriteCFG_ONE
	.align	1
	.export	FLASH_WriteCFG_ONE
	.type	FLASH_WriteCFG_ONE, @function
FLASH_WriteCFG_ONE:
	PUSH	{r6, r7, lr}
	MOV	r6,r0
	MOV	r7,r1
	MOV	r0,#1
	MOV	r1,r6
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	LD	r0,#flash_write
	MOV	r4,#21
	ST.w	[r0],r4
	MOV	r4,#1
	ST.w	[r0+#1],r4
	ST.w	[r0+#2],r6
	ST.w	[r0+#3],r4
	ST.w	[r0+#4],r7
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	POP	{r6, r7, pc}
	.size	FLASH_WriteCFG_ONE, .-FLASH_WriteCFG_ONE
	.section .text$FLASH_HALFPAGE_WRITECFG_fun
	.align	1
	.export	FLASH_HALFPAGE_WRITECFG_fun
	.type	FLASH_HALFPAGE_WRITECFG_fun, @function
FLASH_HALFPAGE_WRITECFG_fun:
	PUSH	{r6, r7, r8, lr}
	MOV	r6,r0
	MOV	r7,r1
	MOV	r8,r2
	MOV	r0,#1
	MOV	r1,r6
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	LD	r0,#flash_write
	MOV	r4,#5
	ST.w	[r0],r4
	MOV	r4,#1
	ST.w	[r0+#1],r4
	ST.w	[r0+#2],r6
	MOV	r5,r8
	ST.w	[r0+#3],r5
	ST.w	[r0+#4],r7
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	POP	{r6, r7, r8, pc}
	.size	FLASH_HALFPAGE_WRITECFG_fun, .-FLASH_HALFPAGE_WRITECFG_fun
	.section .text$FLASH_PageWrite_CFG_fun
	.align	1
	.export	FLASH_PageWrite_CFG_fun
	.type	FLASH_PageWrite_CFG_fun, @function
FLASH_PageWrite_CFG_fun:
	PUSH	{r6, r7, r8, r9, r10, lr}
	SUB	sp,#4
	MOV	r9,r0
	MOV	r6,r1
	ZXT.b	r7,r2
	MOV	r0,#1
	MOV	r1,r9
	LD	r5,#FLASH_Wipe_Configuration_RAM
	LJMP	r5
	MOV	r5,#0
	ST.b	[sp],r5
	LD.b	r5,[sp]
	CMP	r7,r5
	JLS	.L36
	MOV	r5,r6
	LD	r2,#Flash_Buff1.5169
.L26:
	LD.b	r4,[sp]
	LD.w	r3,[r5++]
	LSL	r4,#2
	ST.w	[r2+r4],r3
	MOV	r6,r5
	LD.b	r4,[sp]
	ADD	r4,r4,#1
	ZXT.b	r4,r4
	ST.b	[sp],r4
	LD.b	r4,[sp]
	CMP	r7,r4
	JHI	.L26
.L25:
	LD	r1,#flash_write
	MOV	r8,r1
	MOV	r5,#5
	ST.w	[r1],r5
	MOV	r5,#1
	ST.w	[r1+#1],r5
	MOV	r3,r9
	ST.w	[r1+#2],r3
	MOV	r5,#63
	ST.w	[r1+#3],r5
	ST.w	[r1+#4],r2
	MOV	r0,r1
	LD	r1,#FLASH_Program_Configuration_RAM
	MOV	r10,r1
	LJMP	r1
	MOV	r5,#0
	ST.b	[sp],r5
	LD.b	r5,[sp]
	LD	r3,#Flash_Buff2.5170
	CMP	r7,r5
	JLS	.L29
.L28:
	LD.b	r5,[sp]
	LD.w	r4,[r6++]
	LSL	r5,#2
	ST.w	[r3+r5],r4
	LD.b	r5,[sp]
	ADD	r5,r5,#1
	ZXT.b	r5,r5
	ST.b	[sp],r5
	LD.b	r5,[sp]
	CMP	r7,r5
	JHI	.L28
.L29:
	MOV	r5,#5
	ST.w	[r8],r5
	MOV	r5,#1
	MOV	r2,r8
	ST.w	[r2+#1],r5
	MOV	r5,#1
	LSL	r5,#9
	ADD	r5,r9
	ST.w	[r2+#2],r5
	MOV	r5,#63
	ST.w	[r2+#3],r5
	ST.w	[r2+#4],r3
	LD	r0,#flash_write
	LJMP	r10
	ADD	sp,#4
	POP	{r6, r7, r8, r9, r10, pc}
.L36:
	LD	r2,#Flash_Buff1.5169
	JMP	.L25
	.size	FLASH_PageWrite_CFG_fun, .-FLASH_PageWrite_CFG_fun
	.section .text$FLASH_WriteByte
	.align	1
	.export	FLASH_WriteByte
	.type	FLASH_WriteByte, @function
FLASH_WriteByte:
	PUSH	lr
	SUB	sp,#8
	ZXT.b	r1,r1
	ST.w	[sp],r1
	MOV	r4,#0
	ST.w	[sp+#1],r4
	LD	r5,#flash_write
	MOV	r3,#21
	ST.w	[r5],r3
	ST.w	[r5+#1],r4
	ST.w	[r5+#2],r0
	MOV	r4,#1
	ST.w	[r5+#3],r4
	MOV	r4,sp
	ST.w	[r5+#4],r4
	MOV	r0,r5
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	ADD	sp,#8
	POP	lr
	JMP	lr
	.size	FLASH_WriteByte, .-FLASH_WriteByte
	.section .text$FLASH_WriteHalfWord
	.align	1
	.export	FLASH_WriteHalfWord
	.type	FLASH_WriteHalfWord, @function
FLASH_WriteHalfWord:
	PUSH	lr
	SUB	sp,#8
	ZXT.h	r1,r1
	ST.w	[sp],r1
	MOV	r4,#0
	ST.w	[sp+#1],r4
	LD	r5,#flash_write
	MOV	r3,#21
	ST.w	[r5],r3
	ST.w	[r5+#1],r4
	ST.w	[r5+#2],r0
	MOV	r4,#1
	ST.w	[r5+#3],r4
	MOV	r4,sp
	ST.w	[r5+#4],r4
	MOV	r0,r5
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	ADD	sp,#8
	POP	lr
	JMP	lr
	.size	FLASH_WriteHalfWord, .-FLASH_WriteHalfWord
	.section .text$FLASH_WriteWord
	.align	1
	.export	FLASH_WriteWord
	.type	FLASH_WriteWord, @function
FLASH_WriteWord:
	PUSH	lr
	SUB	sp,#8
	ST.w	[sp],r1
	MOV	r4,#0
	ST.w	[sp+#1],r4
	LD	r5,#flash_write
	MOV	r3,#21
	ST.w	[r5],r3
	ST.w	[r5+#1],r4
	ST.w	[r5+#2],r0
	MOV	r4,#1
	ST.w	[r5+#3],r4
	MOV	r4,sp
	ST.w	[r5+#4],r4
	MOV	r0,r5
	LD	r5,#FLASH_Program_Configuration_RAM
	LJMP	r5
	ADD	sp,#8
	POP	lr
	JMP	lr
	.size	FLASH_WriteWord, .-FLASH_WriteWord
	.section .text$FLASH_WriteNByte
	.align	1
	.export	FLASH_WriteNByte
	.type	FLASH_WriteNByte, @function
FLASH_WriteNByte:
	PUSH	{r6, r7, r8, r9, lr}
	MOV	r7,r0
	MOV	r6,r1
	CMP	r2,#0
	JZ	.L40
	ADD	r2,r2,r1
	MOV	r9,r2
	LD	r5,#FLASH_WriteByte
	MOV	r8,r5
.L42:
	MOV	r0,r7
	LD.b	r1,[r6++]
	LJMP	r8
	ADD	r7,#8
	CMP	r6,r9
	JNZ	.L42
.L40:
	POP	{r6, r7, r8, r9, pc}
	.size	FLASH_WriteNByte, .-FLASH_WriteNByte
	.section .text$FLASH_ReadByte
	.align	1
	.export	FLASH_ReadByte
	.type	FLASH_ReadByte, @function
FLASH_ReadByte:
	PUSH	{r6, lr}
	MOV	r6,r1
	MOV	r1,#0
	LD	r5,#Read_Flash_or_CFR_RAM
	LJMP	r5
	ST.b	[r6],r0
	POP	{r6, pc}
	.size	FLASH_ReadByte, .-FLASH_ReadByte
	.section .text$FLASH_ReadHalWord
	.align	1
	.export	FLASH_ReadHalWord
	.type	FLASH_ReadHalWord, @function
FLASH_ReadHalWord:
	PUSH	{r6, lr}
	MOV	r6,r1
	MOV	r1,#0
	LD	r5,#Read_Flash_or_CFR_RAM
	LJMP	r5
	ST.h	[r6],r0
	POP	{r6, pc}
	.size	FLASH_ReadHalWord, .-FLASH_ReadHalWord
	.section .text$FLASH_ReadWord
	.align	1
	.export	FLASH_ReadWord
	.type	FLASH_ReadWord, @function
FLASH_ReadWord:
	PUSH	{r6, lr}
	MOV	r6,r1
	MOV	r1,#0
	LD	r5,#Read_Flash_or_CFR_RAM
	LJMP	r5
	ST.w	[r6],r0
	POP	{r6, pc}
	.size	FLASH_ReadWord, .-FLASH_ReadWord
	.section .text$FLASH_ReadNByte
	.align	1
	.export	FLASH_ReadNByte
	.type	FLASH_ReadNByte, @function
FLASH_ReadNByte:
	PUSH	{r6, r7, r8, r9, lr}
	MOV	r7,r0
	MOV	r6,r1
	CMP	r2,#0
	JZ	.L48
	ADD	r2,r2,r1
	MOV	r9,r2
	LD	r5,#Read_Flash_or_CFR_RAM
	MOV	r8,r5
.L50:
	MOV	r0,r7
	MOV	r1,#0
	LJMP	r8
	ST.b	[r6++],r0
	ADD	r7,#8
	CMP	r6,r9
	JNZ	.L50
.L48:
	POP	{r6, r7, r8, r9, pc}
	.size	FLASH_ReadNByte, .-FLASH_ReadNByte
	.comm	flash_write,20
	.section .data$Flash_Buff1.5137
	.align	2
	.type	Flash_Buff1.5137, @object
	.size	Flash_Buff1.5137, 512
Flash_Buff1.5137:
	.fill 512, 1
	.section .data$Flash_Buff2.5138
	.align	2
	.type	Flash_Buff2.5138, @object
	.size	Flash_Buff2.5138, 512
Flash_Buff2.5138:
	.fill 512, 1
	.section .data$Flash_Buff1.5169
	.align	2
	.type	Flash_Buff1.5169, @object
	.size	Flash_Buff1.5169, 512
Flash_Buff1.5169:
	.fill 512, 1
	.section .data$Flash_Buff2.5170
	.align	2
	.type	Flash_Buff2.5170, @object
	.size	Flash_Buff2.5170, 512
Flash_Buff2.5170:
	.fill 512, 1
