/******************************************************************************
* Copyright (C) 2023 Advanced Micro Devices, Inc. All Rights Reserved.
* SPDX-License-Identifier: MIT
******************************************************************************/
/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */

#include <stdio.h>
#include <stdint.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xil_io.h"
#define SPI_CTRL_BASE 0x43C00000
#define FPGA_REV_REG    (SPI_CTRL_BASE + 0x00)
#define SW_RST_REG      (SPI_CTRL_BASE + 0x04)
#define SPI_CTRL_REG    (SPI_CTRL_BASE + 0x08)
#define SPI_STATUS_REG  (SPI_CTRL_BASE + 0x0C)
#define SPI_TX_REG      (SPI_CTRL_BASE + 0x10)
#define SPI_RX_REG      (SPI_CTRL_BASE + 0x14)
#define SPI_CLK_DIV_REG (SPI_CTRL_BASE + 0x18)

void display_menu();
uint16_t spi_read(uint8_t *valid);
void Activate_SPI_Controller();
void Deactivate_SPI_Controller();
void Print_All_Registers();
void Edit_CLK_DIV_Value();
void Trigger_Reset();

int main()
{
    init_platform();
    
    uint8_t valid_spi_read;
    while (1) {
        printf("waiting for keypress\n\r");
        char keyboard_string[128];
        scanf("%s", &keyboard_string[0]);
        char keyboard_press = keyboard_string[0];
        printf("\n\r");
        switch(keyboard_press)
        {
            case '1':
            {
                uint16_t read_value = spi_read(&valid_spi_read);
                if (valid_spi_read)
                {
                    printf("spi read value: %d\n\r", read_value);
                }
                break;
            }
            case '2':
                Activate_SPI_Controller();
                break;
            case '3':
                Deactivate_SPI_Controller();
                break;
            case '4':
                Print_All_Registers();
                break;
            case '5':
                Edit_CLK_DIV_Value();
                break;
            case '6':
            {
                uint16_t min_read = spi_read(&valid_spi_read);
                if (!valid_spi_read)
                {
                    printf("Unable to Perform SPI Reads at the Given Moment. Try Again Later\n\r");
                    break;
                }
                uint16_t max_read = min_read;
                uint32_t sum_of_reads = min_read;
                for (uint8_t i = 0; i < (16-1); ++i)
                {
                    uint16_t new_read = spi_read(&valid_spi_read);
                    if (!valid_spi_read)
                    {
                        printf("Unable to Perform SPI Reads at the Given Moment. Try Again Later\n\r");
                        break;
                    }
                    if (min_read > new_read)
                    {
                        min_read = new_read;
                    }
                    if (max_read < new_read)
                    {
                        max_read = new_read;
                    }
                    sum_of_reads += new_read;
                }
                printf("Minimum Read Value: %d\n\rMaximum Read Value: %d\n\rAverage Read Value: %d\n\r", min_read, max_read, sum_of_reads / 16);
                break;
            }
            case 'h':
                display_menu();
                break;
            case 'r':
                Trigger_Reset();
                break;
            default:
                //printf("Enter a valid keyboard press command. Press 'h' for help\n\r");
                break;
        }
    }


    print("Hello World\n\r");
    print("Successfully ran Hello World application");
    cleanup_platform();
    return 0;
}

void Print_All_Registers()
{
    printf("FPGA_REV_REG = %d\n\r", Xil_In32(FPGA_REV_REG));
    printf("SW_RST_REG = %d\n\r", Xil_In32(SW_RST_REG));
    printf("SPI_CTRL_REG = %d\n\r", Xil_In32(SPI_CTRL_REG));
    printf("SPI_STATUS_REG = %d\n\r", Xil_In32(SPI_STATUS_REG));
    printf("SPI_TX_REG = %d\n\r", Xil_In32(SPI_TX_REG));
    printf("SPI_RX_REG = %d\n\r", Xil_In32(SPI_RX_REG));
    printf("SPI_CLK_DIV_REG = %d\n\r", Xil_In32(SPI_CLK_DIV_REG));
}
void Edit_CLK_DIV_Value()
{
    uint8_t new_clk_div_value;
    printf("enter new clock divider value\n\r");
    scanf("%d", &new_clk_div_value);
    printf("\n\r");
    Xil_Out32(SPI_CLK_DIV_REG, new_clk_div_value);
}
void Trigger_Reset()
{
    Xil_Out32(SW_RST_REG, 0x01);
}
void Activate_SPI_Controller()
{
    Xil_Out32(SPI_CTRL_REG, Xil_In32(SPI_CTRL_REG) | 2);
}
void Deactivate_SPI_Controller()
{
    Xil_Out32(SPI_CTRL_REG, Xil_In32(SPI_CTRL_REG) & ~2);
}

uint16_t spi_read(uint8_t* valid) 
{
    *valid = 0;
    const uint32_t MAX_TIMEOUT = 250;
    uint8_t count = 0;
    while (Xil_In32(SPI_STATUS_REG) & 1) //while busy
    {
        ++count;
        if (count == MAX_TIMEOUT)
        {
            printf("SPI Read halt: Took too long\n\r");
            return 0;
        }
    }
    //spi not busy
    Xil_Out32(SPI_TX_REG, 0xFFFFFFFF);
    Xil_Out32(SPI_CTRL_REG, Xil_In32(SPI_CTRL_REG) | 1);
    //spi busy
    //Print_All_Registers();
    while (Xil_In32(SPI_STATUS_REG) & 1) //while busy
    {
        ++count;
        if (count == MAX_TIMEOUT)
        {
            printf("SPI Read halt: Took too long\n\r");
            return 0;
        }
    }
    *valid = 1;
    return (Xil_In32(SPI_RX_REG) >> 5) & 0xFF;
}
void display_menu()
{
    print("Author: Shanti Gharib\n\r");
    print("Press any of the following key commands, without ' ', to trigger the corresponding event\n\r");
    print("'1' : Trigger a single SPI Read Event\n\r");
    print("'2' : Activate SPI Controller\n\r");
    print("'3' : Deactivate SPI Controller\n\r");
    print("'4' : Print Active Values of All Registers\n\r");
    print("'5' : Change Clock Divider Value\n\r");
    print("'6' : Trigger 16 SPI Read Events and View Min, Max, and Average Read Values\n\r");
    print("'h' : Displays Menu\n\r");
    print("'r' : Trigger Software Reset\n\r");
}