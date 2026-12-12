#include <stm32h7xx.h>

void HAL_MspInit(void) {
    __HAL_RCC_GPIOB_CLK_ENABLE();

    GPIO_InitTypeDef GPIO_InitStruct = {
        .Pin   = GPIO_PIN_0,
        .Mode  = GPIO_MODE_OUTPUT_PP,
        .Pull  = GPIO_NOPULL,
        .Speed = GPIO_SPEED_FREQ_LOW, 
    };
    HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);

}