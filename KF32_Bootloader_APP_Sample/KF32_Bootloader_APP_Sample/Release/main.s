	.file	"main.c"
	.section .text$delay
	.align	1
	.export	delay
	.type	delay, @function
delay:
	SUB	sp,#4
	LD	r5,#3145727
	ST.w	[sp],r5
.L2:
	LD.w	r5,[sp]
	SUB	r4,r5,#1
	ST.w	[sp],r4
	CMP	r5,#0
	JNZ	.L2
	ADD	sp,#4
	JMP	lr
	.size	delay, .-delay
	.section .text$GPIOInit_Output_Config
	.align	1
	.export	GPIOInit_Output_Config
	.type	GPIOInit_Output_Config, @function
GPIOInit_Output_Config:
	PUSH	{r6, r7, r8, lr}
	SUB	sp,#24
	MOV	r8,r0
	ZXT.h	r7,r1
	LD	r5,#GPIO_Reset
	LJMP	r5
	MOV	r0,sp
	LD	r5,#GPIO_Struct_Init
	LJMP	r5
	ST.w	[sp],r7
	MOV	r6,#0
	ST.w	[sp+#2],r6
	MOV	r5,#1
	ST.w	[sp+#1],r5
	ST.w	[sp+#4],r6
	ST.w	[sp+#5],r6
	MOV	r0,r8
	MOV	r1,sp
	LD	r5,#GPIO_Configuration
	LJMP	r5
	MOV	r0,r8
	MOV	r1,r7
	MOV	r2,r6
	LD	r5,#GPIO_Set_Output_Data_Bits
	LJMP	r5
	ADD	sp,#24
	POP	{r6, r7, r8, pc}
	.size	GPIOInit_Output_Config, .-GPIOInit_Output_Config
	.section	.text$main$sdata
	//;function content ----------------------
	.align	2
.LC0:
	.string	"APP is running\r\n"
	.align	2
.LC1:
	.string	"Interrup is ok\r\n"
	.section .text.startup.main
	.align	1
	.export	main
	.type	main, @function
main:
	PUSH	{r6, r7, r8, r9, r10, r11, r12, lr}
	SUB	sp,#4
	LD	r5,#SystemInit
	LJMP	r5
	LD	r0,#1342177344
	LD	r1,#1792
	LD	r5,#GPIOInit_Output_Config
	LJMP	r5
	LD	r5,#GPIO_USART
	LJMP	r5
	LD	r6,#1073744512
	MOV	r0,r6
	LD	r5,#USART_Async_config
	LJMP	r5
	LD.w	r5,[r6]
	SET	r5,#30
	ST.w	[r6],r5
	MOV	r0,r6
	MOV	r1,#64
	LD	r5,#USART_ReceiveInt_config
	LJMP	r5
	LD	r7,#GPIO_Toggle_Output_Data_Config
	LD	r5,#USART_Send
	MOV	r8,r5
	LD	r5,#wh
	MOV	r10,r5
	LD	r5,#jk
	MOV	r11,r5
	LD	r5,#3145727
	MOV	r9,r5
	MOV	r12,r8
.L13:
	LD	r0,#1342177344
	MOV	r1,#255
	ADD	r1,r1,#1
	LJMP	r7
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#9
	LJMP	r7
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#10
	LJMP	r7
	ST.w	[sp],r9
.L8:
	LD.w	r6,[sp]
	SUB	r5,r6,#1
	ST.w	[sp],r5
	CMP	r6,#0
	JNZ	.L8
	LD	r0,#1073744512
	LD	r1,#.LC0
	MOV	r2,#17
	LJMP	r8
	LD.b	r5,[r10]
	CMP	r5,#101
	JNZ	.L13
	LD.b	r5,[r11]
	CMP	r5,#4
	JNZ	.L13
	LD	r5,#jk
	ST.b	[r5],r6
	LD	r0,#1073744512
	LD	r1,#.LC1
	MOV	r2,#17
	LJMP	r12
	JMP	.L13
	.size	main, .-main
	.section .text$check_failed
	.align	1
	.export	check_failed
	.type	check_failed, @function
check_failed:
.L15:
	JMP	.L15
	.size	check_failed, .-check_failed
	.export	wh
	.section .data$wh
	.type	wh, @object
	.size	wh, 1
wh:
	.byte	101
	.export	jk
	.section .data$jk
	.type	jk, @object
	.size	jk, 1
jk:
	.fill 1, 1
