adb reboot bootloader&&\
##fastboot oem disable-verification&&\
fastboot flash boot        boot.img&&\
fastboot flash dtbo        dtbo.img&&\
fastboot flash vendor_kernel_boot vendor_kernel_boot.img&&\
fastboot reboot fastboot&&\
fastboot flash vendor_dlkm vendor_dlkm.img&&\
fastboot -w&&\
fastboot reboot
