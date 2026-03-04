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

typedef  void (*pFunction)(void); //定义void函数指针类型，
pFunction Jump_To_Application; //它可以接受任何类型函数的赋值
uint32_t JumpAddress;

uint32_t delay()
{
	volatile uint32_t i =0x2fffff;
	while( i--);
	return i;
}

uint8_t tab_133[PACKET_SIZE + PACKET_OVERHEAD] =  { 0 };

/**
  * 描述   主函数
  * 输入   无
  * 返回   无
  */
void main()
{
	int32_t sz =0;
	/*上电默认时钟为16M的128分频，如初始化RAM时间过长，系统时钟初始化可放在startup.c
	 * 的startup()函数初始化RAM之前*/
	//系统时钟,外设高频时钟配置
	SystemInit();
	//配置USART2引脚重映射，PB14_Tx，PB15-RX
	GPIO_USART();
	//全双工异步8bit 9600波特率  1位停止位 无奇偶校验
	USART_Async_config(USART2_SFR);
	USART2_SFR->CTLR |= 0x40000000; //使用串口接收字符串必须置1

	GPIO_Write_Mode_Bits(GPIOD_SFR , GPIO_PIN_MASK_6, GPIO_MODE_IN ); //按键设置为输入状态
	GPIO_Write_Mode_Bits(GPIOB_SFR , GPIO_PIN_MASK_8|GPIO_PIN_MASK_9|GPIO_PIN_MASK_10, GPIO_MODE_OUT );//LED灯配置为输出状态

	USART_Send(USART2_SFR , "Bootloader Initing\r\n" ,sizeof("Bootloader Initing\r\n"));

	while(1)
	{
/*下载APP程序，并将其写入指定的Flash区域*/
		if(GPIO_Read_Input_Data_Bit(GPIOD_SFR , GPIO_PIN_MASK_6))  //K2按键按下
		{
			sz= Ymodem_Receive(tab_133);//使用Ymodem协议接收APP程序，tab_133作为接收Buf

			if(sz >99)
				GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_8); //LED1点亮，表示APP程序完整接收并写入Flash
		}
/*引导APP程序执行*/
		if(*(volatile uint32_t*)0x8000 == 0x10020000 ) //判断APP空间的首个字内容是否为栈顶地址0x10020000，正确则说明APP程序已经写入
		{
		      SYS_VECTOFF = 0x8000 ; //设置向量表偏移值，即重映射向量表，这对中断服务函数正确执行至关重要
		      JumpAddress = *(volatile uint32_t*) (0x8000 + 4); //获取APP的startup()入口地址
		      Jump_To_Application = (pFunction) JumpAddress; //将startup()入口地址赋值给函数指针
		      Jump_To_Application(); //使用新的函数指针，转向执行APP的startup()函数，这将导致APP程序启动
		}
/*表示当前在执行Bootloader*/
		USART_Send(USART2_SFR , "it is bootloader\r\n" ,sizeof("it is bootloader\r\n")); //串口报告状态
		GPIO_Toggle_Output_Data_Config(GPIOB_SFR,GPIO_PIN_MASK_10); //LED3电平翻转，表示当前运行的是bootloader程序
		delay(); //延时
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
