Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3378.1797362261487803772
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:17:42 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 6DD7540A47;
	Tue, 15 Dec 2026 19:17:40 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id ieHPKqRIAr_s; Tue, 15 Dec 2026 19:17:40 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 29CFD40761;
	Tue, 15 Dec 2026 19:17:38 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id CAA4B1643FF;
	Tue, 15 Dec 2026 14:17:37 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: Ryan Eatmon <reatmon@ti.com>,
	"Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] recipes: convert INHIBIT_SYSROOT_STRIP to boolean
Date: Tue, 15 Dec 2026 14:17:30 -0500
Message-Id: <20261215191730.1611551-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:17:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20636
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

OE-Core now expects INHIBIT_SYSROOT_STRIP to be boolean[1]

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Dde61f250b=
cea0ba91f522c45a395881a0865b9b2

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc             | 2 +-
 meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb               | 2 +-
 .../recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb        | 2 +-
 meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb               | 2 +-
 meta-ti-extras/recipes-ti/bios/ti-sysbios.inc                   | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb         | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb        | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb          | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb            | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb    | 2 +-
 meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc                | 2 +-
 meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc                    | 2 +-
 meta-ti-extras/recipes-ti/xdais/ti-xdais.inc                    | 2 +-
 13 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc b/meta-t=
i-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
index 9d200dcb..ab5bd6bc 100644
--- a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
+++ b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
@@ -40,7 +40,7 @@ FILES:${PN} =3D "${nonarch_base_libdir}/firmware"
=20
 # This is used to prevent the build system from stripping the firmwares
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
=20
 # This is used to prevent the build system from splitting out the firmwa=
re debug info into a separate file
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
diff --git a/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb b/meta-ti-=
bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
index b088f589..323d85c6 100644
--- a/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
+++ b/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
@@ -32,4 +32,4 @@ INSANE_SKIP:${PN} =3D "ldflags"
 INSANE_SKIP:${PN}-fw =3D "arch"
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
diff --git a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-f=
w.bb b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
index 89ef1b2f..f4a97522 100644
--- a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
+++ b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
@@ -42,7 +42,7 @@ FILES:${PN} =3D "${nonarch_base_libdir}/firmware"
=20
 # This is used to prevent the build system from stripping the firmwares
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
=20
 # This is used to prevent the build system from splitting out the firmwa=
re debug info into a separate file
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
diff --git a/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb b/meta-ti-=
bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
index bf8e0d00..d942a71b 100644
--- a/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
+++ b/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
@@ -31,7 +31,7 @@ FILES:${PN} +=3D "${TI_K3_SECDEV_INSTALL_DIR_RECIPE}"
 INSANE_SKIP:${PN} =3D "arch ldflags file-rdeps"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 BBCLASSEXTEND =3D "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc b/meta-ti-extr=
as/recipes-ti/bios/ti-sysbios.inc
index edcea538..e8eb9750 100644
--- a/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc
+++ b/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc
@@ -25,6 +25,6 @@ ALLOW_EMPTY:${PN} =3D "1"
 FILES:${PN}-dev +=3D "${SYSBIOS_INSTALL_DIR_RECIPE}"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
 INSANE_SKIP:${PN}-dev =3D "arch ldflags staticdev file-rdeps"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb b/me=
ta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
index 4341acb0..1171cc0c 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
@@ -34,7 +34,7 @@ FILES:${PN} +=3D "${CG_XML_INSTALL_DIR_RECIPE}"
 INSANE_SKIP:${PN} =3D "arch ldflags file-rdeps"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 BBCLASSEXTEND =3D "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb b/m=
eta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
index 07d7b6dc..f1efb874 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
@@ -36,7 +36,7 @@ BINFILE_NAME =3D "cgt_arm_installer"
 FILES:${PN} +=3D "${M4_TOOLCHAIN_INSTALL_DIR_RECIPE}"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 INSANE_SKIP:${PN} +=3D "arch staticdev file-rdeps"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb b/met=
a-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
index b83064c6..b135cd1e 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
@@ -44,7 +44,7 @@ FILES:${PN}-dbg =3D "${TI_CGT_PRU_INSTALL_DIR_RECIPE}/b=
in/.debug \
 "
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 INSANE_SKIP:${PN} +=3D "arch staticdev already-stripped file-rdeps"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb b/meta-=
ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
index 30116b02..5979f046 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
@@ -43,7 +43,7 @@ FILES:${PN} +=3D "${TI_CGT7X_INSTALL_DIR_RECIPE}"
 INSANE_SKIP:${PN} +=3D "arch staticdev textrel"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 BBCLASSEXTEND =3D "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb=
 b/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
index 7d297d65..08015dc9 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
@@ -19,7 +19,7 @@ FILES:${PN}-dev =3D "${XDC_INSTALL_DIR_RECIPE}"
 BBCLASSEXTEND =3D "native nativesdk"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
 INSANE_SKIP:${PN}-dev =3D "libdir dev-elf arch file-rdeps"
=20
diff --git a/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc b/meta-ti-e=
xtras/recipes-ti/imglib/imglib-c66x.inc
index 3c5efeb1..a58e37b8 100644
--- a/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc
+++ b/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc
@@ -28,7 +28,7 @@ ALLOW_EMPTY:${PN} =3D "1"
 FILES:${PN}-dev +=3D "${IMGLIB_C66_INSTALL_DIR_RECIPE}"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
=20
 RDEPENDS:${PN}-dev +=3D "perl"
diff --git a/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc b/meta-ti-extra=
s/recipes-ti/vlib/vlib-c66x.inc
index aa0ad8bb..a10c6f20 100644
--- a/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc
+++ b/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc
@@ -27,6 +27,6 @@ ALLOW_EMPTY:${PN} =3D "1"
 FILES:${PN}-dev +=3D "${VLIB_C66_INSTALL_DIR_RECIPE}"
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
 INSANE_SKIP:${PN}-dev =3D "arch"
diff --git a/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc b/meta-ti-extra=
s/recipes-ti/xdais/ti-xdais.inc
index 070e28c3..632caf76 100644
--- a/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc
+++ b/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc
@@ -17,7 +17,7 @@ do_install() {
 }
=20
 INHIBIT_PACKAGE_STRIP =3D "1"
-INHIBIT_SYSROOT_STRIP =3D "1"
+INHIBIT_SYSROOT_STRIP =3D True
 INHIBIT_PACKAGE_DEBUG_SPLIT =3D "1"
 INSANE_SKIP:${PN}-dev =3D "arch"
=20
--=20
2.25.1

