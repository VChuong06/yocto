SUMMARY = "Pi Linux health sampler"
LICENSE = "CLOSED"
FILESEXTRAPATHS:prepend := "${THISDIR}/../../../src/pi-health:"
SRC_URI = "file://pi-health.c file://Makefile file://pi-health.service"
S = "${WORKDIR}"
inherit systemd
SYSTEMD_SERVICE:${PN} = "pi-health.service"

do_compile() {
    oe_runmake CC="${CC}" CPPFLAGS="${CPPFLAGS}" CFLAGS="${CFLAGS}" LDFLAGS="${LDFLAGS}"
}

do_install() {
    install -d ${D}${bindir} ${D}${systemd_system_unitdir}
    install -m 0755 pi-health ${D}${bindir}/pi-health
    install -m 0644 pi-health.service ${D}${systemd_system_unitdir}/
}
