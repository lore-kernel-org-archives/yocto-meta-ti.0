Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2543.1797359990845216531
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:39:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=LIoDf/bl;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=rlKcVgcf;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICdSE1757125;
	Tue, 15 Dec 2026 12:39:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Swa2lIHHo87V3
	MZqtGYxSllIBl5FTbzKG3jPeYDn4Yo=; b=LIoDf/blNbChkHeBYrVLEc/EeOf9i
	OscCuMx/cisUtPFtr4lL06R+5LBKAlV35n9wPjGsT5M57eh1/MfaDix8nJeo2zhm
	6OJTOg0nmnTEgTd89yT2n1mclQ30peNqf6hsnEqifLDIT5HyltGPC+7h21srjjsS
	9llZZRO7ATWINhpfoEB5+C867MTf5W5PGsC1AfkFPxr5JTq5o8svsRdAtekN6hnw
	A/etIQq54nzTJcVpWG8lx44VUxoZuhJ0i+WQw4Fsh7UQAz+E3lLz7lfScfCcbLvd
	njQtWlzXlJKp9RSDiQWU/h+AwLMGf43gizIAhbrCkY+m6lhnXT0PnwHOA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010036.outbound.protection.outlook.com [52.101.61.36])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxkbb5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:39:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zTpESfVkNRqNKQo9rBxOdQzx5AIn0xevWgtcTF32Bd/IUSmHcEeBLWf36uIozP1BUUc4c5AZlydfCqM5egAYpfjVUFlxL3Uq7aar9x56ecQ6wnbDw7qfK3G/d8PMIftMo+vmHHhE6X9AK0paGqHCr1g6OMTUimHn8/iD6hqFjNVVWCWPUEuQFBle7YK48ToZQ6wRrK9fWH6K/TAmiVTFII7/FjqD+8H10CnKyvyS/zCyAyAHHwvFmMfBK3NL8ienQlOcCpjkc6vbmdYmCiPCjbhB1q+VgrrUE63h2wggPUuXRPCt7CTTr9lU6yhiTLaj0PLTfHP47Ws0U9ALHjoGyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Swa2lIHHo87V3MZqtGYxSllIBl5FTbzKG3jPeYDn4Yo=;
 b=PGnsTozBTc2oPXUGK/v/kCtPue8HaiWLRM5+/Or564653/NUE0HzoBxzP8/cPbhKoXfnX0AczYEUEbLRxdjdOusJ1/I910C6P3My5vdEpCXRULdDlja9cNiVS6q9qcpGxPEEPjZYuUuhDtNb/a5Ro0mHxkKmnbK6WZnJ6/uejZ+IMW9A5rPSdLvY1TyqmRlcThimOd6Gr334JAFjHRz0NY5xy1eNzX2pJBEHfAS//Xn+fyTXf6pAh93lPccqNJzHpYtU0fMy64iUWMNhc24wz2NHjlMZjBiyidWg/S1X8YwJlPxdvms18BLmbN8OkI6wNK5yLNMDkNvv25U/x8ohLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Swa2lIHHo87V3MZqtGYxSllIBl5FTbzKG3jPeYDn4Yo=;
 b=rlKcVgcfiifyBu2YAtHfp24WzKNTPqAYJkQVxVZ1Bu9EOtSIwOD+ueP/YbEmEsqBno+AOIqm1k3pqTrI408zopUYJELx7y9Hpq+5Fl6CNfn3jHas3iTT/x9GlwtcfLDIpiQki8IaiSASDZ62t2pt3dKRewESUztwujFQZ65iYtY=
