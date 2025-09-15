################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_blend.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_rect.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_buf.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_utils.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_blend.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_rect.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_buf.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_utils.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_blend.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_draw_vglite_rect.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_buf.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/vglite/lv_vglite_utils.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/draw/nxp/vglite/%.o: ../src/lvgl/GUI/lvgl/src/draw/nxp/vglite/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


