SUMMARY = "Lab-only trial-boot health check"
LICENSE = "CLOSED"
SRC_URI = "file://pi-trial.service file://pi-trial"
inherit systemd
SYSTEMD_SERVICE:${PN} = "pi-trial.service"
do_install() {
    install -d ${D}${sbindir} ${D}${systemd_system_unitdir}
    install -m 0755 ${WORKDIR}/pi-trial ${D}${sbindir}/
    install -m 0644 ${WORKDIR}/pi-trial.service ${D}${systemd_system_unitdir}/
}
