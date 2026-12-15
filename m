Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102722.1797349012370858443
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:36:52 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 7CF8840A47;
	Tue, 15 Dec 2026 15:36:51 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id OflDSnGc7-WU; Tue, 15 Dec 2026 15:36:51 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 532AB407E5;
	Tue, 15 Dec 2026 15:36:50 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id ED6D91643FF;
	Tue, 15 Dec 2026 10:36:49 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [wrynose][PATCH] layer: prepend github to MIRRORS
Date: Tue, 15 Dec 2026 10:36:49 -0500
Message-Id: <20261215153649.1608700-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:37:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20630
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

Appending our github mirror to the MIRRORS list used to work fine
until Yocto Project autobuilder started building meta-ti and also
mirroring corresponding tarballs. As YP source mirror is listed
earlier, once a mirrored tarball of one of our repos becomes
outdated, bitbake will no longer fall back to our github mirror.
Instead of appending it to the MIRRORS list, we need to prepend
it to ensure latest sources are fetched, when git.ti.com becomes
unavailable.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-ti-bsp/conf/layer.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-ti-bsp/conf/layer.conf b/meta-ti-bsp/conf/layer.conf
index 0aaf0138..ba4e9101 100644
--- a/meta-ti-bsp/conf/layer.conf
+++ b/meta-ti-bsp/conf/layer.conf
@@ -46,7 +46,7 @@ SDK_DEPLOY:ti-soc =3D "${TI_COMMON_DEPLOY}/sdk"
 PSEUDO_IGNORE_PATHS:append:ti-soc =3D ",${TI_COMMON_DEPLOY}"
 BB_BASEHASH_IGNORE_VARS:append:ti-soc =3D " TI_COMMON_DEPLOY"
=20
-MIRRORS +=3D " \
+MIRRORS =3D+ " \
     git://git.ti.com/.* git://github.com/TexasInstruments/BASENAME;proto=
col=3Dhttps \
     gitsm://git.ti.com/.* gitsm://github.com/TexasInstruments/BASENAME;p=
rotocol=3Dhttps \
 "
--=20
2.25.1

