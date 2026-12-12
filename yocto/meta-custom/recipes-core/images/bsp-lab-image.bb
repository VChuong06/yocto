require recipes-core/images/core-image-minimal.bb
SUMMARY = "Console image for BSP exercises"
IMAGE_INSTALL:append = " pi-health"
