################################################################################
# Automatically-generated file. Do not edit!
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include src/vdma_api/subdir.mk
-include src/timer/subdir.mk
-include src/lvgl/GUI_APP/demos/subdir.mk
-include src/lvgl/GUI/lvgl/src/widgets/subdir.mk
-include src/lvgl/GUI/lvgl/src/misc/subdir.mk
-include src/lvgl/GUI/lvgl/src/hal/subdir.mk
-include src/lvgl/GUI/lvgl/src/font/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/win/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/tileview/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/tabview/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/spinner/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/spinbox/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/span/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/msgbox/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/meter/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/menu/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/list/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/led/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/keyboard/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/imgbtn/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/colorwheel/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/chart/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/calendar/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/widgets/animimg/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/themes/mono/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/themes/default/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/themes/basic/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/snapshot/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/msg/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/monkey/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/imgfont/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/ime/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/gridnav/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/others/fragment/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/sjpg/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/rlottie/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/qrcode/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/png/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/gif/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/fsdrv/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/freetype/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/ffmpeg/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/libs/bmp/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/layouts/grid/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/layouts/flex/subdir.mk
-include src/lvgl/GUI/lvgl/src/extra/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/swm341_dma2d/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/sw/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/stm32_dma2d/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/sdl/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/renesas/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/nxp/vglite/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/nxp/pxp/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/arm2d/subdir.mk
-include src/lvgl/GUI/lvgl/src/draw/subdir.mk
-include src/lvgl/GUI/lvgl/src/core/subdir.mk
-include src/lvgl/GUI/lvgl/examples/porting/subdir.mk
-include src/emio_iic_cfg/subdir.mk
-include src/dynclk/subdir.mk
-include src/display_ctrl/subdir.mk
-include src/TOUCH/subdir.mk
-include src/APP/subdir.mk
-include src/subdir.mk
-include subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

# Add inputs and outputs from these tool invocations to the build variables 
ELFSIZE += \
lcd.elf.size \


# All Target
all: pre-build main-build

# Main-build Target
main-build: lcd.elf secondary-outputs

# Tool invocations
lcd.elf: $(OBJS) ../src/lscript.ld $(USER_OBJS)
	@echo 'Building target: $@'
	@echo 'Invoking: ARM v7 gcc linker'
	arm-none-eabi-gcc -mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -Wl,-build-id=none -specs=Xilinx.spec -Wl,-T -Wl,../src/lscript.ld -L../../lcd_bsp/ps7_cortexa9_0/lib -o "lcd.elf" $(OBJS) $(USER_OBJS) $(LIBS)
	@echo 'Finished building target: $@'
	@echo ' '

lcd.elf.size: lcd.elf
	@echo 'Invoking: ARM v7 Print Size'
	arm-none-eabi-size lcd.elf  |tee "lcd.elf.size"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) $(EXECUTABLES)$(OBJS)$(S_UPPER_DEPS)$(C_DEPS)$(ELFSIZE) lcd.elf
	-@echo ' '

pre-build:
	-a9-linaro-pre-build-step
	-@echo ' '

secondary-outputs: $(ELFSIZE)

.PHONY: all clean dependents
.SECONDARY: main-build pre-build

-include ../makefile.targets
