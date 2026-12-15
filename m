Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3585.1797362705958026531
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:25:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=qUS9i5FE;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=eAVrrjnl;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFIChZ7249013;
	Tue, 15 Dec 2026 13:25:05 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=kSy7n/UykODmk
	OilZwKoXF01jIHm18399EFS7CYlMvo=; b=qUS9i5FEjBsRvyrx0z+4RDjVf37/J
	fRaCeKXVqXFsPbj/8LCGO+ct6hY3AeQL2wg8BIU+rJMBU24V3iS17yeBaGqVsmGl
	UbMbLADoJkNCed2H99Pok39wnW4H20b1ziuroI9cUlTSuS6k4sv7C3wEV9kvQcZu
	2Kf1XKeyJIrytIaUXH6oyVoJ55HbOfzgaF+sFnBwEheZSg4SyLWJKW1ObPv/iD4w
	y+J07fFlV6nALVjpx4EfoUG3uur7dVFFMdDynVrSg0alKO+Jy0asEBbslRkcMW9t
	FnWDKgM8+Q2a0TX0AW+TliNsZcsSGCufrq+a/371UvcCZylIVfoCRb3lw==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfkghk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:25:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yo8QQ2Rn4rUMhn4IqYp3AFC18X0OipdnoYGQ+0g8H9KiM9VC0NCudazHI+/KZn2qIEYlYd489UgemvvkzYqkpmTaHhSKUP+uxkeGMBIyBnUi0Way1jZCQV/dgf4gWrnEOo75xWpX1J519lmHo4wJtDxZfKc7Z38NcxvnsgSxVShFgohbE3u018cQWxTWGLW551ysJvtykh5YI4M9BiOmZkUklAfYHSSKkoGdOPTnSLSV4Jm5GKbNAlRFnbnsEuGgQ1l/q/oqx+Cvb83E0zsX4kY38To6HWVZyXFV38sIZyTiE4seCz7pxPLk+LOIVVPhcWd9ud1NQADBGLRLZm6a8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kSy7n/UykODmkOilZwKoXF01jIHm18399EFS7CYlMvo=;
 b=k+JJ8BYGz+GcxmJW9uG66gP2fB/aOSHxvSylo1D/EYqqG/6U9W2HbaFgERkiw5bv8cxvx4bNuHromA9+SEeb1kz+3r/F+OEDjYlNnQhICj1kIWWwHcljPgmSxYoh+E3tHBVTDGc8mZkhvWLWMrRFzQLLJRcNtPh2ljQ1GRhmwtZJ6YX1wxu1piXq2Sy0sRnXOSNrc9eGAi4gnlfObM/qMVj8ByZwdS+K4wvhIQy6QHU8SFv6I5XTTJxGs9Oxo40HF7Bkj1tcFXV7oa8kexowLjBQWWYS3SxqHGFNOJJgakwgipvpTEOqWxsMuruYIvLmnZP4S9fn7e6kP2+Ainw0TQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kSy7n/UykODmkOilZwKoXF01jIHm18399EFS7CYlMvo=;
 b=eAVrrjnla3CZ/xxHNYVIULHmNRH/8t6ncjVCpqJrp7Bzil3F5Z5HmIdlXEjIL1M8bZ4IUxX209kow4fuf2T06DUPvkSn4W+ef/BBEjyed3puv3Q7MlgXMElPaLgTv+kPAQGKJ5T2LU3Zzard7up9i//pJtRiwzoqRKWrowPI2Kc=
Received: from DS3P221CA0009.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:45e::14) by
 DS4PPFCC66F9CF6.namprd10.prod.outlook.com (2603:10b6:f:fc00::d49) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 19:25:00 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:8:45e:cafe::49) by DS3P221CA0009.outlook.office365.com
 (2603:10b6:8:45e::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:25:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:24:59 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:24:03 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:24:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:24:03 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJO3Za2066752;
	Tue, 15 Dec 2026 13:24:03 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xdY83-0000000BUu5-1x2F;
	Tue, 15 Dec 2026 13:24:03 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v3] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:24:03 -0600
