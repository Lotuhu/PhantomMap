#adb -s 23231FDF6005N5 reboot bootloader&&\
##fastboot oem disable-verification&&\
fastboot flash boot        boot.img&&\
fastboot flash dtbo        dtbo.img&&\
fastboot flash vendor_boot vendor_boot.img&&\
fastboot reboot fastboot&&\
fastboot flash vendor_dlkm vendor_dlkm.img&&\
#fastboot -w&&\
fastboot reboot
