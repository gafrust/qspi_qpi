/* add user code begin Header */
/**
  **************************************************************************
  * @file     main.c
  * @brief    main program
  **************************************************************************
  *
  * Copyright (c) 2025, Artery Technology, All rights reserved.
  * SPDX-License-Identifier: BSD-3-Clause
  *
  **************************************************************************
  */
/* add user code end Header */

/* Includes ------------------------------------------------------------------*/
#include "at32f402_405_wk_config.h"
#include "wk_qspi.h"
#include "wk_dma.h"
#include "wk_system.h"
uint32_t qspi_rx_buffer[DMA1_CHANNEL1_BUFFER_SIZE];



/* private includes ----------------------------------------------------------*/
/* add user code begin private includes */

/* add user code end private includes */

/* private typedef -----------------------------------------------------------*/
/* add user code begin private typedef */

/* add user code end private typedef */

/* private define ------------------------------------------------------------*/
/* add user code begin private define */

/* add user code end private define */

/* private macro -------------------------------------------------------------*/
/* add user code begin private macro */

/* add user code end private macro */

/* private variables ---------------------------------------------------------*/
/* add user code begin private variables */

/* add user code end private variables */

/* private function prototypes --------------------------------------------*/
/* add user code begin function prototypes */

/* add user code end function prototypes */

/* private user code ---------------------------------------------------------*/
/* add user code begin 0 */

/* add user code end 0 */

/**
  * @brief main function.
  * @param  none
  * @retval none
  */
