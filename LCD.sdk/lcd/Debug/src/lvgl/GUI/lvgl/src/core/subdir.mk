################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/core/lv_disp.c \
../src/lvgl/GUI/lvgl/src/core/lv_event.c \
../src/lvgl/GUI/lvgl/src/core/lv_group.c \
../src/lvgl/GUI/lvgl/src/core/lv_indev.c \
../src/lvgl/GUI/lvgl/src/core/lv_indev_scroll.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_class.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_draw.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_pos.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_scroll.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_style.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_style_gen.c \
../src/lvgl/GUI/lvgl/src/core/lv_obj_tree.c \
../src/lvgl/GUI/lvgl/src/core/lv_refr.c \
../src/lvgl/GUI/lvgl/src/core/lv_theme.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/core/lv_disp.o \
./src/lvgl/GUI/lvgl/src/core/lv_event.o \
./src/lvgl/GUI/lvgl/src/core/lv_group.o \
./src/lvgl/GUI/lvgl/src/core/lv_indev.o \
./src/lvgl/GUI/lvgl/src/core/lv_indev_scroll.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_class.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_draw.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_pos.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_scroll.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_style.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_style_gen.o \
./src/lvgl/GUI/lvgl/src/core/lv_obj_tree.o \
./src/lvgl/GUI/lvgl/src/core/lv_refr.o \
./src/lvgl/GUI/lvgl/src/core/lv_theme.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/core/lv_disp.d \
./src/lvgl/GUI/lvgl/src/core/lv_event.d \
./src/lvgl/GUI/lvgl/src/core/lv_group.d \
./src/lvgl/GUI/lvgl/src/core/lv_indev.d \
./src/lvgl/GUI/lvgl/src/core/lv_indev_scroll.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_class.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_draw.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_pos.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_scroll.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_style.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_style_gen.d \
./src/lvgl/GUI/lvgl/src/core/lv_obj_tree.d \
./src/lvgl/GUI/lvgl/src/core/lv_refr.d \
./src/lvgl/GUI/lvgl/src/core/lv_theme.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/core/%.o: ../src/lvgl/GUI/lvgl/src/core/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