Message-ID: <20261215192403.2740394-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|DS4PPFCC66F9CF6:EE_
X-MS-Office365-Filtering-Correlation-Id: 6351c228-c1d0-4a28-2420-08df5ae11be2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: 4zMG3V0EMlTsQnTKs4cIg6GlzfzSzsYkOeKcZcovDr6QJCcDduVTKQm5zRBTHChHcBAer5OzcU88YVAEZkf8tNbLvNUr7StTmLLmeiQHRN4wNXqBKsuh6xcf4KJHFi/7bJDup8T35cmv0l91kbHboCgQzoHWQAKobiiS44dAOU4xZ3gIwAKmxK/96D/+vykwZ+WVUfJWqd/mgGjuCe5zvd1AdA3yCxQP+Y40dHXndGDtv50uC3VF9pJCX3Ot24qaqKHKTJT7CrptgnAyz+qgA1Eyz0iuRPSllluJPQQWIRh44gGg+IVlopU46yARSih5sXFGRV52A4FWv7+BBqiUrUCr1oz9AnrDbuCsbqnhDk9oF1iFhTY9uyCZ7rnwzb+QqrJjHLn4XPKplvibF/yQvhlJ/dsgLJEvMicrH4o9xshKLbErelmkvJQdllwvopZjNi3w6y7NOkGfqdTBws/MGUCvmz33BiRE0DLDmh66Lc+QQvVQtg9cx+Sz+nf362yaonkzes8nLFg4F/8eqviKrOnLX93vWSwlFp7Kyzyn77Lrbt+zdgYC2zDPU3h0GdJdjYdCp3Iz1IskKT+4v10jH89KHcEXytfAd5n9sT8Z/KBy5tvI/N65BQ0qct0kGl7iza8puLZ3XTBIkprFzycdUw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GbnuaTZshVecc+ZjTdItDPe4W4LwRtrPRx7Uu3gDjR3+4rwX4LUwUowqrTu0wibJ6KAoXEDgHkuP/QXgjJ/4kW99KGIefFLo8pfJ3pzlCtH+6AFEi2lwQEm6WU/LGKUG1tfMw8m3MN1bnxQMWJWWPxcayIvrRjbSdF1S/vvmMX/gyHkMIRocLMsjQPLBVHNcsYxoKhoWGKmiotNS55KC9wdvYASpwZJ6RpvngAAKOPO4DMtoQSl4NmSMGhYXLzMWcgklxiMeMVBWkQ7zqDWFxHrrCFT8+uCGzWQDxw8B+3LEBDmheR9JBW2GBBMqcpVpCT/kz3g4O9eiWcFgx1zEXC6pjqaw432AjE1fB0nSSTSB0x/gQKrtj1Zb/EWu7jU7Fp2tkfyIiy0Aj87ab+hf96tChVjrwC9J3C6M09SOr0VmDMt7ProJE3BHJC8vMryM
X-Exchange-RoutingPolicyChecked: NniauJ7/O4rAqrEQ8fjNJGnpP7DDMVpBoFHB8YtWkJk5y5E4s01BCUc4sJzKm7MuexM7XJmzxJj3rKf+MhdxxBPfczWC4vi3YfCmxBUSw7pnyjsTB3RYMmYCX2ytfyGCBrBPIr+/JwOyTTezci+McNS3o58ePgJ7HYKk4NZkXRwKwYaQJ0XCR0b04unOPfb86KIXD/MhB0pw0i8lx2V3N5AVAFlu3wBLJUK//+mfZZ04tkWggJF8C2o2nvwrvHIX1yfxZHi2B9frngzBnaR7r830lVIUCftsjFAhAs6PWGsDzmiT3qBCK8HvrXohMXtSRPy7jvW29HVocaVMlsxGhA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:24:59.0813
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6351c228-c1d0-4a28-2420-08df5ae11be2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCC66F9CF6
X-Proofpoint-GUID: d1hkNa-WuLmGDutyS4CoMo1bjzahAdCO
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b219410 cx=c_pps
 a=n6quz47VtcdWtWxmUgX64A==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8 a=sSx0bkwBeTyUr5H3YWMA:9
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfXxeS9qaCFLMcF
 ktu60GBG4jPjjTYEhNkaLZ7baIda45eGt3MbXBnJGDBKGEjEKPelzuTy2zT5JyOeTLJoVItsFVb
 3jnGiE4FnDZHrRmdH+n8S4ssVXVrZK2UOsGiiH2IJB+x8Bi8tFpZ/hYYlF6NVJneQfIfczv/Glp
 Wsk6mb6mRp4CCj91WlnsyqnyGMqyUeqNIhFq2y8PJnFNujqrx/j8Ed2suncaVEcUcI8VT6A2aKf
 vo+D+nOQY6gyUmdzOVCp74szV1LJBJ0i918y5XoAq6xxUkkVKiUbxbYNKNN2gziOh68md3/eopc
 6ooDT+RWKqqOAuNKQRIEZvRnIEdmDg1np0oIB55ej7qDoOTHP5HmpVsYpwFK7DeixYZ3ZDSyJMT
 coD771tdk0sBUOKaYdeRartnC+ImHperHfc5TYkgl/7qbHx6wqGDNDmRuSMKU1BiO/Ko9RXf8zz
 PrC2NPZqzGi64CW6lbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX1D0Mjh/T9srw
 vHFKG1GvLeOk8Zdv/PWxJsRf3fJo6UmE5N+xG9nxB1pBFNTYYO+Hei0xSxd48s/3kvfqMndtVtR
 12KuQFdVaIrKFd15wSEwh/71jw166GY=
X-Proofpoint-ORIG-GUID: d1hkNa-WuLmGDutyS4CoMo1bjzahAdCO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150077
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:25:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20639
Content-Type: text/plain; charset="utf-8"

A recent change in bitbake [1] introduced support for boolean variables
and follow on patches started requiring the use of boolean True/False
for certain settings.

