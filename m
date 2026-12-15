Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3805.1797363475675430230
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:37:56 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 8CE5940A47;
	Tue, 15 Dec 2026 19:37:54 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 8fYxrI8LLJKl; Tue, 15 Dec 2026 19:37:54 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 55B7A40761;
	Tue, 15 Dec 2026 19:37:52 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id 7C5D61643FF;
	Tue, 15 Dec 2026 14:37:51 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: Ryan Eatmon <reatmon@ti.com>,
	"Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] layer.conf, dynamic-recipes: update for meta-tpm name
Date: Tue, 15 Dec 2026 14:37:50 -0500
Message-Id: <20261215193750.1613124-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:38:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20643
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

As meta-tpm layer of meta-security went ahead with a slightly
different name from what we expected.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-ti-bsp/conf/layer.conf                                     | 2 +-
 .../recipes-ti/initramfs/initramfs-module-luks-ftpm/luksftpm    | 0
 .../recipes-ti/initramfs/initramfs-module-luks-ftpm_1.0.bb      | 0
 .../initramfs/packagegroup-ti-core-initramfs.bbappend           | 0
 .../recipes-ti/initramfs/ti-core-initramfs.bbappend             | 0
 5 files changed, 1 insertion(+), 1 deletion(-)
 rename meta-ti-bsp/dynamic-recipes/{meta-security-tpm =3D> meta-tpm}/rec=
ipes-ti/initramfs/initramfs-module-luks-ftpm/luksftpm (100%)
 rename meta-ti-bsp/dynamic-recipes/{meta-security-tpm =3D> meta-tpm}/rec=
ipes-ti/initramfs/initramfs-module-luks-ftpm_1.0.bb (100%)
 rename meta-ti-bsp/dynamic-recipes/{meta-security-tpm =3D> meta-tpm}/rec=
ipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend (100%)
 rename meta-ti-bsp/dynamic-recipes/{meta-security-tpm =3D> meta-tpm}/rec=
ipes-ti/initramfs/ti-core-initramfs.bbappend (100%)

diff --git a/meta-ti-bsp/conf/layer.conf b/meta-ti-bsp/conf/layer.conf
index ad50f7f0..a1abcc8d 100644
--- a/meta-ti-bsp/conf/layer.conf
+++ b/meta-ti-bsp/conf/layer.conf
@@ -11,7 +11,7 @@ LAYERRECOMMENDS =3D " \
     meta-oe \
     meta-oe-multimedia \
     meta-security \
-    meta-security-tpm \
+    meta-tpm \
 "
=20
 SIGGEN_EXCLUDERECIPES_ABISAFE +=3D " \
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/ini=
tramfs/initramfs-module-luks-ftpm/luksftpm b/meta-ti-bsp/dynamic-recipes/=
meta-tpm/recipes-ti/initramfs/initramfs-module-luks-ftpm/luksftpm
similarity index 100%
rename from meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/init=
ramfs/initramfs-module-luks-ftpm/luksftpm
rename to meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/initr=
amfs-module-luks-ftpm/luksftpm
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/ini=
tramfs/initramfs-module-luks-ftpm_1.0.bb b/meta-ti-bsp/dynamic-recipes/me=
ta-tpm/recipes-ti/initramfs/initramfs-module-luks-ftpm_1.0.bb
similarity index 100%
rename from meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/init=
ramfs/initramfs-module-luks-ftpm_1.0.bb
rename to meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/initr=
amfs-module-luks-ftpm_1.0.bb
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/ini=
tramfs/packagegroup-ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-reci=
pes/meta-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/init=
ramfs/packagegroup-ti-core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/packa=
gegroup-ti-core-initramfs.bbappend
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/ini=
tramfs/ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-tpm/=
recipes-ti/initramfs/ti-core-initramfs.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/init=
ramfs/ti-core-initramfs.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/ti-co=
re-initramfs.bbappend
--=20
2.25.1

