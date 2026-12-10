require pi-health-image.bb
SUMMARY = "Pi 5 rootfs A/B lab, shared boot partition"
WKS_FILE = "pi-lab-ab.wks"
IMAGE_INSTALL:append = " pi-trial util-linux-mount"
