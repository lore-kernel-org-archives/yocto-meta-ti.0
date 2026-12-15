Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3878.1797363575957212065
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:39:36 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 4D3CC40A47;
	Tue, 15 Dec 2026 19:39:35 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id EozNtyC04LhB; Tue, 15 Dec 2026 19:39:35 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 163A840761;
	Tue, 15 Dec 2026 19:39:33 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id BF77D1643FF;
	Tue, 15 Dec 2026 14:39:32 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: Ryan Eatmon <reatmon@ti.com>,
	"Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH v2] layer.conf, dynamic-recipes: update for meta-tpm name
Date: Tue, 15 Dec 2026 14:39:32 -0500
Message-Id: <20261215193932.1613277-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:39:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20644
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

As meta-tpm layer of meta-security went ahead with a slightly
different name from what we expected [1].

[1] https://git.yoctoproject.org/meta-security/commit/?id=3D9b3065dd5e9c8=
4b471f9c4c01379b1f38e466661

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
v2 - add commit link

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

