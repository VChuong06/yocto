require pi-ab-image.bb
SUMMARY = "Trial B image with deliberately broken sampler"
IMAGE_FSTYPES += "ext4"
ROOTFS_POSTPROCESS_COMMAND += "inject_lab_fault;"
inject_lab_fault() {
    install -d ${IMAGE_ROOTFS}${sysconfdir}/systemd/system/pi-health.service.d
    printf '[Service]\nExecStart=\nExecStart=/usr/bin/pi-health 0\n' > ${IMAGE_ROOTFS}${sysconfdir}/systemd/system/pi-health.service.d/fault.conf
    printf 'v2-fault\n' > ${IMAGE_ROOTFS}${sysconfdir}/pi-lab-version
}
