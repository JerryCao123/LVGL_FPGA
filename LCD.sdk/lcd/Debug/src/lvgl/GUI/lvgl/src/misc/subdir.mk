################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/src/misc/lv_anim.c \
../src/lvgl/GUI/lvgl/src/misc/lv_anim_timeline.c \
../src/lvgl/GUI/lvgl/src/misc/lv_area.c \
../src/lvgl/GUI/lvgl/src/misc/lv_async.c \
../src/lvgl/GUI/lvgl/src/misc/lv_bidi.c \
../src/lvgl/GUI/lvgl/src/misc/lv_color.c \
../src/lvgl/GUI/lvgl/src/misc/lv_fs.c \
../src/lvgl/GUI/lvgl/src/misc/lv_gc.c \
../src/lvgl/GUI/lvgl/src/misc/lv_ll.c \
../src/lvgl/GUI/lvgl/src/misc/lv_log.c \
../src/lvgl/GUI/lvgl/src/misc/lv_lru.c \
../src/lvgl/GUI/lvgl/src/misc/lv_math.c \
../src/lvgl/GUI/lvgl/src/misc/lv_mem.c \
../src/lvgl/GUI/lvgl/src/misc/lv_printf.c \
../src/lvgl/GUI/lvgl/src/misc/lv_style.c \
../src/lvgl/GUI/lvgl/src/misc/lv_style_gen.c \
../src/lvgl/GUI/lvgl/src/misc/lv_templ.c \
../src/lvgl/GUI/lvgl/src/misc/lv_timer.c \
../src/lvgl/GUI/lvgl/src/misc/lv_tlsf.c \
../src/lvgl/GUI/lvgl/src/misc/lv_txt.c \
../src/lvgl/GUI/lvgl/src/misc/lv_txt_ap.c \
../src/lvgl/GUI/lvgl/src/misc/lv_utils.c 

OBJS += \
./src/lvgl/GUI/lvgl/src/misc/lv_anim.o \
./src/lvgl/GUI/lvgl/src/misc/lv_anim_timeline.o \
./src/lvgl/GUI/lvgl/src/misc/lv_area.o \
./src/lvgl/GUI/lvgl/src/misc/lv_async.o \
./src/lvgl/GUI/lvgl/src/misc/lv_bidi.o \
./src/lvgl/GUI/lvgl/src/misc/lv_color.o \
./src/lvgl/GUI/lvgl/src/misc/lv_fs.o \
./src/lvgl/GUI/lvgl/src/misc/lv_gc.o \
./src/lvgl/GUI/lvgl/src/misc/lv_ll.o \
./src/lvgl/GUI/lvgl/src/misc/lv_log.o \
./src/lvgl/GUI/lvgl/src/misc/lv_lru.o \
./src/lvgl/GUI/lvgl/src/misc/lv_math.o \
./src/lvgl/GUI/lvgl/src/misc/lv_mem.o \
./src/lvgl/GUI/lvgl/src/misc/lv_printf.o \
./src/lvgl/GUI/lvgl/src/misc/lv_style.o \
./src/lvgl/GUI/lvgl/src/misc/lv_style_gen.o \
./src/lvgl/GUI/lvgl/src/misc/lv_templ.o \
./src/lvgl/GUI/lvgl/src/misc/lv_timer.o \
./src/lvgl/GUI/lvgl/src/misc/lv_tlsf.o \
./src/lvgl/GUI/lvgl/src/misc/lv_txt.o \
./src/lvgl/GUI/lvgl/src/misc/lv_txt_ap.o \
./src/lvgl/GUI/lvgl/src/misc/lv_utils.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/src/misc/lv_anim.d \
./src/lvgl/GUI/lvgl/src/misc/lv_anim_timeline.d \
./src/lvgl/GUI/lvgl/src/misc/lv_area.d \
./src/lvgl/GUI/lvgl/src/misc/lv_async.d \
./src/lvgl/GUI/lvgl/src/misc/lv_bidi.d \
./src/lvgl/GUI/lvgl/src/misc/lv_color.d \
./src/lvgl/GUI/lvgl/src/misc/lv_fs.d \
./src/lvgl/GUI/lvgl/src/misc/lv_gc.d \
./src/lvgl/GUI/lvgl/src/misc/lv_ll.d \
./src/lvgl/GUI/lvgl/src/misc/lv_log.d \
./src/lvgl/GUI/lvgl/src/misc/lv_lru.d \
./src/lvgl/GUI/lvgl/src/misc/lv_math.d \
./src/lvgl/GUI/lvgl/src/misc/lv_mem.d \
./src/lvgl/GUI/lvgl/src/misc/lv_printf.d \
./src/lvgl/GUI/lvgl/src/misc/lv_style.d \
./src/lvgl/GUI/lvgl/src/misc/lv_style_gen.d \
./src/lvgl/GUI/lvgl/src/misc/lv_templ.d \
./src/lvgl/GUI/lvgl/src/misc/lv_timer.d \
./src/lvgl/GUI/lvgl/src/misc/lv_tlsf.d \
./src/lvgl/GUI/lvgl/src/misc/lv_txt.d \
./src/lvgl/GUI/lvgl/src/misc/lv_txt_ap.d \
./src/lvgl/GUI/lvgl/src/misc/lv_utils.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/src/misc/%.o: ../src/lvgl/GUI/lvgl/src/misc/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O2 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\lvgl\GUI_APP\demos" -I"E:\BaiduNetdiskDownload\FPGA\LVGL_A\LVGL\LCD.sdk\lcd\src\timer" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


