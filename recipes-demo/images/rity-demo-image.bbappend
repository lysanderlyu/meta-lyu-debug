# reboot-analyze package
IMAGE_INSTALL:append = " \
                        reboot-analyze \
                        kexec-tools crash \
                        "

# Append the kdump support
KERNEL_APPEND:append = " crashkernel=256M"
