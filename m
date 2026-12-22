Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76789.1797951950024368420
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 07:05:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SYlWsHfZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: charles.embedded@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so590336c88.0
        for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 07:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951949; x=1798556749; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+PG43QWHybPaAvJfsagzRYrjtUPPgnIxS8LuYjo7LEE=;
        b=SYlWsHfZYJ54sPq+MlZG6JAMk2RMNLgpwwh9EKYMhwDM/GcrYo5wJBYm8jp4PhP0l8
         xTuEiTFr7YEMW4xqgIsiqJci/mBaWSqXhcrTJkcQ6INILXjpXw421G9SJfuwdAQwPygw
         +AsEhEGmXDiaLTT4A4tI4YX8XCOvHLxod097tJQ1b1AyxdxOMt2e9VNNfYWczG0Bj54I
         rHd9xKwYrBhv1EVIKxfC8jpbBSmLGJCVpdDhN9MLBMwA46cdXlYgNAqWygDj16eliQba
         /tGxvk3xwna8K2ikBQXpcQfHVA5v1qXwunZ59XY7z3D5wC4xOLJZF3AwR9+Hnxfwo+wL
         uAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951949; x=1798556749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+PG43QWHybPaAvJfsagzRYrjtUPPgnIxS8LuYjo7LEE=;
        b=lBe/5JVnt6sGTUY/tppH6kRSsRNYfk9eklns9Wmp9tIvktrq2xsDMmlHs13LXYDaC9
         Y8qP/uVu3FfjVpMbB+CU/GhPkbX8ORf62AK7R/8WTa/2S0KglJWCEUUaGgxQ8JOvWuCk
         IiIOhgdwUb1zv7tdFe/bXKC3AztDPWp4PniaWr+H9R1JfrZlrK7vjz3NNu1sVZgUwgBC
         z69nzkCmtuZk3/fKitSLvzYLphwJdiY6sUyXkBQR9HIwjRm8QUA2laLv1MJtVNvtHIwQ
         7dgYr0Yk7eGSIc+ToXByBDVnM2hDzT9LGQBMNDkVScAV+/tMNHW9aIMa1zBOnY+l6fap
         a2HA==
X-Gm-Message-State: AB4q+uES39IKe6Zj4H7ny7jIEDSqUfpd39WPCMfHWNQoLyQ5Vw/fFw1c
	/OO4mWU+827Ei3r0j+jEAhfgTXIrQxvhrbjtq1obPvVLKU4bPO2/XH5Ch/CBDsAf
X-Gm-Gg: AZFdTZc+65z6sBb4lowd+spY4HhpuSXKn9dTW+VbS8xXnuK7/VuZ1CdZ7xCn3Zyzz5C
	WznYYYA/ZPHZ5BDmozLYLNqJB5W0hGPtx1Y/++XAZKKrWBj7kZEjQLWqrKg+gPlssedmXDSmiqG
	qrNmaRfBvMRBspgbOksh5pzVKYc+eQeGxG6GCdR391z09R7aBrVJpYUMRhQVx3C3T5/qHovn/ap
	1J69sysLnhGyOLEQc5+86hkugd/sDQ2g6F2bFgfDQYo3U7muE5baijQ84EmW2MxB9HqJ22rqoYW
	gWcCSx64oTg9+gq9K2eN73xJMViVQqYxhj0GaksOfFjRSFIck+YXLYzihvHO6lfEZQt+y28x0Fz
	JXG7fkq69IHYG6tiNeYK9I85xq90uNmoZ94jM1Ov20rizX+qcHSxWZ5vl1KH9n09FWF+USNwufU
	XCg5rLsffpKQulgXHTqTee4mHQogQ+2ZEnHPusjdCLvfN6CLSwlQ4B2PPzRRvNZVLeyywxflHS1
	NsLV1uRwbpTC/vE6zbBHVZo7l1AfUe8FtuNzkyxoynHU0jk+ZkICKEnpKP2G1YiwTe+HGwbnE65
	z/zv+/mrtPnBaNDfN5S3IKyDpAGEuV4hNqs4y8U1BS/MQED75X01rHCglJJf
X-Received: by 2002:a05:7023:e4c:20b0:1b6:2cac:2268 with SMTP id a92af1059eb24-1c9b96d2284mr2055213c88.19.1797951949032;
        Tue, 22 Dec 2026 07:05:49 -0800 (PST)
Return-Path: <charles.embedded@gmail.com>
Received: from charlesdias.. ([191.22.30.112])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm33531572c88.14.2026.12.22.07.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:05:48 -0800 (PST)
From: Charles Dias <charles.embedded@gmail.com>
To: meta-ti@lists.yoctoproject.org
Cc: Charles Dias <charlesdias.cd@outlook.com>
Subject: [master/wrynose][PATCH] linux-ti-staging: Set DEFAULT_PREFERENCE for 7.3
Date: Tue, 22 Dec 2026 12:05:20 -0300
Message-ID: <20261222150520.56466-1-charles.embedded@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 15:05:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20661
Content-Type: text/plain; charset="utf-8"

From: Charles Dias <charlesdias.cd@outlook.com>

The 7.3 recipe was added to prepare for the next LTS and is not the
default yet, but unlike u-boot-ti-staging 2027.01 it does not lower
its DEFAULT_PREFERENCE.

This makes "devtool modify linux-ti-staging" select 7.3 and fail with
the default ti-6_18 BSP. Normal builds are not affected.

Signed-off-by: Charles Dias <charlesdias.cd@outlook.com>
---
 meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index d41dbbd9..f171645a 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -38,6 +38,8 @@ module_conf_ti_k3_r5_remoteproc = "softdep ti_k3_r5_remoteproc pre: virtio_rpmsg
 module_conf_ti_k3_dsp_remoteproc = "softdep ti_k3_dsp_remoteproc pre: virtio_rpmsg_bus"
 KERNEL_MODULE_PROBECONF += "rpmsg_client_sample ti_k3_r5_remoteproc ti_k3_dsp_remoteproc"
 
+DEFAULT_PREFERENCE = "-1"
+
 # LUKS encryption with fTPM kernel configuration
 SRC_URI:append:k3 = " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'luks', 'file://luks-ftpm.cfg', '', d)} \
