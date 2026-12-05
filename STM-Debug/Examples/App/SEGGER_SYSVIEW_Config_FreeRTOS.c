#include "SEGGER_SYSVIEW.h"
#include "FreeRTOS.h"
#include "task.h"

extern const SEGGER_SYSVIEW_OS_API SYSVIEW_X_OS_TraceAPI;

// The application name to be displayed in SystemViewer
#define SYSVIEW_APP_NAME        "FreeRTOS Nucleo F091RC"

// The target device name
#define SYSVIEW_DEVICE_NAME     "Cortex-M0"

// Frequency of the timestamp. Must match SEGGER_SYSVIEW_GET_TIMESTAMP in SEGGER_SYSVIEW_Conf.h
#define SYSVIEW_TIMESTAMP_FREQ  (1000000) // From Timer 2 (1ms)

// System Frequency. SystemcoreClock is used in most CMSIS compatible projects.
#define SYSVIEW_CPU_FREQ        configCPU_CLOCK_HZ

// The lowest RAM address used for IDs (pointers)
#define SYSVIEW_RAM_BASE        (0x20000000)


static void _cbSendSystemDesc(void) {
  SEGGER_SYSVIEW_SendSysDesc("N="SYSVIEW_APP_NAME",D="SYSVIEW_DEVICE_NAME",O=FreeRTOS");
  SEGGER_SYSVIEW_SendSysDesc("I#15=SysTick");
}


void SEGGER_SYSVIEW_Conf(void) {
  SEGGER_SYSVIEW_Init(SYSVIEW_TIMESTAMP_FREQ, SYSVIEW_CPU_FREQ, 
                      &SYSVIEW_X_OS_TraceAPI, _cbSendSystemDesc);
  SEGGER_SYSVIEW_SetRAMBase(SYSVIEW_RAM_BASE);
}



extern volatile U32 SEGGER_SYSVIEW_TickCnt_CM0;

U32 SEGGER_SYSVIEW_X_GetTimestamp(void) {
  U32 TickCount;
  U32 Cycles;
  U32 CyclesPerTick = TIM2->ARR + 1U; // Например, 1000 при частоте 1 МГц

  TickCount = SEGGER_SYSVIEW_TickCnt_CM0;
  Cycles = TIM2->CNT;

  // Проверка на переполнение TIM2 во время чтения (флаг UIF в TIM2->SR)
  if ((TIM2->SR & TIM_SR_UIF) != 0U) {
    Cycles = TIM2->CNT;
    TickCount++;
  }

  return (TickCount * CyclesPerTick) + Cycles;
}

