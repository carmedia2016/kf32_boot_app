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
