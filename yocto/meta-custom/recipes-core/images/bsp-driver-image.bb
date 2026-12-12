require recipes-core/images/bsp-lab-image.bb
SUMMARY = "Training image with external kernel modules"
IMAGE_INSTALL:append = " kmod kernel-module-pi-hello kernel-module-pi-lab"
