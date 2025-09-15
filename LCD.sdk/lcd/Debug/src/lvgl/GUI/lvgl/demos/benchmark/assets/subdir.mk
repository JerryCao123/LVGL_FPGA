################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_alpha16.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_argb.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_chroma_keyed.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_indexed16.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb565a8.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_12_compr_az.c.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_16_compr_az.c.c \
../src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_28_compr_az.c.c 

OBJS += \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_alpha16.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_argb.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_chroma_keyed.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_indexed16.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb565a8.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_12_compr_az.c.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_16_compr_az.c.o \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_28_compr_az.c.o 

C_DEPS += \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_alpha16.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_argb.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_chroma_keyed.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_indexed16.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/img_benchmark_cogwheel_rgb565a8.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_12_compr_az.c.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_16_compr_az.c.d \
./src/lvgl/GUI/lvgl/demos/benchmark/assets/lv_font_bechmark_montserrat_28_compr_az.c.d 


# Each subdirectory must supply rules for building sources it contributes
src/lvgl/GUI/lvgl/demos/benchmark/assets/%.o: ../src/lvgl/GUI/lvgl/demos/benchmark/assets/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v7 gcc compiler'
	arm-none-eabi-gcc -Wall -O0 -g3 -I../../lcd_bsp/ps7_cortexa9_0/include -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\src" -I"E:\BaiduNetdiskDownload\FPGA\LVGL\LCD.sdk\lcd\src\lvgl\GUI\lvgl\examples\porting" -c -fmessage-length=0 -MT"$@" -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


