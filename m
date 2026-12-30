Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22297.1798661416845951911
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 12:10:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@e-labworks-com.20260707.gappssmtp.com header.s=20260707 header.b=K0WZ4xME;
 spf=none, err=permanent DNS error (domain: e-labworks.com, ip: 74.125.82.51, mailfrom: sergio.prado@e-labworks.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so5874974c88.1
        for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 12:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798661416; x=1799266216; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xzq8h4Lj5hfGtY5AgcN2xIFms3U+D6d9mgEftzN2v2I=;
        b=K0WZ4xMEPWk6ANePNaE9jkxs9U8zIOPr97i2YKOmZoI4zX/tJWBU2+5E6a6aCLUC6A
         rcf+Z9K2XP1L2Pc7jM7+EGZbOaO8G2UuvE+nj/qhFrH9e3oYP3+slqcoBe6rl2h4rml3
         w92Hq5rkRwkY0A0yscdU8t0jUc9Hkqc889DmMP0wnoSAIkoHxFxWqWuNwoCUHR/cEJIF
         PmQ78xi+lej/TKYmPjT+AdOht44rJzRt2p8rzHR9HcW5i60n00qZdEronqbFpwQJiX7Y
         PSvZoBNnW4+h+0Kemc3P3bVCDkN2B+3Q2ZYQK7es+xuY3WWftS7+qft4QQcaAgUe3hx7
         5OeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661416; x=1799266216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xzq8h4Lj5hfGtY5AgcN2xIFms3U+D6d9mgEftzN2v2I=;
        b=UZHLUELME0TlKs+2fsF08fq/T65iUtAjnn1HVW3U+EvGTeC0T9gSLko3Urm6bc2Mvy
         WieqyijuoOqLc0Bg79rWMS4y4bBpHQAnT1axj+HoqAStb1bxIKrULBaLSJXad2ls2kmN
         FXvqyQHl7E4vHOCPJJlvI72C7TM1dsUQAVsI6IT9HeUeNAk5A80Zke8ueo40n7+xOvL2
         WmtHNxokxWYIIbGi0n8B0IGjnGJ+2SImnkWJapUg3ejp4CHsLonyxp9qFoh6UOtdLOFE
         0krlFsS6igiGJkkh35DxOEZc9+8MkTwmeuTF1Kkpy8cvtoURCHTU36O45j+JZ8KNM2rF
         WywQ==
X-Gm-Message-State: AB4q+uFKxjHI+weomIr99qYBDspSXKpl+FrbotbHTpRru4CGrw+4aH6N
	kv7kKua4IoGluRtz2f1vqbawgMA4MX/OSoCDECGBdFyyNukhR23yUAV5Bg5nFu4+p9WMh9ju7oj
	2U/tg
X-Gm-Gg: AZFdTZdRpUHpUQgQ6kGFLjE3QmDf3/hwBd64si9sKuItYPGOkUsKPh8/Lj/bnBeM3AV
	0JzaQH3Cw4zXipWKfAfJ2sfyW841r4Ys21WmVXJYsvBXQk0bDKf4c577SNxO1EC1cX2IdfHi8Mn
	w4lOAlpLpv7Osv79nv2vRLoD0K/aPFdxSxoOO+ueqAu14l8d1L0zdIF48ByrfTbuL9oKNVJy1Ty
	Dl4Jd2nF8c0UB64aS3nMayvD4Z6xPV2ykLJEV2c+rOVOqQfoJI8VPGfLSuSEZZXE+yOGLa8cPhY
	YpyjoXm9Xo1bNmDGmgqzVn2UTb+Yim5QPzFr4QAZ23VaZ1zBd9od4srJr8oZwdIzWGL8GwEJBLo
	/5hBscolRPSOOvPVVvpBm8WLL9ZDJq/t8i3uHoz0LyY9t6f/J+eqsfo6YiAaXHwxAe+K27NfjC8
	avDPp89xlIb34m8Rh2kCLkr3Nv+VQov/OZSz73a9jRpyfjYs2VZ0R1VVo/iMJZYjL2NUEgqec+O
	IvCbMUaNx53mb50P8NmEVpddC43+qHx8H+Ju6I9imz6v6qk1l9syUai6cyU3R3NvrW7wsXZ9iBB
	k4Bwd6nZAr9j8PM5MrMNCkWkf3Czwe0G9B9PWrXtBw82SMXwUtMcXdjd1YcT3Etjbv9k4+O4edH
	3sB/Y33gX/yhakBG1HA==
X-Received: by 2002:a05:7023:e46:10b0:1c4:2ae0:8f0d with SMTP id a92af1059eb24-1c9b94df539mr26903169c88.26.1798661416062;
        Wed, 30 Dec 2026 12:10:16 -0800 (PST)
Return-Path: <sergio.prado@e-labworks.com>
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm100967327c88.7.2026.12.30.12.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:15 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: meta-ti@lists.yoctoproject.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>,
	Ryan Eatmon <reatmon@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	Atharv Dubey <a-dubey@ti.com>
Subject: [wrynose][PATCH] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
Date: Wed, 30 Dec 2026 17:10:09 -0300
Message-Id: <20261230201009.135079-1-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 20:10:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20666
Content-Type: text/plain; charset="utf-8"

The udev-aragoconf recipe is provided by meta-arago-distro, but its
bbappend lives in the meta-security dynamic layer, which is active
whenever meta-security is present. Any build that includes meta-security
without meta-arago-distro fails to parse, because bitbake treats a
bbappend without a matching recipe as a fatal error:

  ERROR: No recipes in default available for:
    .../meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend

Move the bbappend to a dynamic layer for meta-arago-distro, so that it is
only parsed when the recipe exists. The append only acts when
DM_VERITY_IMAGE is set, so it does not depend on meta-security itself.

Fixes: 9e9c26f8dfe0 ("dm-verity-upstream: Add dynamic layer for meta-security dm-verity")
Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
---
This is the wrynose version of the fix sent for master, which has a
different layout since the migration to the new layer config format:
https://patchwork.yoctoproject.org/patch/109925/

 check_yocto_rules.json                                          | 2 +-
 meta-ti-bsp/conf/layer.conf                                     | 1 +
 .../recipes-core/udev/udev-aragoconf_%.bbappend                 | 0
 3 files changed, 2 insertions(+), 1 deletion(-)
 rename meta-ti-bsp/dynamic-layers/{security-layer => meta-arago-distro}/recipes-core/udev/udev-aragoconf_%.bbappend (100%)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index c92a4c626e92..db00ddd15b45 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -26,7 +26,7 @@
             "meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
             "meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
             "meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend",
+            "meta-ti-bsp/dynamic-layers/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-extraconf_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/linux/linux-ti-staging_%.bbappend",
             "meta-ti-bsp/dynamic-layers/security-layer/recipes-ti/initramfs/ti-core-initramfs.bbappend",
diff --git a/meta-ti-bsp/conf/layer.conf b/meta-ti-bsp/conf/layer.conf
index ba4e91016957..4605bfe1d1b7 100644
--- a/meta-ti-bsp/conf/layer.conf
+++ b/meta-ti-bsp/conf/layer.conf
@@ -32,6 +32,7 @@ BBFILES_DYNAMIC += " \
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

