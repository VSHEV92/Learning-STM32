#!/bin/bash

MCU="STM32F091RC"
TRANSPORT="SWD"
SPEED_KHZ="500"
HOST_IF="USB"
ELF="../App/app.elf"
SVD="./STM32F0x1.svd"
JDEBUG_FILE="/tmp/ozone_session.jdebug"

cat <<EOF > "${JDEBUG_FILE}"
void OnProjectLoad (void) {
  Project.SetDevice ("${MCU}");
  Project.SetHostIF ("${HOST_IF}", "");
  Project.SetTargetIF ("${TRANSPORT}");
  Project.SetTIFSpeed ("${SPEED_KHZ} kHz");
  Project.SetOSPlugin ("FreeRTOSPlugin_CM0");
  Project.AddSvdFile ("$(realpath "${SVD}")");
  File.Open ("$(realpath "${ELF}")");
}
EOF

ozone -project "${JDEBUG_FILE}"

