################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/widgets/lv_arc.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_bar.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_btn.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_btnmatrix.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_canvas.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_checkbox.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_dropdown.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_img.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_label.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_line.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_objx_templ.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_roller.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_slider.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_switch.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_table.c \
../src/lvgl/GUI/lvgl/src/widgets/lv_textarea.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/widgets/lv_arc.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_bar.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_btn.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_btnmatrix.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_canvas.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_checkbox.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_dropdown.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_img.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_label.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_line.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_objx_templ.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_roller.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_slider.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_switch.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_table.o \
./src/lvgl/GUI/lvgl/src/widgets/lv_textarea.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/widgets/lv_arc.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_bar.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_btn.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_btnmatrix.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_canvas.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_checkbox.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_dropdown.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_img.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_label.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_line.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_objx_templ.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_roller.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_slider.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_switch.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_table.d \
./src/lvgl/GUI/lvgl/src/widgets/lv_textarea.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/widgets/%.o: ../src/lvgl/GUI/lvgl/src/widgets/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


