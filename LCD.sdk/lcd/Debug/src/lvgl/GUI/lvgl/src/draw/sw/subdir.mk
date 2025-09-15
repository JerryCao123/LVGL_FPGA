################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_arc.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_blend.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_dither.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_gradient.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_img.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_layer.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_letter.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_line.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_polygon.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_rect.c \
../src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_transform.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_arc.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_blend.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_dither.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_gradient.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_img.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_layer.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_letter.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_line.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_polygon.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_rect.o \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_transform.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_arc.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_blend.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_dither.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_gradient.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_img.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_layer.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_letter.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_line.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_polygon.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_rect.d \
./src/lvgl/GUI/lvgl/src/draw/sw/lv_draw_sw_transform.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/draw/sw/%.o: ../src/lvgl/GUI/lvgl/src/draw/sw/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


