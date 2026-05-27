SUMMARY = "A systemd service used to track the reboot problems"
DESCRIPTION = "This service will record journal logs after reboot"
LICENSE = "MIT"

LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://reboot-analyze.sh \
           file://reboot-analyze.service"

S = "${WORKDIR}"

RDEPENDS:${PN} += "bash"

inherit systemd

do_install() {
    install -d ${D}${systemd_unitdir}/system
    install -m 0644 ${WORKDIR}/reboot-analyze.service \
        ${D}${systemd_unitdir}/system/

    install -d ${D}${bindir}
    install -m 0755 ${WORKDIR}/reboot-analyze.sh \
        ${D}${bindir}/reboot-analyze
}

SYSTEMD_AUTO_ENABLE = "enable"
SYSTEMD_SERVICE:${PN} = "reboot-analyze.service"

FILES:${PN} += "${systemd_unitdir}/system"
