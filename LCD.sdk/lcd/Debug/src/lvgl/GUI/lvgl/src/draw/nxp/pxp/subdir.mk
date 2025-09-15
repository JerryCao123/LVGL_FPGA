################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp_blend.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp.c \
../src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp_osa.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp_blend.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp.o \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp_osa.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_draw_pxp_blend.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp.d \
./src/lvgl/GUI/lvgl/src/draw/nxp/pxp/lv_gpu_nxp_pxp_osa.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/draw/nxp/pxp/%.o: ../src/lvgl/GUI/lvgl/src/draw/nxp/pxp/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


