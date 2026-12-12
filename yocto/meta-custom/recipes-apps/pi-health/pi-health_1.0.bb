SUMMARY = "Pi health sampler and reader"
LICENSE = "CLOSED"
FILESEXTRAPATHS:prepend := "${THISDIR}/../../../applications:"
SRC_URI = "file://Makefile file://pi-health.c file://read-device.c file://pi-health.service"
S = "${WORKDIR}"
inherit systemd
SYSTEMD_SERVICE:${PN} = "pi-health.service"
do_compile() {
    oe_runmake CC="${CC}" CFLAGS="${CFLAGS}" LDFLAGS="${LDFLAGS}"
}
do_install() {
    install -d ${D}${bindir} ${D}${systemd_system_unitdir}
    install -m 0755 pi-health read-device ${D}${bindir}/
    install -m 0644 pi-health.service ${D}${systemd_system_unitdir}/
}
