################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI_APP/demos/img1.c \
../src/lvgl/GUI_APP/demos/my_gui.c \
../src/lvgl/GUI_APP/demos/play.c \
../src/lvgl/GUI_APP/demos/puse.c \
../src/lvgl/GUI_APP/demos/setting.c \
../src/lvgl/GUI_APP/demos/wave.c 

OBJS += \
./src/lvgl/GUI_APP/demos/img1.o \
./src/lvgl/GUI_APP/demos/my_gui.o \
./src/lvgl/GUI_APP/demos/play.o \
./src/lvgl/GUI_APP/demos/puse.o \
./src/lvgl/GUI_APP/demos/setting.o \
./src/lvgl/GUI_APP/demos/wave.o 

C_DEPS += \
./src/lvgl/GUI_APP/demos/img1.d \
./src/lvgl/GUI_APP/demos/my_gui.d \
./src/lvgl/GUI_APP/demos/play.d \
./src/lvgl/GUI_APP/demos/puse.d \
./src/lvgl/GUI_APP/demos/setting.d \
./src/lvgl/GUI_APP/demos/wave.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI_APP/demos/%.o: ../src/lvgl/GUI_APP/demos/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


