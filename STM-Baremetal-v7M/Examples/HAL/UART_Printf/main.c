#include <stm32h7xx.h>
#include <stdio.h>

#define PRINT_DELAY_MS 500

UART_HandleTypeDef huart3;

// Redirect stdlib stream to UART
int _write(int file, char *ptr, int len)  {
    HAL_UART_Transmit(&huart3, (uint8_t*)ptr, len, HAL_MAX_DELAY);
    return len;
}


int main() {

    HAL_Init();

    while(1) {
	    printf("Hello Nucleo-H755Zi\n");
	    HAL_Delay(PRINT_DELAY_MS);
    }
    
    return 0;
}
