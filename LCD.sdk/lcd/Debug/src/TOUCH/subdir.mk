################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/TOUCH/ft5206.c \
../src/TOUCH/gt9147.c \
../src/TOUCH/gt9271.c \
../src/TOUCH/myiic.c \
../src/TOUCH/touch.c 

OBJS += \
./src/TOUCH/ft5206.o \
./src/TOUCH/gt9147.o \
./src/TOUCH/gt9271.o \
./src/TOUCH/myiic.o \
./src/TOUCH/touch.o 

C_DEPS += \
./src/TOUCH/ft5206.d \
./src/TOUCH/gt9147.d \
./src/TOUCH/gt9271.d \
./src/TOUCH/myiic.d \
./src/TOUCH/touch.d 


# Each subdirectory must supply rules for building sources it contributes
src/TOUCH/%.o: ../src/TOUCH/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


