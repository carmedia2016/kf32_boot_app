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
	LD.w	r0,[sp]
	ADD	sp,#4
	JMP	lr
	.size	delay, .-delay
	.section	.text$main$sdata
	//;function content ----------------------
	.align	2
.LC0:
	.string	"Bootloader Initing\r\n"
	.align	2
.LC1:
	.string	"it is bootloader\r\n"
	.section .text.startup.main
	.align	1
	.export	main
	.type	main, @function
main:
	PUSH	{r6, r7, r8, r9, r10, r11, r12, lr}
	SUB	sp,#4
	LD	r5,#SystemInit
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
	LD	r0,#1342177472
	MOV	r1,#64
	MOV	r2,#0
	LD	r7,#GPIO_Write_Mode_Bits
	LJMP	r7
	LD	r0,#1342177344
	LD	r1,#1792
	MOV	r2,#1
	LJMP	r7
	MOV	r0,r6
	LD	r1,#.LC0
	MOV	r2,#21
	LD	r3,#USART_Send
	MOV	r8,r3
	LJMP	r3
	LD	r4,#GPIO_Read_Input_Data_Bit
	MOV	r11,r4
	LD	r5,#Ymodem_Receive
	MOV	r12,r5
	LD	r7,#GPIO_Toggle_Output_Data_Config
	MOV	r6,#1
	LSL	r6,#15
	LD	r3,#268566528
	MOV	r10,r3
	LD	r4,#3145727
	MOV	r9,r4
	LD	r0,#1342177472
	MOV	r1,#64
	LJMP	r11
	CMP	r0,#0
	JNZ	.L13
.L7:
	LD.w	r5,[r6]
	CMP	r5,r10
	JZ	.L14
.L9:
	LD	r0,#1073744512
	LD	r1,#.LC1
	MOV	r2,#19
	LJMP	r8
	LD	r0,#1342177344
	MOV	r1,#1
	LSL	r1,#10
	LJMP	r7
	ST.w	[sp],r9
.L10:
	LD.w	r5,[sp]
	SUB	r4,r5,#1
	ST.w	[sp],r4
	CMP	r5,#0
	JNZ	.L10
	LD.w	r5,[sp]
	LD	r0,#1342177472
	MOV	r1,#64
	LJMP	r11
	CMP	r0,#0
	JZ	.L7
.L13:
	LD	r0,#tab_133
	LJMP	r12
	CMP	r0,#99
	JLE	.L7
	LD	r0,#1342177344
	MOV	r1,#255
	ADD	r1,r1,#1
	LJMP	r7
	LD.w	r5,[r6]
	CMP	r5,r10
	JNZ	.L9
.L14:
	LD	r5,#1075839152
	ST.w	[r5+#3],r6
	LD	r3,#32772
	LD.w	r5,[r3]
	LD	r4,#JumpAddress
	ST.w	[r4],r5
	LD	r3,#Jump_To_Application
	ST.w	[r3],r5
	LJMP	r5
	JMP	.L9
	.size	main, .-main
	.section .text$check_failed
	.align	1
	.export	check_failed
	.type	check_failed, @function
check_failed:
.L16:
	JMP	.L16
	.size	check_failed, .-check_failed
	.export	tab_133
	.section .data$tab_133
	.align	2
	.type	tab_133, @object
	.size	tab_133, 133
tab_133:
	.fill 133, 1
	.comm	JumpAddress,4
	.comm	Jump_To_Application,4
