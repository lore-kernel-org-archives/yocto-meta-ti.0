Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3659.1797363028044952660
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:30:28 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id D630840A47;
	Tue, 15 Dec 2026 19:30:26 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 3iSc_YLTzaU4; Tue, 15 Dec 2026 19:30:26 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 9AADD40761;
	Tue, 15 Dec 2026 19:30:24 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id 40F9B1643FF;
	Tue, 15 Dec 2026 14:30:24 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: Ryan Eatmon <reatmon@ti.com>,
	"Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] classes,conf: convert FIT image signing vars to boolean
Date: Tue, 15 Dec 2026 14:30:23 -0500
Message-Id: <20261215193023.1612635-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:30:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20640
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

OE-Core now expects FIT image signing vars to be boolean[1]

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Dbe37535d8=
2a91be42f04b69e4a131bb1f5ab9bc0

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-ti-bsp/classes/kernel-fitimage-legacyhs.bbclass |  6 +++---
 meta-ti-bsp/classes/uboot-sign-legacyhs.bbclass      | 10 +++++-----
 meta-ti-bsp/conf/machine/include/k3.inc              |  2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta-ti-bsp/classes/kernel-fitimage-legacyhs.bbclass b/meta-=
ti-bsp/classes/kernel-fitimage-legacyhs.bbclass
index 558e8954..962b5343 100644
--- a/meta-ti-bsp/classes/kernel-fitimage-legacyhs.bbclass
+++ b/meta-ti-bsp/classes/kernel-fitimage-legacyhs.bbclass
@@ -39,7 +39,7 @@ python __anonymous () {
         # Verified boot will sign the fitImage and append the public key=
 to
         # U-boot dtb. We ensure the U-Boot dtb is deployed before assemb=
ling
         # the fitImage:
-        if d.getVar('UBOOT_SIGN_ENABLE'):
+        if d.getBool('UBOOT_SIGN_ENABLE'):
             uboot_pn =3D d.getVar('PREFERRED_PROVIDER_u-boot') or 'u-boo=
t'
             d.appendVarFlag('do_assemble_fitimage', 'depends', ' %s:do_d=
eploy' % uboot_pn)
=20
@@ -320,7 +320,7 @@ EOF
 fitimage_emit_section_config() {
=20
 	conf_csum=3D${FITIMAGE_HASH_ALGO}
-	if [ -n "${UBOOT_SIGN_ENABLE}" ] ; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" =3D "True" ] ; then
 		conf_sign_keyname=3D"${UBOOT_SIGN_KEYNAME}"
 	fi
=20
@@ -686,7 +686,7 @@ fitimage_assemble() {
 	#
 	# Step 7: Sign the image and add public key to U-Boot dtb
 	#
-	if [ "x${UBOOT_SIGN_ENABLE}" =3D "x1" ] ; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" =3D "True" ] ; then
 		uboot-mkimage \
 			${@'-D "${UBOOT_MKIMAGE_DTCOPTS}"' if len('${UBOOT_MKIMAGE_DTCOPTS}')=
 else ''} \
 			-F -k "${UBOOT_SIGN_KEYDIR}" \
diff --git a/meta-ti-bsp/classes/uboot-sign-legacyhs.bbclass b/meta-ti-bs=
p/classes/uboot-sign-legacyhs.bbclass
index 102232b9..b028e4c5 100644
--- a/meta-ti-bsp/classes/uboot-sign-legacyhs.bbclass
+++ b/meta-ti-bsp/classes/uboot-sign-legacyhs.bbclass
@@ -7,7 +7,7 @@
 #   UBOOT_SIGN_KEYDIR =3D "/keys/directory"
 #   UBOOT_SIGN_KEYNAME =3D "dev" # keys name in keydir (eg. "dev.crt", "=
dev.key")
 #   UBOOT_MKIMAGE_DTCOPTS =3D "-I dts -O dtb -p 2000"
-#   UBOOT_SIGN_ENABLE =3D "1"
+#   UBOOT_SIGN_ENABLE =3D True
 #
 # As verified boot depends on fitImage generation, following is also req=
uired:
 #
@@ -32,7 +32,7 @@
 # For more details on signature process, please refer to U-Boot document=
ation.
=20
 # Signature activation.
-UBOOT_SIGN_ENABLE ?=3D "0"
+UBOOT_SIGN_ENABLE ?=3D False
=20
 # Default value for deployment filenames.
 UBOOT_DTB_IMAGE ?=3D "u-boot-${MACHINE}-${PV}-${PR}.dtb"
@@ -73,7 +73,7 @@ concat_dtb_helper() {
 }
=20
 concat_dtb() {
-	if [ "${UBOOT_SIGN_ENABLE}" =3D "1" -a "${PN}" =3D "${UBOOT_PN}" -a -n =
"${UBOOT_DTB_BINARY}" ]; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" =3D "True" -a "${PN}" =3D "${=
UBOOT_PN}" -a -n "${UBOOT_DTB_BINARY}" ]; then
 		mkdir -p ${DEPLOYDIR}
 		if [ -n "${UBOOT_CONFIG}" ]; then
 			for config in ${UBOOT_MACHINE}; do
@@ -104,7 +104,7 @@ install_helper() {
 }
=20
 do_install:append() {
-	if [ "${UBOOT_SIGN_ENABLE}" =3D "1" -a "${PN}" =3D "${UBOOT_PN}" -a -n =
"${UBOOT_DTB_BINARY}" ]; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" =3D "True" -a "${PN}" =3D "${=
UBOOT_PN}" -a -n "${UBOOT_DTB_BINARY}" ]; then
 		if [ -n "${UBOOT_CONFIG}" ]; then
 			for config in ${UBOOT_MACHINE}; do
 				cd ${B}/${config}
@@ -118,7 +118,7 @@ do_install:append() {
 }
=20
 python () {
-    if d.getVar('UBOOT_SIGN_ENABLE') =3D=3D '1' and d.getVar('PN') =3D=3D=
 d.getVar('UBOOT_PN') and d.getVar('UBOOT_DTB_BINARY'):
+    if d.getBool('UBOOT_SIGN_ENABLE') and d.getVar('PN') =3D=3D d.getVar=
('UBOOT_PN') and d.getVar('UBOOT_DTB_BINARY'):
         kernel_pn =3D d.getVar('PREFERRED_PROVIDER_virtual/kernel')
=20
         # Make "bitbake u-boot -cdeploy" deploys the signed u-boot.dtb
diff --git a/meta-ti-bsp/conf/machine/include/k3.inc b/meta-ti-bsp/conf/m=
achine/include/k3.inc
index 9f987f71..2779d7a0 100644
--- a/meta-ti-bsp/conf/machine/include/k3.inc
+++ b/meta-ti-bsp/conf/machine/include/k3.inc
@@ -20,7 +20,7 @@ SPL_BINARY =3D "tispl.bin"
 SPL_BINARYNAME =3D "tispl.bin"
 UBOOT_SUFFIX =3D "img"
=20
-FIT_KERNEL_SIGN_ENABLE =3D "1"
+FIT_KERNEL_SIGN_ENABLE =3D True
 FIT_KERNEL_SIGN_KEYNAME ?=3D "custMpk"
 FIT_KERNEL_SIGN_KEYDIR ?=3D "${TI_SECURE_DEV_PKG}/keys"
 UBOOT_MKIMAGE_DTCOPTS =3D "-I dts -O dtb"
--=20
2.25.1

