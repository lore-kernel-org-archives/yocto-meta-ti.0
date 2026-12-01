Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19122.1796152482743298787
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 11:14:43 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id A71EF40B96;
	Tue,  1 Dec 2026 19:14:41 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id SIPzG7YtqtDg; Tue,  1 Dec 2026 19:14:41 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 7360040760;
	Tue,  1 Dec 2026 19:14:40 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 8DB2E165FCB;
	Tue,  1 Dec 2026 14:14:39 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][RFC PATCH] meta-ti-bsp: migrate to the new layer config format
Date: Tue,  1 Dec 2026 14:14:26 -0500
Message-Id: <20261201191426.56882-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 19:14:48 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20590
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

The new layer configuration format being introduced in "garburn" release =
series
simplifies and changes how layer gets set up, by making things more autom=
ated,
predictable, but also more restrictive.

* There's a limited pre-defined set of variables that can be set or chang=
ed
  inside the layer.conf
* Arbitrary variables can be set in the layervars.conf, but those are loc=
al
  to the corresponding layer only
* Dynamic layers are handled automatically, but the directory got renamed=
 to
  dynamic-recipes/
* Layer-specific HOSTTOOLS adjustments need to be converted to recipe-spe=
cific
  RECIPE_HOSTTOOLS
* Layer priorities are dropped
* Layer names are also being standardized to some degree

With these changes and restrictions we no longer can automatically and gl=
obally
set a common deploy location for images and sdks via TI_COMMON_DEPLOY. In=
stead,
we can make k3r5 packages deploy their artifacts inside the main Linux TM=
PDIR
deploy/ location. The previous behavior can be emulated from either local=
.conf
or distro.conf if required.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
A few caveats:

* bitbake and oe-core have corresponding changes in master-next, merging =
to
  master in coming days
* Since these are breaking changes, all other layers will need similar up=
dates,
  but Richard had initial stabs at meta-arm, meta-virt, meta-oe and meta-=
yocto
  in his experimental-layers repo
* Only meta-ti-bsp has been updated so far, as a proof of concept
* Hence, very basic testing of meta-ti-bsp (with oe-core and meta-arm) wa=
s done
  by combining above requirements building for a couple of machines
