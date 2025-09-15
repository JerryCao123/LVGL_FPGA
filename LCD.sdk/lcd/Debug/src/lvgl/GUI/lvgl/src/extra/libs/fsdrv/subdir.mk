################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_fatfs.c \
../src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_posix.c \
../src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_stdio.c \
../src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_win32.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_fatfs.o \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_posix.o \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_stdio.o \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_win32.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_fatfs.d \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_posix.d \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_stdio.d \
./src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/lv_fs_win32.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/%.o: ../src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