[1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v3: I dropped the KERNEL_DTBVENDORED by accident in v2.
v2: Fix bug in script.

 meta-ti-bsp/conf/machine/include/ti-soc.inc                 | 2 +-
 .../recipes-ti/initramfs/ti-core-initramfs.bbappend         | 6 +++---
 meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb  | 4 ++--
 meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc         | 4 ++--
 .../recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb    | 4 ++--
 .../powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb      | 4 ++--
 .../powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb      | 4 ++--
 .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb            | 4 ++--
 8 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/meta-ti-bsp/conf/machine/include/ti-soc.inc b/meta-ti-bsp/conf/machine/include/ti-soc.inc
index c4472113..a70d1572 100644
--- a/meta-ti-bsp/conf/machine/include/ti-soc.inc
+++ b/meta-ti-bsp/conf/machine/include/ti-soc.inc
@@ -17,7 +17,7 @@ MACHINE_ESSENTIAL_EXTRA_RDEPENDS += "kernel-devicetree"
 # Tell the kernel class to install the DTBs in the same directory structure as
 # the kernel
 KERNEL_DTBDEST = "${KERNEL_IMAGEDEST}/dtb"
-KERNEL_DTBVENDORED = "1"
+KERNEL_DTBVENDORED = True
 
 # Also build a non-vendored list w/o dir structure
 DEVICETREE_FILES = "${@' '.join([os.path.basename(f) for f in d.getVar("KERNEL_DEVICETREE").split()])}"
diff --git a/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
index 25fe775f..48264bd6 100644
--- a/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
+++ b/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
@@ -2,15 +2,15 @@
 TI_CORE_INITRAMFS_EXTRA_INSTALL:append = "${@' initramfs-module-dmverity cryptsetup util-linux-mount' if d.getVar('DM_VERITY_IMAGE') else ''}"
 
 # Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE
-do_image[nostamp] = "1"
-do_rootfs[nostamp] = "1"
+do_image[nostamp] = True
+do_rootfs[nostamp] = True
 
 IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"
 
 deploy_verity_hash() {
     # The .verity.env file is created by the DM_VERITY_IMAGE build (e.g., arago-base-image).
     # On the first pass, it won't exist yet because the initramfs is built before the rootfs
-    # (due to INITRAMFS_IMAGE dependency). The do_rootfs[nostamp] = "1" causes this task
+    # (due to INITRAMFS_IMAGE dependency). The do_rootfs[nostamp] = True causes this task
     # to re-run after the rootfs is built, at which point the file will exist.
     if [ -f ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.env ]; then
         install -D -m 0644 \
diff --git a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
index 272b850b..68b61f03 100755
--- a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
+++ b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
@@ -35,5 +35,5 @@ INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
 INSANE_SKIP:${PN} += "arch"
 
-do_compile[noexec] = "1"
-do_configure[noexec] = "1"
+do_compile[noexec] = True
+do_configure[noexec] = True
diff --git a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
index 474a5569..9d200dcb 100644
--- a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
+++ b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
@@ -52,5 +52,5 @@ INHIBIT_DEFAULT_DEPS = "1"
 INSANE_SKIP:${PN} += "arch"
 
 # Firmware in Linux Firmware has no configure nor build steps
-do_compile[noexec] = "1"
-do_configure[noexec] = "1"
+do_compile[noexec] = True
+do_configure[noexec] = True
diff --git a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
index c7287e1f..89ef1b2f 100644
--- a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
+++ b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
@@ -54,8 +54,8 @@ INHIBIT_DEFAULT_DEPS = "1"
 INSANE_SKIP:${PN} += "arch"
 
 # Zephyr-Firmware has no configure, compile, nor clean steps
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 CLEANBROKEN = "1"
 
 inherit update-alternatives
diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
index f5f01633..afcefa20 100644
--- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
+++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
@@ -49,8 +49,8 @@ def get_file_list(package_list_var, d):
 
 EXTRA_OEMAKE += 'BUILD=${PVR_BUILD} TARGET_PRODUCT=${TARGET_PRODUCT} WINDOW_SYSTEM=${PVR_WS}'
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install() {
     oe_runmake 'DESTDIR=${D}' install
     if ${@bb.utils.contains('PACKAGECONFIG', 'opengl', 'false', 'true', d)}; then
diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
index a3c3c08a..93fa0ffb 100644
--- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
+++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
@@ -49,8 +49,8 @@ def get_file_list(package_list_var, d):
 
 EXTRA_OEMAKE += 'BUILD=${PVR_BUILD} TARGET_PRODUCT=${TARGET_PRODUCT} WINDOW_SYSTEM=${PVR_WS}'
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install() {
     oe_runmake 'DESTDIR=${D}' install
     if ${@bb.utils.contains('PACKAGECONFIG', 'opengl', 'false', 'true', d)}; then
diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
index cf17e10b..2ed14b0d 100644
--- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
+++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
@@ -44,8 +44,8 @@ RDEPENDS:${PN} += "libdrm ti-sgx-ddk-km"
 
 EXTRA_OEMAKE += "DESTDIR=${D} TARGET_PRODUCT=${TARGET_PRODUCT} ${PACKAGECONFIG_CONFARGS}"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install() {
     oe_runmake install
 }
-- 
2.43.0

