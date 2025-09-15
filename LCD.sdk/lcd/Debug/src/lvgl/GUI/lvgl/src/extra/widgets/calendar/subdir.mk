################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar.c \
../src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_arrow.c \
../src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_dropdown.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar.o \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_arrow.o \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_dropdown.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar.d \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_arrow.d \
./src/lvgl/GUI/lvgl/src/extra/widgets/calendar/lv_calendar_header_dropdown.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/extra/widgets/calendar/%.o: ../src/lvgl/GUI/lvgl/src/extra/widgets/calendar/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


