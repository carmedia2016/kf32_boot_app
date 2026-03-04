	.file	"USART_user.c"
	.section .text$GPIO_USART
	.align	1
	.export	GPIO_USART
	.type	GPIO_USART, @function
GPIO_USART:
	PUSH	{r6, r7, r8, r9, lr}
	LD	r6,#1342177344
	MOV	r8,#1
	LSL	r8,#14
	MOV	r0,r6
	MOV	r1,r8
	MOV	r2,#2
	LD	r5,#GPIO_Write_Mode_Bits
	MOV	r9,r5
	LJMP	r5
	MOV	r7,#1
	LSL	r7,#15
	MOV	r0,r6
	MOV	r1,r7
	MOV	r2,#2
	LJMP	r9
	MOV	r0,r6
	MOV	r1,#14
	MOV	r2,#5
	LD	r5,#GPIO_Pin_RMP_Config
	MOV	r9,r5
	LJMP	r5
	MOV	r0,r6
	MOV	r1,#15
	MOV	r2,#5
	LJMP	r9
	MOV	r0,r6
	MOV	r1,r7
	MOV	r2,#1
	LD	r7,#GPIO_Pin_Lock_Config
	LJMP	r7
	MOV	r0,r6
	MOV	r1,r8
	MOV	r2,#1
	LJMP	r7
	POP	{r6, r7, r8, r9, pc}
	.size	GPIO_USART, .-GPIO_USART
	.section .text$USART_Send
	.align	1
	.export	USART_Send
	.type	USART_Send, @function
USART_Send:
	PUSH	{r6, r7, r8, r9, r10, lr}
	MOV	r6,r0
	CMP	r2,#0
	JZ	.L2
	MOV	r8,r1
	ADD	r2,r2,r1
	MOV	r10,r2
	LD	r5,#USART_SendData
	MOV	r9,r5
	LD	r7,#USART_Get_Transmitter_Empty_Flag
.L5:
	MOV	r0,r6
	LD.b	r1,[r8++]
	LJMP	r9
.L4:
	MOV	r0,r6
	LJMP	r7
	CMP	r0,#0
	JZ	.L4
	CMP	r8,r10
	JNZ	.L5
.L2:
	POP	{r6, r7, r8, r9, r10, pc}
	.size	USART_Send, .-USART_Send
	.section .text$USART_Async_config
	.align	1
	.export	USART_Async_config
	.type	USART_Async_config, @function
USART_Async_config:
	PUSH	{r6, lr}
	SUB	sp,#52
	MOV	r6,r0
	MOV	r0,sp
	LD	r5,#USART_Struct_Init
	LJMP	r5
	MOV	r5,#0
	ST.w	[sp],r5
	LD	r4,#98304
	ST.w	[sp+#2],r4
	ST.w	[sp+#3],r5
	ST.w	[sp+#4],r5
	MOV	r4,#2
	ST.h	[sp+#22],r4
	MOV	r4,#104
	ST.h	[sp+#23],r4
	ST.h	[sp+#24],r5
	ST.h	[sp+#25],r5
	MOV	r0,r6
	LD	r5,#USART_Reset
	LJMP	r5
	MOV	r0,r6
	MOV	r1,sp
	LD	r5,#USART_Configuration
	LJMP	r5
	MOV	r0,r6
	LD	r5,#USART_Clear_Transmit_BUFR_INT_Flag
	LJMP	r5
	MOV	r0,r6
	MOV	r1,#1
	LD	r5,#USART_Cmd
	LJMP	r5
	ADD	sp,#52
	POP	{r6, pc}
	.size	USART_Async_config, .-USART_Async_config
	.section .text$USART_Sync_config
	.align	1
	.export	USART_Sync_config
	.type	USART_Sync_config, @function
USART_Sync_config:
	PUSH	{r6, lr}
	SUB	sp,#52
	MOV	r6,r0
	MOV	r0,sp
	LD	r5,#USART_Struct_Init
	LJMP	r5
	LD	r5,#1073758208
	ST.w	[sp],r5
	MOV	r5,#255
	ADD	r5,r5,#1
	ST.w	[sp+#1],r5
	MOV	r5,#1
	LSL	r5,#15
	ST.w	[sp+#2],r5
	MOV	r5,#1
	LSL	r5,#21
	ST.w	[sp+#3],r5
	MOV	r5,#0
	ST.w	[sp+#6],r5
	MOV	r4,#2
	ST.h	[sp+#22],r4
	MOV	r4,#104
	ST.h	[sp+#23],r4
	ST.h	[sp+#24],r5
	ST.h	[sp+#25],r5
	MOV	r0,r6
	LD	r5,#USART_Reset
	LJMP	r5
	MOV	r0,r6
	MOV	r1,sp
	LD	r5,#USART_Configuration
	LJMP	r5
	MOV	r0,r6
	LD	r5,#USART_Clear_Transmit_BUFR_INT_Flag
	LJMP	r5
	MOV	r0,r6
	MOV	r1,#1
	LD	r5,#USART_Cmd
	LJMP	r5
	ADD	sp,#52
	POP	{r6, pc}
	.size	USART_Sync_config, .-USART_Sync_config
	.section .text$USART_ReceiveInt_config
	.align	1
	.export	USART_ReceiveInt_config
	.type	USART_ReceiveInt_config, @function
USART_ReceiveInt_config:
	PUSH	{r6, lr}
	MOV	r6,r1
	MOV	r1,#1
	LD	r5,#USART_RDR_INT_Enable
	LJMP	r5
	MOV	r0,r6
	MOV	r1,#1
	LD	r5,#INT_Interrupt_Enable
	LJMP	r5
	MOV	r0,#1
	LD	r5,#INT_All_Enable
	LJMP	r5
	POP	{r6, pc}
	.size	USART_ReceiveInt_config, .-USART_ReceiveInt_config