Received: from MW4PR03CA0154.namprd03.prod.outlook.com (2603:10b6:303:8d::9)
 by PH3PPF8223ED5C3.namprd10.prod.outlook.com (2603:10b6:518:1::7b2) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 18:39:44 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:303:8d:cafe::32) by MW4PR03CA0154.outlook.office365.com
 (2603:10b6:303:8d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 18:39:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 18:39:43 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:38:57 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:38:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 12:38:57 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFIcumM2908421;
	Tue, 15 Dec 2026 12:38:56 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xdXQO-0000000AvdZ-3Baa;
	Tue, 15 Dec 2026 12:38:56 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 12:38:56 -0600
Message-ID: <20261215183856.2604829-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|PH3PPF8223ED5C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 362be31b-e56d-40b5-01a1-08df5adac925
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|261009223027099003|13003099007|18002099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022115727099003|261022105027099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: WVUdVl3xwjMVsPk0UfaOkafEqYrWHAjSzOOLRUJ+FWa3ThzxEBD6wbBuvrRd5PwdigQjzyUF1KT9RaA3cT7Q1TimToBG+E5kdPymUWg2qsljXlfWeyIhDWU+4KNjcQ9+rv4uae+vJ5qCJZlu/kA997sqnmbthrkkDzTEc+iBENWUVcrNcWAuJGZJWV1gjhmvkvD8CTD2W19kv09zqrIEVBtCooqme5pgfjSAQpTEbMtPNHYBhgGxvDC2qzc9VR26h68DRVJBi5S3lM4TtUABs46PTJPdZWTNcBXLhaAoTFzq6aOhqtV1ZjfMcXvvB/iWMBZOqN2ebKs1iToF1shacP0sa9NcU7xTvNk9eEDvFxAYTcuPITqnxD3xp4vgRVpcuX0fudlLKYC1nDpe4oeygQ/QMUpO87Ryvbelk2ROf0YdV3/g7bv5V2Gzp6zen4BO+0zHCBpbh1RMdZzvbRl4m4WHlfskEuY/thKwr3wRbqTcfkYSeC77jCU9nBudJVIlsZA4vuIhdZvAqLKnzsFz/M6anVoJmSFTrQ2/1uBTnOopm2YXOsaq492i/akqEWu5sJ3sRLp9p5iyrWtsacPw1DU4ZTcz/BcXZ9HE+vjzUFTjCiT9AZqAwF92ZsDOkVtqdZe/GMloLjcmtVvrz11W4w==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(261009223027099003)(13003099007)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9IAJTaamiofQmgP6Ny1nP5le2yMPzWLiOIaVKRrE0uNJ9lAcMlmw53ywQrOm+kzY9pwbZ5Mf4+2/RBhaFZVEbJx4QQ8dC+5u9UxPlP0584sJOyf7TfV4TvaaABmo6nHTUco1pvz5E1NJAxjv0yMiQqAJ9eLX4DKT8meeU53/3/xrZfxZh29IHxnbnCQ7q1lNPH3DaK6nSGM0fj7qdaDgFLL0N2Ar5ot015xkV1stdsLL5+ZhtNK+ZOb0iwsMkfx3TfKl70fLba400ZbepqgwEgAtpELAzg5jHF4XWHVg5ivXD3cSI/NCx0yxIbF3cRIVqczvYnCZsGv7exf4V5fw8kc8gd6TPX9ZDcZUmHdcqmu3Hd++IAJPiInWpI2I8iVDGkA5++Q1ul+tm2h/6k0iwoQgWD83sr3ydpSJHD8/DP0jo7fbUYUkYq7FfmVYm9KB
X-Exchange-RoutingPolicyChecked: fv0fBA+HJyduk2rRyOEwyjVu+rrNcZPUsQ5yt17Z0OEZYiA6GnH4/HWFIliEJ+Etjystmf6hZu8nryvIyNiDfkzw2lAyl5CKwms81GqzFYjMvRN666WS9frjM85VoMd0e+ddBwZ9APT7fhfOAJcA6FIfcuj+tXa8wUvO333B6rWDknyu020N51ItXK/Kz5/sfHccGRmnjHEwypZ7Ilz/9ZI81gMQnLghK99m1I8b/+uJNSgKgMiq9Kb7hS7ANo4SpBDApfJLYkjz75a04/Trq3wSaUqCDdRcLm2VrnQLn0zzBkYaGuewlEhDT0QNBjIk5j82dEQiD6AdIYtrJAaCrg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:39:43.2534
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 362be31b-e56d-40b5-01a1-08df5adac925
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF8223ED5C3
X-Proofpoint-ORIG-GUID: 2qHKT2brMoAK9BvVFHFhfTZ589v6xI05
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX3514Db904V9U
 EztcGDJkBmL4AhIGlXflub20/Sf7OIHzNMHGNoCcFKwLPOeIWDxcjZpeIuqtVDNu+pkxx9wPd95
 bErrZbHTZPnTFbmIm7l0B8sP0uVq97Iu6OFn/OIHglrv9rsUD6MN/Gk0s2rnCIJSFFCMO8CB/Gi
 /dvzT91Xtx+H5fVzxw4x06c34yVzNzEpNKbDBfwJLo31dG3OH8AoUXy0FL1QBUsXY6tbhJI0J7X
 6pEZF9u5vx9GP6rVIok8OzKHEiDQ53EucaUgB/azPeJ8K5IJmdzUql73il71VBURCE1qmu9AL6x
 mrd3ruxRIFaqvEKYPS8nvYU38rDIohAWoS1BvnP8VCutSYzzfEyTZAmeSHVhc3FsUhiLMruM21f
 fd86Tu8uwGsrjf9y54nH1VoMgc5ct+3uJj4ow9SRv9lvYSTaafMpKqpgBOaIZcN5FAJ+yPEkX6X
 GoMJY0z2XlhZ0ySEh5A==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b218975 cx=c_pps
 a=DYOzx0NG23oKzpQZkEOi/Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8
 a=sSx0bkwBeTyUr5H3YWMA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX2AuFwwTly/zj
 EnG1CRbH1p4iHIbs5PjGV8pYtn1MKOK3ohXdWAZj4KoSjEOO0IlDjs6vPp2scjA25F1ePUva33O
 WZaKg2EjgUbWkV7DtGdO+P2a/qfhrZ4=
X-Proofpoint-GUID: 2qHKT2brMoAK9BvVFHFhfTZ589v6xI05
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:39:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20632
Content-Type: text/plain; charset="utf-8"

A recent change in bitbake [1] introduced support for boolean variables
and follow on patches started requiring the use of boolean True/False
for certain settings.

[1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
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

