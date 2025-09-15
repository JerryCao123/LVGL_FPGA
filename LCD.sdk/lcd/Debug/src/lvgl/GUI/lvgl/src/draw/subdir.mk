################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/draw/lv_draw.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_arc.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_img.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_label.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_layer.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_line.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_mask.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_rect.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_transform.c \
../src/lvgl/GUI/lvgl/src/draw/lv_draw_triangle.c \
../src/lvgl/GUI/lvgl/src/draw/lv_img_buf.c \
../src/lvgl/GUI/lvgl/src/draw/lv_img_cache.c \
../src/lvgl/GUI/lvgl/src/draw/lv_img_decoder.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/draw/lv_draw.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_arc.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_img.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_label.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_layer.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_line.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_mask.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_rect.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_transform.o \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_triangle.o \
./src/lvgl/GUI/lvgl/src/draw/lv_img_buf.o \
./src/lvgl/GUI/lvgl/src/draw/lv_img_cache.o \
./src/lvgl/GUI/lvgl/src/draw/lv_img_decoder.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/draw/lv_draw.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_arc.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_img.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_label.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_layer.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_line.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_mask.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_rect.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_transform.d \
./src/lvgl/GUI/lvgl/src/draw/lv_draw_triangle.d \
./src/lvgl/GUI/lvgl/src/draw/lv_img_buf.d \
./src/lvgl/GUI/lvgl/src/draw/lv_img_cache.d \
./src/lvgl/GUI/lvgl/src/draw/lv_img_decoder.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/draw/%.o: ../src/lvgl/GUI/lvgl/src/draw/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


