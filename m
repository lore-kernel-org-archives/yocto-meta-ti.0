Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22100.1798660958584823479
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 12:02:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@e-labworks-com.20260707.gappssmtp.com header.s=20260707 header.b=RsDz4kbH;
 spf=none, err=permanent DNS error (domain: e-labworks.com, ip: 74.125.82.176, mailfrom: sergio.prado@e-labworks.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so14910163eec.1
        for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 12:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798660958; x=1799265758; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLyd3qXGOalRFAV7ooSb0S53alfgGdltsLEe5Gwbe4M=;
        b=RsDz4kbHvrW4QfFyNqqbvSIqPxTVKMm2YiB3/Y4BKQpUYcD3rmtnFqyNIKd6aAMFA6
         HRJyH9ItHDYtqHHz3ojBQVAgOvnw/+EQShOgeAGIe0+5GFmKgDCQV7CN5+HGgpe5bDBe
         X77ZBfoMVuYchbRZlYxpq+T6OVBjSnZFF4+kHjLh8mgbkV7Fl7OnIMgz7npfIlItBRcJ
         RtlbAJi+VwzX/2ov2EwKR+sff1WZfnnae126PNg1F0jm/D6e+oGzlBD5v02hE1YIUce9
         EqPCcd0lrSmzcxMFTJvpOyabHMvrr84bmps94O8cfvp6zqH3+o74J9EuwaNi590BgSBm
         C//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660958; x=1799265758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KLyd3qXGOalRFAV7ooSb0S53alfgGdltsLEe5Gwbe4M=;
        b=n7KSaaweaO8mDxhAhJjBuyQm0YOoFvfeXYOGujJldm5rHfJZXEfuG6Io7vdaxppL7p
         mghBHMHYcoS4mkN8o8Bx4SNJwzzZVUJvwlI8BqTOJmvXk/wAUUMLm8Y8RVHJ6yo9w/BH
         b4Jq76LAMNTIO/2RLTy1w5cfvF6fEeQmjGpzUJxLTQKQj5IdNKqt2O6yGzpa3kpry8+x
         MIiqbYIVV4kPuZmn+Wl1vnxXk4C6wgRXLyA0NPsJ8Z6H721KSowxqcTuAEIvCSK51Gir
         vXt4jzsFw3NIqgNC4R3EQ+8zFTp7LyCqZWiZr8lTiElxF8WHhPisoElTd6jeSJrCzhqj
         Yk2Q==
X-Gm-Message-State: AB4q+uGBqvj9uXDBR+58AlVw2qUG78Do59AxEtEyEhjbmHRE25qZPOpl
	+w5GRPdDFk5YWBO3Xft4L/9X6BkRjPGV3XXolqbBKaNcYlA1LEfC5tw0xJdGMxWiCNIJM9EJlaB
	K3bLW
X-Gm-Gg: AZFdTZe/BpAhdTcLbzZAByagLnxAaq9DlUhKuiWHbsAjSx24B20BcUkRFk8TSo1Ko/x
	PCX1ITctNY4QgsFlGz0yFj01Q56kvqO0/sdI1MSUs05FbXrcGsdaGY7P1O2Jsb9tjX0Fj4/tk/J
	RnSMmO+FWCfKXgCcz+hgUSzA2ZuqCfCqE89iiF/gWyB8FauuFIvzcmiS+4TjVuaMt/aXIrMOpWi
	UlsiAqbH67t+tEEbRVDubiPXrBsr+U2CpqYYJ0pzMkK2nz3DiFUEJyNUbvgP5N5xrQxYPmrTYer
	BNpkc0YZfKmtQeRrNgL6RfUq8FNKKxfrqKD+FR0v/ohIkyhaolEsJasJetNYkIUFjmk2hcxjjKr
	jFSUJWxTtqDdc2zg9iUSHJf/qPjJhWarNLw53jd6wTxSfZZuTS+M7UEoqAHXwwYaoe6QD02bELG
	BEpo7T5rQI7UoC2gWOfy999AihRzgxnka6JvGD1ApmCadqCMHPzfLDwmTGWvMj9htb9mO6c91hk
	eUkKVEJbR/RAw4O43+xoDrJ6x4/hZz5ZBccjtdxxR988XOKW1B9jNy3SCjm+8BqkA3dBwxTqOOS
	u/KYKXdNqmGUjEUbl/fgf3hbDW+u+nD/VegMsCaBRg9Z8LZnrPYH86VZeALtHMxUcaZ2QhI0oBZ
	FnRTmLufWmGtdo+6tYA==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr41086650eec.27.1798660954234;
        Wed, 30 Dec 2026 12:02:34 -0800 (PST)
Return-Path: <sergio.prado@e-labworks.com>
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm69339526eec.23.2026.12.30.12.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:02:33 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: meta-ti@lists.yoctoproject.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>,
	Ryan Eatmon <reatmon@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	Atharv Dubey <a-dubey@ti.com>
Subject: [master][PATCH v2] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
Date: Wed, 30 Dec 2026 17:01:56 -0300
Message-Id: <20261230200156.113722-1-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 20:02:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20664
Content-Type: text/plain; charset="utf-8"

The udev-aragoconf recipe is provided by meta-arago-distro, but its
bbappend lives in the meta-security dynamic layer, which is active
whenever meta-security is present. Any build that includes meta-security
without meta-arago-distro fails to parse, because bitbake treats a
bbappend without a matching recipe as a fatal error:

  ERROR: No recipes in default available for:
    .../meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend

Move the bbappend to a dynamic layer for meta-arago-distro, so that it is
only parsed when the recipe exists. The append only acts when
DM_VERITY_IMAGE is set, so it does not depend on meta-security itself.

Fixes: dab5a7dbc0ba ("REAPPLY: dm-verity-upstream: Add dynamic layer for meta-security dm-verity")
Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
---
v1 does not apply since the migration to the new layer config format.
The same problem exists on wrynose, which still has the old layout, so I
will send a separate patch for that branch.

Changes in v2:
- Rebase on the new layer config format, where the append is now under
  dynamic-recipes/ and layer.conf needs no change
- Remove the layer name from the subject
- Link to v1: https://lists.yoctoproject.org/g/meta-ti/message/20611

 check_yocto_rules.json                                          | 2 +-
 .../recipes-core/udev/udev-aragoconf_%.bbappend                 | 0
 2 files changed, 1 insertion(+), 1 deletion(-)
 rename meta-ti-bsp/dynamic-recipes/{meta-security => meta-arago-distro}/recipes-core/udev/udev-aragoconf_%.bbappend (100%)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index d5500f693c99..3fc8939b6aeb 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -24,7 +24,7 @@
             "meta-ti-bsp/recipes-security/optee/optee-%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-ti-%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend",
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend b/meta-ti-bsp/dynamic-recipes/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend
similarity index 100%
rename from meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend
rename to meta-ti-bsp/dynamic-recipes/meta-arago-distro/recipes-core/udev/udev-aragoconf_%.bbappend
-- 
2.34.1

