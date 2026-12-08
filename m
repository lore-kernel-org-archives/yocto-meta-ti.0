Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8585.1796721881931553988
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 01:24:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@e-labworks-com.20260707.gappssmtp.com header.s=20260707 header.b=LEvFhywG;
 spf=none, err=permanent DNS error (domain: e-labworks.com, ip: 74.125.82.176, mailfrom: sergio.prado@e-labworks.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso6563621eec.1
        for <meta-ti@lists.yoctoproject.org>; Tue, 08 Dec 2026 01:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1796721881; x=1797326681; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSG+yKyRHUv+dxnUKzy9gshCCWNQllp+PgaBaZHRVYU=;
        b=LEvFhywGleMNNg9Ku6UOh53v/cUN03v0Hiuo9eAakYfqkvxaYFON9s/wrzLtsyTnJI
         QpzhXvf2l0FcyB29MJ9io/dwviDEYgxpIYfFcofDraQxVjkMp2rejhJHKosBYBKGl8zi
         2ecyKJZ0WUulc4EBkStJJQqgg6u/a1ddrYqa0CNltmATAyLlzyENq6yi13y8kEpWC0mZ
         VjD2HjLPZOVsdhKhm2fqtLUvxXrdgN0VolEhR5dAFUf/gG6jhhMXsXggqqYwKI8KEbQm
         IuQhmzxDvULX2k1YaiULpaiJm8Xwe3CQ3iveTRVYBp1i29XnNgumg5nPadjaWqy75vvF
         y3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721881; x=1797326681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSG+yKyRHUv+dxnUKzy9gshCCWNQllp+PgaBaZHRVYU=;
        b=yomdM+S+x331bRU86zwNqNhHX1WhWRYVa99NEP77zk/6g278c4Xp6ZQDpzGYXTm5Ok
         JyUmIYy7imudn0UEq//wJS8QHkW1LPTDBD2EppBImvWTFkdC4n7HQqSjLXoAnzrO5Nl+
         XzYMez6KQv3enPB77+3rPRRHUun+M3544YyhB0u5Phfa1dr49aQLtG9GgChx+BXvg21g
         i+EKcl3+RxkbI1aLJYjGZelTSqO+JxUJSMHpzeE/zPq237JhiIo7xqfQRzIdisXohGYU
         tyvtyrpHlGebIXShv9z+csqMGuXvcnh4jULvl6tNi/+b/VMZqFBAoWAs6Bjd23MTh0Oz
         of+A==
X-Gm-Message-State: AB4q+uHab9EyUmT7Hg9+csHEcKOCbwBEPVQEw3a+2bdgzQclSzY2Wc4M
	pOpBp92j+RE+YhVzUjWlCtHoiut//Aii8bim7PexT5tSmtPA47xI1wKRKiQ4n4CKsYs0EHE42PS
	xZ1Lx
X-Gm-Gg: AZFdTZcaTRFBrIDJFBV6wpvuG+ZOxDDEXUfbpovN/k5n8dxCt6TT7r4Huf2iCeGI5CG
	Wdi5rweJgSD3+bYUQLktCG1z9QR3E2eXnJCN4Nw/ibNWJMIFnaaR1ij9shBQpam5rMwEAvgNk4F
	tk4JVN0TXKcfv3j9WKPEHtTYrTK+o2+IUlVCOPkfLTTYy4EQ52o++JrlIe9EoDNpq7PUiLii7N5
	Jixd9fsdadKRO2rn828+FIc1MypXrXdJcavjYHBmcaOx6xBNWS3UDSvGeq4Fpftdf5yBkPhIayo
	VnpqbCEn3+ZDvjP7WpwHuqCj5EJhxR/dlxnjDOLLKGU0FwoICtNzMIDa2wKE+dDQeISsAg1l3Hu
	12FksbSnKx+9/PXounZQs2HsQ7SubcVcUSaLfyaH/CjZjNX47HiA+MarxUFEjy4q3grdMy9arqV
	PG/HbusdCnwOosJ4MopoCa3UDQcY0ORl9ucvHPRu4t/Ai6x+x9/ZYEpI8nJiVGdPSiJsfeaJt29
	DAcbRkozhjiXIIw9atm9XdIH+2iiBMxShVBSAnS5IMfnSzZbK+l+83inix4PocJsuwx1chEz58v
	rIQIVWYIkZaz6roVyBsK/6EiBG79du9ISnCED74CaB4nz4QpkA+4jwDrtFnW/uR1xs4Ods3kgPD
	iR0cIX/2wfK4eoyST
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr12779308eec.10.1796721881053;
        Tue, 08 Dec 2026 01:24:41 -0800 (PST)
Return-Path: <sergio.prado@e-labworks.com>
Received: from desktop.. ([2804:7f0:6401:ff58:c81:a038:e89e:5651])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm51726672eec.1.2026.12.08.01.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:24:40 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: meta-ti@lists.yoctoproject.org
Cc: Ryan Eatmon <reatmon@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	Sergio Prado <sergio.prado@e-labworks.com>
Subject: [master][PATCH] meta-ti-bsp: move udev-aragoconf bbappend to meta-arago-distro dynamic layer
Date: Tue,  8 Dec 2026 06:24:33 -0300
Message-Id: <20261208092433.1002029-1-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 08 Dec 2026 09:24:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20611
Content-Type: text/plain; charset="utf-8"

The udev-aragoconf recipe is provided by meta-arago-distro, but its
bbappend lives in the security-layer dynamic layer, which is active
whenever meta-security is present. Any build that includes meta-security
without meta-arago-distro fails to parse, because bitbake treats a
bbappend without a matching recipe as a fatal error:

  ERROR: No recipes in default available for:
    .../meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend

Move the bbappend to a dynamic layer for meta-arago-distro, so that it is
only parsed when the recipe exists. The append only acts when
DM_VERITY_IMAGE is set, so it does not depend on meta-security itself.

Fixes: dab5a7dbc0ba ("REAPPLY: dm-verity-upstream: Add dynamic layer for meta-security dm-verity")
Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
---
The same issue exists on wrynose, so please consider it for that branch
as well. On master-wip, the append moved to
dynamic-recipes/meta-security/ with the new layer config format, and it
needs the same change there.

An alternative would be to carry this bbappend in meta-arago-distro
itself, since it only touches an Arago recipe.

 check_yocto_rules.json                                          | 2 +-
 meta-ti-bsp/conf/layer.conf                                     | 1 +
 .../recipes-core/udev/udev-aragoconf_%.bbappend                 | 0
 3 files changed, 2 insertions(+), 1 deletion(-)
 rename meta-ti-bsp/dynamic-layers/{security-layer => meta-arago-distro}/recipes-core/udev/udev-aragoconf_%.bbappend (100%)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index 5f67f7b3bdc9..1cde7826e8c4 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -24,7 +24,7 @@
             "meta-ti-bsp/recipes-security/optee/optee-%.bbappend",
             "meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-bsp/u-boot/u-boot-ti-%.bbappend",
             "meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend",
+            "meta-ti-bsp/dynamic-layers/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-extraconf_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/linux/linux-ti-staging_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-ti/initramfs/ti-core-initramfs.bbappend",
diff --git a/meta-ti-bsp/conf/layer.conf b/meta-ti-bsp/conf/layer.conf
index 97aa97da921c..2e0fd850f118 100644
--- a/meta-ti-bsp/conf/layer.conf
+++ b/meta-ti-bsp/conf/layer.conf
@@ -31,6 +31,7 @@ BBFILES_DYNAMIC += " \
     tpm-layer:${LAYERDIR}/dynamic-layers/tpm-layer/recipes*/*/*.bbappend \
     security:${LAYERDIR}/dynamic-layers/security-layer/recipes*/*/*.bb \
     security:${LAYERDIR}/dynamic-layers/security-layer/recipes*/*/*.bbappend \
+    meta-arago-distro:${LAYERDIR}/dynamic-layers/meta-arago-distro/recipes*/*/*.bbappend \
 "
 
 SIGGEN_EXCLUDERECIPES_ABISAFE += " \
diff --git a/meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend b/meta-ti-bsp/dynamic-layers/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend
rename to meta-ti-bsp/dynamic-layers/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend
-- 
2.34.1

