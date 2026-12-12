#include <stm32h7xx.h>

#define TOGGLE_DELAY_MS 200

int main() {

    HAL_Init();

    while(1) {
	    HAL_GPIO_TogglePin(GPIOB, GPIO_PIN_0);
	    HAL_Delay(TOGGLE_DELAY_MS);
    }
    
    return 0;
}
