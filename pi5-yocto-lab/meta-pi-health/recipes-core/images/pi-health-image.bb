require recipes-core/images/core-image-minimal.bb
SUMMARY = "Pi 5 console with health sampler"
IMAGE_INSTALL:append = " pi-health util-linux-findmnt kmod"
