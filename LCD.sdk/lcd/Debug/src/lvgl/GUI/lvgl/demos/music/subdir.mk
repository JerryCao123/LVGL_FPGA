################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/demos/music/lv_demo_music.c \
../src/lvgl/GUI/lvgl/demos/music/lv_demo_music_list.c \
../src/lvgl/GUI/lvgl/demos/music/lv_demo_music_main.c 

OBJS += \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music.o \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music_list.o \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music_main.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music.d \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music_list.d \
./src/lvgl/GUI/lvgl/demos/music/lv_demo_music_main.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/demos/music/%.o: ../src/lvgl/GUI/lvgl/demos/music/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O0 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