* No distro builds were done
* No dynamic layers were tested
* This is not backward compatible with wrynose and blacksail and meta-ti =
has
  no separate branch for blacksail

 meta-ti-bsp/classes/ti-secdev.bbclass         |  2 +
 meta-ti-bsp/conf/layer.conf                   | 53 ++++---------------
 meta-ti-bsp/conf/layervars.conf               |  6 +++
 meta-ti-bsp/conf/multiconfig/k3r5.conf        |  4 +-
 .../pipewire/pipewire-ti.inc                  |  0
 .../am62dxx-evm/90-pipewire-sink.conf         |  0
 .../am62dxx-evm/91-pipewire-source.conf       |  0
 .../am62dxx-evm/92-pipewire-defaults.conf     |  0
 .../pipewire/pipewire_%.bbappend              |  0
 .../recipes-bsp/u-boot/u-boot-ti-%.bbappend   |  0
 .../packagegroup-ti-core-initramfs.bbappend   |  0
 .../initramfs-module-luks-ftpm/luksftpm       |  0
 .../initramfs-module-luks-ftpm_1.0.bb         |  0
 .../packagegroup-ti-core-initramfs.bbappend   |  0
 .../initramfs/ti-core-initramfs.bbappend      |  0
 .../conf/include/dm-verity-upstream.inc       |  0
 .../udev/udev-aragoconf_%.bbappend            |  0
 .../udev/udev-extraconf_%.bbappend            |  0
 .../recipes-kernel/linux/files/dm-verity.cfg  |  0
 .../linux/linux-ti-staging_%.bbappend         |  0
 .../initramfs/ti-core-initramfs.bbappend      |  0
 21 files changed, 21 insertions(+), 44 deletions(-)
 create mode 100644 meta-ti-bsp/conf/layervars.conf
 rename meta-ti-bsp/{dynamic-layers/multimedia-layer =3D> dynamic-recipes=
/meta-oe-multimedia}/recipes-multimedia/pipewire/pipewire-ti.inc (100%)
 rename meta-ti-bsp/{dynamic-layers/multimedia-layer =3D> dynamic-recipes=
/meta-oe-multimedia}/recipes-multimedia/pipewire/pipewire/am62dxx-evm/90-=
pipewire-sink.conf (100%)
 rename meta-ti-bsp/{dynamic-layers/multimedia-layer =3D> dynamic-recipes=
/meta-oe-multimedia}/recipes-multimedia/pipewire/pipewire/am62dxx-evm/91-=
pipewire-source.conf (100%)
 rename meta-ti-bsp/{dynamic-layers/multimedia-layer =3D> dynamic-recipes=
/meta-oe-multimedia}/recipes-multimedia/pipewire/pipewire/am62dxx-evm/92-=
pipewire-defaults.conf (100%)
 rename meta-ti-bsp/{dynamic-layers/multimedia-layer =3D> dynamic-recipes=
/meta-oe-multimedia}/recipes-multimedia/pipewire/pipewire_%.bbappend (100=
%)
 rename meta-ti-bsp/{dynamic-layers/openembedded-layer =3D> dynamic-recip=
es/meta-oe}/recipes-bsp/u-boot/u-boot-ti-%.bbappend (100%)
 rename meta-ti-bsp/{dynamic-layers/openembedded-layer =3D> dynamic-recip=
es/meta-oe}/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend =
(100%)
 rename meta-ti-bsp/{dynamic-layers/tpm-layer =3D> dynamic-recipes/meta-s=
ecurity-tpm}/recipes-ti/initramfs/initramfs-module-luks-ftpm/luksftpm (10=
0%)
 rename meta-ti-bsp/{dynamic-layers/tpm-layer =3D> dynamic-recipes/meta-s=
ecurity-tpm}/recipes-ti/initramfs/initramfs-module-luks-ftpm_1.0.bb (100%=
)
 rename meta-ti-bsp/{dynamic-layers/tpm-layer =3D> dynamic-recipes/meta-s=
ecurity-tpm}/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend=
 (100%)
 rename meta-ti-bsp/{dynamic-layers/tpm-layer =3D> dynamic-recipes/meta-s=
ecurity-tpm}/recipes-ti/initramfs/ti-core-initramfs.bbappend (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/conf/include/dm-verity-upstream.inc (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/recipes-core/udev/udev-aragoconf_%.bbappend (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/recipes-core/udev/udev-extraconf_%.bbappend (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/recipes-kernel/linux/files/dm-verity.cfg (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/recipes-kernel/linux/linux-ti-staging_%.bbappend (100%)
 rename meta-ti-bsp/{dynamic-layers/security-layer =3D> dynamic-recipes/m=
eta-security}/recipes-ti/initramfs/ti-core-initramfs.bbappend (100%)

diff --git a/meta-ti-bsp/classes/ti-secdev.bbclass b/meta-ti-bsp/classes/=
ti-secdev.bbclass
index 226e154d..e8cda2a2 100644
--- a/meta-ti-bsp/classes/ti-secdev.bbclass
+++ b/meta-ti-bsp/classes/ti-secdev.bbclass
@@ -16,5 +16,7 @@ TI_SECURE_DEV_PKG:ti33x =3D "${TI_SECURE_DEV_PKG_CAT}/a=
m3x"
 TI_SECURE_DEV_PKG:ti43x =3D "${TI_SECURE_DEV_PKG_CAT}/am4x"
 TI_SECURE_DEV_PKG:am57xx =3D "${TI_SECURE_DEV_PKG_AUTO}/am5x"
=20
+RECIPE_HOSTTOOLS +=3D "truncate"
+
 # The SECDEV scripts may need their own location provided through the en=
vironment
 export TI_SECURE_DEV_PKG
diff --git a/meta-ti-bsp/conf/layer.conf b/meta-ti-bsp/conf/layer.conf
index 97aa97da..ad50f7f0 100644
--- a/meta-ti-bsp/conf/layer.conf
+++ b/meta-ti-bsp/conf/layer.conf
@@ -1,52 +1,19 @@
-# We have a conf and classes directory, append to BBPATH
-BBPATH .=3D ":${LAYERDIR}"
+LAYERNAME =3D "meta-ti-bsp"
+LAYERVERSION =3D "2"
+LAYERSERIES_COMPAT =3D "garburn"
=20
-# We have a recipes directory, add to BBFILES
-BBFILES +=3D "${LAYERDIR}/recipes*/*/*.bb ${LAYERDIR}/recipes*/*/*.bbapp=
end"
-
-BBFILE_COLLECTIONS +=3D "meta-ti-bsp"
-BBFILE_PATTERN_meta-ti-bsp :=3D "^${LAYERDIR}/"
-BBFILE_PRIORITY_meta-ti-bsp =3D "6"
-
-LAYERSERIES_COMPAT_meta-ti-bsp =3D "wrynose blacksail"
-
-LICENSE_PATH +=3D "${LAYERDIR}/licenses"
-
-LAYERDEPENDS_meta-ti-bsp =3D " \
-    core \
+LAYERDEPENDS =3D " \
+    oe-core \
     meta-arm \
 "
=20
-LAYERRECOMMENDS_meta-ti-bsp =3D " \
-    multimedia-layer \
-    openembedded-layer \
-    tpm-layer \
-    security \
-"
-
-BBFILES_DYNAMIC +=3D " \
-    multimedia-layer:${LAYERDIR}/dynamic-layers/multimedia-layer/recipes=
*/*/*.bbappend \
-    openembedded-layer:${LAYERDIR}/dynamic-layers/openembedded-layer/rec=
ipes*/*/*.bbappend \
-    tpm-layer:${LAYERDIR}/dynamic-layers/tpm-layer/recipes*/*/*.bb \
-    tpm-layer:${LAYERDIR}/dynamic-layers/tpm-layer/recipes*/*/*.bbappend=
 \
-    security:${LAYERDIR}/dynamic-layers/security-layer/recipes*/*/*.bb \
-    security:${LAYERDIR}/dynamic-layers/security-layer/recipes*/*/*.bbap=
pend \
+LAYERRECOMMENDS =3D " \
+    meta-oe \
+    meta-oe-multimedia \
+    meta-security \
+    meta-security-tpm \
 "
=20
 SIGGEN_EXCLUDERECIPES_ABISAFE +=3D " \
     mesa-pvr \
 "
-
-HOSTTOOLS_NONFATAL +=3D "truncate xxd comm"
-
-TI_COMMON_DEPLOY ?=3D "${TOPDIR}/deploy-ti"
-DEPLOY_DIR_IMAGE:ti-soc =3D "${TI_COMMON_DEPLOY}/images/${MACHINE}"
-SDK_DEPLOY:ti-soc =3D "${TI_COMMON_DEPLOY}/sdk"
-PSEUDO_IGNORE_PATHS:append:ti-soc =3D ",${TI_COMMON_DEPLOY}"
-BB_BASEHASH_IGNORE_VARS:append:ti-soc =3D " TI_COMMON_DEPLOY"
-SPDX_DEPLOY_SBOM_NAME:ti-soc =3D "sbom/${PN}-deploy-sbom"
-
-MIRRORS +=3D " \
-    git://git.ti.com/.* git://github.com/TexasInstruments/BASENAME;proto=
col=3Dhttps \
-    gitsm://git.ti.com/.* gitsm://github.com/TexasInstruments/BASENAME;p=
rotocol=3Dhttps \
-"
diff --git a/meta-ti-bsp/conf/layervars.conf b/meta-ti-bsp/conf/layervars=
.conf
new file mode 100644
index 00000000..39f0587f
--- /dev/null
+++ b/meta-ti-bsp/conf/layervars.conf
@@ -0,0 +1,6 @@
+LICENSE_PATH +=3D "${LAYERDIR_meta-ti-bsp}/licenses"
+
+MIRRORS +=3D " \
+    git://git.ti.com/.* git://github.com/TexasInstruments/BASENAME;proto=
col=3Dhttps \
+    gitsm://git.ti.com/.* gitsm://github.com/TexasInstruments/BASENAME;p=
rotocol=3Dhttps \
+"
diff --git a/meta-ti-bsp/conf/multiconfig/k3r5.conf b/meta-ti-bsp/conf/mu=
lticonfig/k3r5.conf
index e415c939..1ee864ea 100644
--- a/meta-ti-bsp/conf/multiconfig/k3r5.conf
+++ b/meta-ti-bsp/conf/multiconfig/k3r5.conf
@@ -1,6 +1,8 @@
 MAINMACHINE :=3D "${MACHINE}"
+MAIN_DEPLOY_DIR :=3D "${DEPLOY_DIR}"
=20
-DEPLOY_DIR_IMAGE:k3r5 =3D "${TI_COMMON_DEPLOY}/images/${MAINMACHINE}"
+DEPLOY_DIR_IMAGE:k3r5 =3D "${MAIN_DEPLOY_DIR}/images/${MAINMACHINE}"
+SDK_DEPLOY:k3r5 =3D "${MAIN_DEPLOY_DIR}/sdk"
=20
 MACHINE:append =3D "-k3r5"
 TCLIBC =3D "baremetal"
diff --git a/meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimed=
ia/pipewire/pipewire-ti.inc b/meta-ti-bsp/dynamic-recipes/meta-oe-multime=
dia/recipes-multimedia/pipewire/pipewire-ti.inc
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimedi=
a/pipewire/pipewire-ti.inc
rename to meta-ti-bsp/dynamic-recipes/meta-oe-multimedia/recipes-multimed=
ia/pipewire/pipewire-ti.inc
diff --git a/meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/90-pipewire-sink.conf b/meta-ti-bsp/dyna=
mic-recipes/meta-oe-multimedia/recipes-multimedia/pipewire/pipewire/am62d=
xx-evm/90-pipewire-sink.conf
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimedi=
a/pipewire/pipewire/am62dxx-evm/90-pipewire-sink.conf
rename to meta-ti-bsp/dynamic-recipes/meta-oe-multimedia/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/90-pipewire-sink.conf
diff --git a/meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/91-pipewire-source.conf b/meta-ti-bsp/dy=
namic-recipes/meta-oe-multimedia/recipes-multimedia/pipewire/pipewire/am6=
2dxx-evm/91-pipewire-source.conf
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimedi=
a/pipewire/pipewire/am62dxx-evm/91-pipewire-source.conf
rename to meta-ti-bsp/dynamic-recipes/meta-oe-multimedia/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/91-pipewire-source.conf
diff --git a/meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/92-pipewire-defaults.conf b/meta-ti-bsp/=
dynamic-recipes/meta-oe-multimedia/recipes-multimedia/pipewire/pipewire/a=
m62dxx-evm/92-pipewire-defaults.conf
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimedi=
a/pipewire/pipewire/am62dxx-evm/92-pipewire-defaults.conf
rename to meta-ti-bsp/dynamic-recipes/meta-oe-multimedia/recipes-multimed=
ia/pipewire/pipewire/am62dxx-evm/92-pipewire-defaults.conf
diff --git a/meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimed=
ia/pipewire/pipewire_%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-oe-mul=
timedia/recipes-multimedia/pipewire/pipewire_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/multimedia-layer/recipes-multimedi=
a/pipewire/pipewire_%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-oe-multimedia/recipes-multimed=
ia/pipewire/pipewire_%.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-bsp/u-=
boot/u-boot-ti-%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-oe/recipes-b=
sp/u-boot/u-boot-ti-%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-bsp/u-b=
oot/u-boot-ti-%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-t=
i-%.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-ti/ini=
tramfs/packagegroup-ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-reci=
pes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-ti/init=
ramfs/packagegroup-ti-core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packag=
egroup-ti-core-initramfs.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/in=
itramfs-module-luks-ftpm/luksftpm b/meta-ti-bsp/dynamic-recipes/meta-secu=
rity-tpm/recipes-ti/initramfs/initramfs-module-luks-ftpm/luksftpm
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ini=
tramfs-module-luks-ftpm/luksftpm
rename to meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initra=
mfs/initramfs-module-luks-ftpm/luksftpm
diff --git a/meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/in=
itramfs-module-luks-ftpm_1.0.bb b/meta-ti-bsp/dynamic-recipes/meta-securi=
ty-tpm/recipes-ti/initramfs/initramfs-module-luks-ftpm_1.0.bb
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ini=
tramfs-module-luks-ftpm_1.0.bb
rename to meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initra=
mfs/initramfs-module-luks-ftpm_1.0.bb
diff --git a/meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/pa=
ckagegroup-ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-=
security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/pac=
kagegroup-ti-core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initra=
mfs/packagegroup-ti-core-initramfs.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ti=
-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security-tpm/=
recipes-ti/initramfs/ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ti-=
core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initra=
mfs/ti-core-initramfs.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/conf/include/dm-ve=
rity-upstream.inc b/meta-ti-bsp/dynamic-recipes/meta-security/conf/includ=
e/dm-verity-upstream.inc
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/conf/include/dm-ver=
ity-upstream.inc
rename to meta-ti-bsp/dynamic-recipes/meta-security/conf/include/dm-verit=
y-upstream.inc
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/=
udev-aragoconf_%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security/rec=
ipes-core/udev/udev-aragoconf_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/u=
dev-aragoconf_%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/ude=
v-aragoconf_%.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/=
udev-extraconf_%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security/rec=
ipes-core/udev/udev-extraconf_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/u=
dev-extraconf_%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/ude=
v-extraconf_%.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/lin=
ux/files/dm-verity.cfg b/meta-ti-bsp/dynamic-recipes/meta-security/recipe=
s-kernel/linux/files/dm-verity.cfg
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/linu=
x/files/dm-verity.cfg
rename to meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/=
files/dm-verity.cfg
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/lin=
ux/linux-ti-staging_%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-securit=
y/recipes-kernel/linux/linux-ti-staging_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/linu=
x/linux-ti-staging_%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/=
linux-ti-staging_%.bbappend
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-ti/initram=
fs/ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security=
/recipes-ti/initramfs/ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-ti/initramf=
s/ti-core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/=
ti-core-initramfs.bbappend
--=20
2.35.3

