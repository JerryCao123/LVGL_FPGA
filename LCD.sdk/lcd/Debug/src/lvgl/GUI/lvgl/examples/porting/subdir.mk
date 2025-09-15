################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/examples/porting/lv_port_disp_template.c \
../src/lvgl/GUI/lvgl/examples/porting/lv_port_fs_template.c \
../src/lvgl/GUI/lvgl/examples/porting/lv_port_indev_template.c 

OBJS += \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_disp_template.o \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_fs_template.o \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_indev_template.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_disp_template.d \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_fs_template.d \
./src/lvgl/GUI/lvgl/examples/porting/lv_port_indev_template.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/examples/porting/%.o: ../src/lvgl/GUI/lvgl/examples/porting/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


