	.file	"system_init.c"
	.section .text$SystemInit
	.align	1
	.export	SystemInit
	.type	SystemInit, @function
SystemInit:
	PUSH	{r6, r7, lr}
	MOV	r0,#1
	LD	r5,#OSC_INTHF_Software_Enable
	LJMP	r5
	LD	r7,#OSC_Get_INTHF_INT_Flag
.L2:
	LJMP	r7
	MOV	r6,r0
	CMP	r0,#1
	JNZ	.L2
	MOV	r0,#0
	LD	r5,#OSC_PLL_Input_Source_Config
	LJMP	r5
	MOV	r0,#30
	MOV	r1,#2
	MOV	r2,r1
	LD	r5,#OSC_PLL_Multiple_Value_Select
	LJMP	r5
	MOV	r0,#4
	LD	r5,#OSC_PLL_Start_Delay_Config
	LJMP	r5
	MOV	r0,r6
	LD	r5,#OSC_PLL_Software_Enable
	LJMP	r5
	LD	r5,#OSC_PLL_RST
	LJMP	r5
	LD	r7,#OSC_Get_PLL_INT_Flag
.L3:
	LJMP	r7
	MOV	r6,r0
	CMP	r0,#1
	JNZ	.L3
	MOV	r0,#0
	LD	r5,#OSC_SCK_Division_Config
	LJMP	r5
	MOV	r0,#4
	LD	r5,#OSC_SCK_Source_Config
	LJMP	r5
	MOV	r0,#0
	LD	r5,#OSC_HFCK_Division_Config
	LJMP	r5
	MOV	r0,#0
	LD	r5,#OSC_HFCK_Source_Config
	LJMP	r5
	MOV	r0,r6
	LD	r5,#OSC_HFCK_Enable
	LJMP	r5
	MOV	r4,#195
	LD	r5,#1075839232
	ST.w	[r5+#5],r4
	POP	{r6, r7, pc}
	.size	SystemInit, .-SystemInit