int main(void)
{
	
	 /* add user code begin 1 */
  qspi_cmd_type qspi_cmd_struct;
  volatile uint32_t stop_here = 0;
  volatile uint32_t last_word;
  volatile uint32_t first_word;
  volatile uint32_t mid_word;
	volatile uint32_t dma_remaining;
	//uint32_t i;
  /* add user code end 1 */
	
	
	
  /* add user code begin 1 */
//	qspi_cmd_type qspi_cmd_struct;

  /* add user code end 1 */

  /* system clock config. */
  wk_system_clock_config();

  /* config periph clock. */
  wk_periph_clock_config();

  /* nvic config. */
  wk_nvic_config();

  /* timebase config for
     void wk_delay_us(uint32_t delay);
     void wk_delay_ms(uint32_t delay); */
  wk_timebase_init();

  /* init qspi1 function. */
  wk_qspi1_init();

  /* init dma1 channel1 */
  wk_dma1_channel1_init();
  /* config dma channel transfer parameter */
  /* user need to modify define values DMAx_CHANNELy_XXX_BASE_ADDR 
     and DMAx_CHANNELy_BUFFER_SIZE in at32xxx_wk_config.h */
  wk_dma_channel_config(DMA1_CHANNEL1, 
                        (uint32_t)&QSPI1->dt, 
                        DMA1_CHANNEL1_MEMORY_BASE_ADDR, 
                        DMA1_CHANNEL1_BUFFER_SIZE);
  dma_channel_enable(DMA1_CHANNEL1, TRUE);

  /* add user code begin 2 */
	
	

  qspi_cmd_struct.pe_mode_enable = FALSE;          // PE rezhim ne vklyuchaem
  qspi_cmd_struct.pe_mode_operate_code = 0;
  qspi_cmd_struct.instruction_code = 0xAA;  //0x03;         // primer: komanda chteniya, zamenite na vashu komandu PLIS
  qspi_cmd_struct.instruction_length = QSPI_CMD_INSLEN_1_BYTE;
  qspi_cmd_struct.address_code = 0x000000;         // adres, esli PLIS ne trebuet adres, ustanovite 0
  qspi_cmd_struct.address_length = QSPI_CMD_ADRLEN_3_BYTE;  // 4 baita  adresnoy fazy
  qspi_cmd_struct.data_counter = DMA1_CHANNEL1_BUFFER_SIZE * 4; // kolichestvo bayt dlya chteniya
  qspi_cmd_struct.second_dummy_cycle_num = 0;      // dummy tsikly, ustanovite po trebovaniyu PLIS
  qspi_cmd_struct.operation_mode = QSPI_OPERATE_MODE_444; // ili 144/444 i t.d.
  qspi_cmd_struct.read_status_config = QSPI_RSTSC_HW_AUTO;
  qspi_cmd_struct.read_status_enable = FALSE;
  qspi_cmd_struct.write_data_enable = FALSE;       // eto operatsiya chteniya

  qspi_cmd_operation_kick(QSPI1, &qspi_cmd_struct);
//	
//	


///* ???? ?????????? DMA, ? ?? ?????? QSPI */
//while (dma_flag_get(DMA1_FDT1_FLAG) == RESET) { }

while (qspi_flag_get(QSPI1, QSPI_CMDSTS_FLAG) == RESET) { }

	 first_word = qspi_rx_buffer[0];
   mid_word   = qspi_rx_buffer[DMA1_CHANNEL1_BUFFER_SIZE / 2];
   last_word  = qspi_rx_buffer[DMA1_CHANNEL1_BUFFER_SIZE - 1];
qspi_flag_clear(QSPI1, QSPI_CMDSTS_FLAG);

qspi_dma_enable(QSPI1, FALSE);

__NOP();   // <-- ???? ?????? ????? ???????? (Breakpoint)

/* add user code begin 2 */


   /* ????? ???????? ????? ????????? ????? ???????? */
//   for (i = 0; i < DMA1_CHANNEL1_BUFFER_SIZE; i++)
//   {
//    qspi_rx_buffer[i] = 0xDEADBEEF;
//   }

  

//  qspi_cmd_struct.pe_mode_enable = FALSE;
//  qspi_cmd_struct.pe_mode_operate_code = 0;
//  qspi_cmd_struct.instruction_code = 0xAA;
//  qspi_cmd_struct.instruction_length = QSPI_CMD_INSLEN_1_BYTE;
//  qspi_cmd_struct.address_code = 0x000000;
//  qspi_cmd_struct.address_length = QSPI_CMD_ADRLEN_3_BYTE;
//  qspi_cmd_struct.data_counter = DMA1_CHANNEL1_BUFFER_SIZE * 4;
//  qspi_cmd_struct.second_dummy_cycle_num = 0;
//  qspi_cmd_struct.operation_mode = QSPI_OPERATE_MODE_444;
//  qspi_cmd_struct.read_status_config = QSPI_RSTSC_HW_AUTO;
//  qspi_cmd_struct.read_status_enable = FALSE;
//  qspi_cmd_struct.write_data_enable = FALSE;

////  qspi_cmd_operation_kick(QSPI1, &qspi_cmd_struct);

//  /* --- ???????? ?????????? DMA --- */
// // while (dma_flag_get(DMA1_FDT1_FLAG) == RESET) { }
	 
	

//   while (dma_flag_get(DMA1_FDT1_FLAG) == RESET)
//    {
//     if (dma_flag_get(DMA1_DTERR1_FLAG) != RESET)
//      {
//       /* ?????? DMA — ???????????? ? ????????? ??????? */
//       break;
//      }
//    }

   //dma_remaining = DMA1_CHANNEL1->dtcnt;
	 

  /* --- ???????? ?????????? ??????? QSPI --- */
 // while (qspi_flag_get(QSPI1, QSPI_CMDSTS_FLAG) == RESET) { }
//  qspi_flag_clear(QSPI1, QSPI_CMDSTS_FLAG);
//	
//	 first_word = qspi_rx_buffer[0];
//   mid_word   = qspi_rx_buffer[DMA1_CHANNEL1_BUFFER_SIZE / 2];
//   last_word  = qspi_rx_buffer[DMA1_CHANNEL1_BUFFER_SIZE - 1];

//  /* --- ????????? DMA-????? QSPI --- */
//  qspi_dma_enable(QSPI1, FALSE);

//  /* --- ????? ?????????: ????? ????? ??? ????????? ???????? --- */
//  __NOP();                      // breakpoint ????

  // while (stop_here == 0) { }    // Otladka - proverka polnogo zapolnenia bufera


/* add user code end 2 */
	
	
	
	
	
	
	

  // ozhidanie zaversheniya komandy
//  while(qspi_flag_get(QSPI1, QSPI_CMDSTS_FLAG) == RESET);
//  qspi_flag_clear(QSPI1, QSPI_CMDSTS_FLAG);

  /* add user code end 2 */

  while(1)
  {
    /* add user code begin 3 */

    /* add user code end 3 */
  }
}

  /* add user code begin 4 */

  /* add user code end 4 */
