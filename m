Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.249.1796492229829437709
 for <meta-ti@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 09:37:10 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 1C5AD40B66;
	Sat,  5 Dec 2026 17:37:09 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id UK4sBsShPIwk; Sat,  5 Dec 2026 17:37:09 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id DBBCE4086E;
	Sat,  5 Dec 2026 17:37:07 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 81A2317622B;
	Sat,  5 Dec 2026 12:37:07 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-ti@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] meta-ti-test: also update dynamic layers
Date: Sat,  5 Dec 2026 12:37:06 -0500
Message-Id: <20261205173706.3173-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Sat, 05 Dec 2026 17:37:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20609
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

As part of the migration to the new layer configuration format,
also need to update dynamic layers:
* Use unified layer names
* Move to dynamic-recipes/

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 .../flutter/flutter-samples-material-3-demo-ti.inc                | 0
 .../flutter/flutter-samples-material-3-demo_%.bbappend            | 0
 .../recipes-graphics/flutter/flutter-wayland-client-ti.inc        | 0
 .../recipes-graphics/flutter/flutter-wayland-client_%.bbappend    | 0
 .../flutter/0001-message_codec.h-Include-cstdint-lib.patch        | 0
 .../meta-qt6}/recipes-core/packagegroups/ti-test.bbappend         | 0
 6 files changed, 0 insertions(+), 0 deletions(-)
 rename meta-ti-test/{dynamic-layers/flutter-layer =3D> dynamic-recipes/m=
eta-flutter}/recipes-graphics/flutter/flutter-samples-material-3-demo-ti.=
inc (100%)
 rename meta-ti-test/{dynamic-layers/flutter-layer =3D> dynamic-recipes/m=
eta-flutter}/recipes-graphics/flutter/flutter-samples-material-3-demo_%.b=
bappend (100%)
 rename meta-ti-test/{dynamic-layers/flutter-layer =3D> dynamic-recipes/m=
eta-flutter}/recipes-graphics/flutter/flutter-wayland-client-ti.inc (100%=
)
 rename meta-ti-test/{dynamic-layers/flutter-layer =3D> dynamic-recipes/m=
eta-flutter}/recipes-graphics/flutter/flutter-wayland-client_%.bbappend (=
100%)
 rename meta-ti-test/{dynamic-layers/flutter-layer =3D> dynamic-recipes/m=
eta-flutter}/recipes-graphics/flutter/flutter/0001-message_codec.h-Includ=
e-cstdint-lib.patch (100%)
 rename meta-ti-test/{dynamic-layers/qt6-layer =3D> dynamic-recipes/meta-=
qt6}/recipes-core/packagegroups/ti-test.bbappend (100%)

diff --git a/meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/f=
lutter/flutter-samples-material-3-demo-ti.inc b/meta-ti-test/dynamic-reci=
pes/meta-flutter/recipes-graphics/flutter/flutter-samples-material-3-demo=
-ti.inc
similarity index 100%
rename from meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/fl=
utter/flutter-samples-material-3-demo-ti.inc
rename to meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flut=
ter/flutter-samples-material-3-demo-ti.inc
diff --git a/meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/f=
lutter/flutter-samples-material-3-demo_%.bbappend b/meta-ti-test/dynamic-=
recipes/meta-flutter/recipes-graphics/flutter/flutter-samples-material-3-=
demo_%.bbappend
similarity index 100%
rename from meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/fl=
utter/flutter-samples-material-3-demo_%.bbappend
rename to meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flut=
ter/flutter-samples-material-3-demo_%.bbappend
diff --git a/meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/f=
lutter/flutter-wayland-client-ti.inc b/meta-ti-test/dynamic-recipes/meta-=
flutter/recipes-graphics/flutter/flutter-wayland-client-ti.inc
similarity index 100%
rename from meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/fl=
utter/flutter-wayland-client-ti.inc
rename to meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flut=
ter/flutter-wayland-client-ti.inc
diff --git a/meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/f=
lutter/flutter-wayland-client_%.bbappend b/meta-ti-test/dynamic-recipes/m=
eta-flutter/recipes-graphics/flutter/flutter-wayland-client_%.bbappend
similarity index 100%
rename from meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/fl=
utter/flutter-wayland-client_%.bbappend
rename to meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flut=
ter/flutter-wayland-client_%.bbappend
diff --git a/meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/f=
lutter/flutter/0001-message_codec.h-Include-cstdint-lib.patch b/meta-ti-t=
est/dynamic-recipes/meta-flutter/recipes-graphics/flutter/flutter/0001-me=
ssage_codec.h-Include-cstdint-lib.patch
similarity index 100%
rename from meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/fl=
utter/flutter/0001-message_codec.h-Include-cstdint-lib.patch
rename to meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flut=
ter/flutter/0001-message_codec.h-Include-cstdint-lib.patch
diff --git a/meta-ti-test/dynamic-layers/qt6-layer/recipes-core/packagegr=
oups/ti-test.bbappend b/meta-ti-test/dynamic-recipes/meta-qt6/recipes-cor=
e/packagegroups/ti-test.bbappend
similarity index 100%
rename from meta-ti-test/dynamic-layers/qt6-layer/recipes-core/packagegro=
ups/ti-test.bbappend
rename to meta-ti-test/dynamic-recipes/meta-qt6/recipes-core/packagegroup=
s/ti-test.bbappend
--=20
2.35.3

