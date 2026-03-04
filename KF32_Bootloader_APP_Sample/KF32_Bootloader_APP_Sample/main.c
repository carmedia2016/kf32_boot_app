/**
  ******************************************************************************
  * 文件名  main.c
  * 作  者  ChipON_AE/FAE_Group
  * 版  本  V2.3
  * 日  期  2019-11-16
  * 描  述  该文件提供了基于外设库的最小代码
  *
  *********************************************************************
  */
#include "system_init.h"

unsigned char jk =0, wh = 101;

void delay()
{
	volatile uint32_t i =0x2fffff;
	while( i--);
}

/**
  * 描述  GPIOx 输出初始化配置。
  * 输入 : GPIOx: 指向GPIO内存结构的指针，取值为GPIOA_SFR~GPIOH_SFR。
  *       GpioPin: 端口引脚掩码，取值为GPIO_PIN_MASK_0~GPIO_PIN_MASK_15中的一个或多个组合。
  * 返回  无。
  */
void GPIOInit_Output_Config(GPIO_SFRmap* GPIOx,uint16_t GpioPin)
{
	/*初始化复位GPIOx外设，使能GPIOx外设时钟*/
	GPIO_Reset(GPIOx);

	/* 配置 Pxy作为输出模式参数 */
	GPIO_InitTypeDef GPIO_InitStructure;
	GPIO_Struct_Init(&GPIO_InitStructure);
	GPIO_InitStructure.m_Pin = GpioPin;
	GPIO_InitStructure.m_Speed = GPIO_LOW_SPEED;          //初始化 GPIO输出速度
	GPIO_InitStructure.m_Mode = GPIO_MODE_OUT;            //初始化 GPIO方向为输出
	GPIO_InitStructure.m_PullUp = GPIO_NOPULL;            //初始化 GPIO是否上拉
	GPIO_InitStructure.m_PullDown = GPIO_NOPULL;          //初始化 GPIO是否下拉
	GPIO_Configuration(GPIOx,&GPIO_InitStructure);

	GPIO_Set_Output_Data_Bits(GPIOx,GpioPin,Bit_RESET);	  //先设置为低电平
}

/**
  * 描述   主函数
  * 输入   无
  * 返回   无
  */
void main()
{
	/*上电默认时钟为16M的128分频，如初始化RAM时间过长，系统时钟初始化可放在startup.c
	 * 的startup()函数初始化RAM之前*/
	//系统时钟,外设高频时钟配置
	SystemInit();

	GPIOInit_Output_Config(GPIOB_SFR,GPIO_PIN_MASK_8|GPIO_PIN_MASK_9|GPIO_PIN_MASK_10);

	GPIO_USART();	//配置USART2引脚重映射，PB14_Tx，PB15-RX
	USART_Async_config(USART2_SFR);//全双工异步8bit 9600波特率 1位停止位 无奇偶校验
	USART2_SFR->CTLR |= 0x40000000; //连续接收字符必须置1
	USART_ReceiveInt_config(USART2_SFR,INT_USART2);//串口接收中断使能

	while(1)
	{
		GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_8); //PB10翻转,LED2熄灭或点亮
		GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_9); //PB10翻转,LED2熄灭或点亮
		GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_10); //PB10翻转,LED2熄灭或点亮
		delay();

		USART_Send(USART2_SFR , "APP is running\r\n" ,sizeof("APP is running\r\n"));

		if((wh == 101)&&(jk == 4))
		{
			jk =0;
			USART_Send(USART2_SFR , "Interrup is ok\r\n" ,sizeof("Interrup is ok\r\n"));
		}
	}		
}

/**
  * 描述   报告校验发生错误的文件和行
  * 输入   file: 指向文件名称的指针
  *      line： 校验错误的行
  * 返回  无。
  */
void check_failed(uint8_t* file, uint32_t line)
{
	  /* 用户可以添加自己的代码实现报告文件名和行号,
	             例如: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */

	  while(1)
	  {
		  ;
	  }
};
