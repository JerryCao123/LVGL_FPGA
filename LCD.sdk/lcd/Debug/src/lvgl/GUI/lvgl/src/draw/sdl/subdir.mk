################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_arc.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_bg.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_composite.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_img.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_label.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_layer.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_line.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_mask.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_polygon.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_rect.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_stack_blur.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_texture_cache.c \
../src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_utils.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_arc.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_bg.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_composite.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_img.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_label.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_layer.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_line.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_mask.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_polygon.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_rect.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_stack_blur.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_texture_cache.o \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_utils.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_arc.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_bg.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_composite.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_img.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_label.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_layer.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_line.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_mask.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_polygon.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_rect.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_stack_blur.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_texture_cache.d \
./src/lvgl/GUI/lvgl/src/draw/sdl/lv_draw_sdl_utils.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/draw/sdl/%.o: ../src/lvgl/GUI/lvgl/src/draw/sdl/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


