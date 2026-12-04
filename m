Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.557.1796401007977807740
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:16:48 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 00B3640A3F;
	Fri,  4 Dec 2026 16:16:47 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id hpigirdReIY5; Fri,  4 Dec 2026 16:16:46 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id CA5CD40865;
	Fri,  4 Dec 2026 16:16:45 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 0BF1A17622B;
	Fri,  4 Dec 2026 11:16:45 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] ti-test: remove pulseaudio-misc
Date: Fri,  4 Dec 2026 11:16:44 -0500
Message-Id: <20261204161644.45713-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:16:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20605
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

OE-Core dropped pulseaudio in [1] as everyone has migrated to
pipewire and pulseaudio is no longer being actively developed.

Unless meta-ti-test adds a local copy of pulseaudio recipe,
remove the dependency on pulseaudio-misc. Otherwise, the
corresponding tests need to be converted to pipewire.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D808a96e7e=
6b8ca182b26d4f8f583649f980f86e7

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-ti-test/recipes-core/packagegroups/ti-test.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta-ti-test/recipes-core/packagegroups/ti-test.bb b/meta-ti=
-test/recipes-core/packagegroups/ti-test.bb
index 1f545326..0688900d 100644
--- a/meta-ti-test/recipes-core/packagegroups/ti-test.bb
+++ b/meta-ti-test/recipes-core/packagegroups/ti-test.bb
@@ -63,7 +63,6 @@ TI_TEST_BASE:append:armv7ve =3D " \
=20
 TI_TEST_AUDIO =3D "\
     alsa-utils \
-    pulseaudio-misc \
 "
=20
 TI_TEST_EXTRAS_OPENCL =3D " \
--=20
2.35.3

