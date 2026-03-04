	.file	"kf_it.c"
	.section .text$_NMI_exception
	.align	1
	.export	_NMI_exception
	.type	_NMI_exception, @function
_NMI_exception:
	CLR PSW,#29
	JMP	lr
	.size	_NMI_exception, .-_NMI_exception
	.section .text$_HardFault_exception
	.align	1
	.export	_HardFault_exception
	.type	_HardFault_exception, @function
_HardFault_exception:
	CLR PSW,#29
	JMP	lr
	.size	_HardFault_exception, .-_HardFault_exception
	.section .text$_StackFault_exception
	.align	1
	.export	_StackFault_exception
	.type	_StackFault_exception, @function
_StackFault_exception:
	CLR PSW,#29
	JMP	lr
	.size	_StackFault_exception, .-_StackFault_exception
	.section .text$_SVC_exception
	.align	1
	.export	_SVC_exception
	.type	_SVC_exception, @function
_SVC_exception:
	CLR PSW,#29
	JMP	lr
	.size	_SVC_exception, .-_SVC_exception
	.section .text$_SoftSV_exception
	.align	1
	.export	_SoftSV_exception
	.type	_SoftSV_exception, @function
_SoftSV_exception:
	CLR PSW,#29
	JMP	lr
	.size	_SoftSV_exception, .-_SoftSV_exception
	.section .text$_SysTick_exception
	.align	1
	.export	_SysTick_exception
	.type	_SysTick_exception, @function
_SysTick_exception:
	CLR PSW,#29
	JMP	lr
	.size	_SysTick_exception, .-_SysTick_exception
	.section .text$_USART2_exception
	.align	1
	.export	_USART2_exception
	.type	_USART2_exception, @function
_USART2_exception:
	PUSH	{r6, lr}
	PUSH	r5
	LD	r6,#1073744512
	MOV	r0,r6
	LD	r5,#USART_Get_Receive_BUFR_Ready_Flag
	LJMP	r5
	CMP	r0,#0
	JZ	.L7
	LD.w	r5,[r6+#3]
	ZXT.b	r5,r5
	CMP	r5,#99
	JZ	.L14
	MOV	r4,#0
	LD	r5,#jk
	ST.b	[r5],r4
.L7:
	CLR PSW,#29
	POP	r5
	POP	{r6, pc}
.L14:
	MOV	r4,#4
	LD	r5,#jk
	ST.b	[r5],r4
	CLR PSW,#29
	POP	r5
	POP	{r6, pc}
	.size	_USART2_exception, .-_USART2_exception
