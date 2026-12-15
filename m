Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3290.1797361995713464688
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:13:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=DQDJ4H0L;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=gtj1BD7k;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICsZE1757856;
	Tue, 15 Dec 2026 13:13:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=pZMmfWgxvLMW7
	E//y6tQm0XUNPp6bNPAsVxgG8I1jUI=; b=DQDJ4H0LgeSyKqptEdxBfoRdGhxDV
	otS7TgoewaEYA9d4+o2skPOFd0WrknNnHCGAPCn7AR31Ga+CDGG0rTVc8EN2rFqh
	XuJHMKQXb8Svxo7c83ObbHBZFXCE9qhrLIbBAEM8IEcTjo71Z1I0Ki4GLy6ManVS
	KfjNlPhfu9zv0Ul50LvUqPJr3Ijdsbg/BZhjg+4jxvuTd8vqnhJiedKboW8OpPPI
	hCGKDIub5+NMTtb1i7DcMC834RxYgkTEk2bNckaIEJgut96Iz5Ybko8pxWuyvLF+
	bYG3HWEGncAexl6+ELqhjKKkjh8dputYCYRVHQAsovN1wfcGFHkGsPjxg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012055.outbound.protection.outlook.com [40.93.195.55])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxkh7m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:13:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U75uHnMHpwz/1dGznjxwN20Jcvotuo4hfOW94C9LmHl1QCk4USVGBwCgy/VMW30ZiuWUXEpbXbfhSFQ5FkXtSNkTLR88N1KY53KX66J7mILOMHdImeqf4E7nA1jp6sTCPNjuanrwnBdkc2VbSrNET8eX+plZ7QH8znw55aNlSF9C3xrgWqXIRKYhaD77maNU70eDo9HpxD7ZoXQu0lD3WPs5/dMBNytJrUV9lIYQbg7J0R+tmwb49RMnKWrOy63YvHckUM3yfxleztSS9vBpLlfQbET4igKKl1xhzhqrZOfLafeqn6U1lIkRuVfyS4j8P7iJUYbYZMdAWWAdksh84Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pZMmfWgxvLMW7E//y6tQm0XUNPp6bNPAsVxgG8I1jUI=;
 b=HuazEKEpWYOTMt5n/hN+KFU/uRWakAgn6bM8jszRS5qYykaYESot/dPdfMFRnVWxLDfEu26dyvLyiMHE9jRnBRb6sHv3Ejzp1q6ALZN7y2uvVw8TyGmLSkHEnY664p8vUHWTP1pCPxQm9Tnz7tWkZwdG60oJaF/mJ/bCkktfFMCVjPU4tf/Ec1vYofTjtHP5V3f6cxJbuNU08FEzzQ9Y7d4h3O0714+i5U1rl6qQXyxotv5gJowubXk4MoKbLUZcfjQpjSKGZewXvH+tJ+FAgqOeImNteZgg3mwtbCSMYTMy374KzokoQ80PH3MkCOAweflUpynOP1EkVmGNu6BYPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pZMmfWgxvLMW7E//y6tQm0XUNPp6bNPAsVxgG8I1jUI=;
 b=gtj1BD7kFFInHOuKh5kaO1WMUUIYyfbw1i6y5qmTgXPdExtJaMtN9MQi3FnDoUrS+Y2nDeS2c3DI6KxFjw6/TBR7Jjv3wTHE2PAvaGBfF+K/RUCPpBdUZdQGcNBTpDrmkn5ApU4klJB9ZYBUONmMOBH8ltb/wY8rbEHhbz7g0fU=
Received: from BN0PR04CA0084.namprd04.prod.outlook.com (2603:10b6:408:ea::29)
 by SA1PR10MB997714.namprd10.prod.outlook.com (2603:10b6:806:4be::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 19:13:11 +0000
Received: from BN7PEPF0000009F.namprd04.prod.outlook.com
 (2603:10b6:408:ea:cafe::97) by BN0PR04CA0084.outlook.office365.com
 (2603:10b6:408:ea::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 19:13:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN7PEPF0000009F.mail.protection.outlook.com (10.167.248.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:13:11 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:12:43 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:12:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:12:43 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJChnL2051522;
	Tue, 15 Dec 2026 13:12:43 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xdXx5-0000000BTg9-0oJb;
	Tue, 15 Dec 2026 13:12:43 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v2] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:12:43 -0600
Message-ID: <20261215191243.2735686-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009F:EE_|SA1PR10MB997714:EE_
X-MS-Office365-Filtering-Correlation-Id: 416a1c0b-7308-4f39-855b-08df5adf7617
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261022115727099003|261009223027099003|13003099007|261026121527099003;
X-Microsoft-Antispam-Message-Info: GQNCJEmZjyHqsB9/gtHmeGO8hkR8L+EHWG+eXV1rLKlU8eY7gGyWHsSyBRrTIz/6FWFF1IGP6bxi/Er3aP6mb1waQETlzQ2ppf5BP5TIIuXVr2wWI4xxPTb/aHZu8iOWyFggpRy+joBixoWfEopk8CE1bUaaR2KRoZJ/9JoFDSGliVAbham7RZUnVQuvT5fLxQt0Nm/ad8EvyUrzt/wCz7Y/xQeNBPP5Gq5pYSUFVOFeoTE6HWoY9XBrf8/YtQL3bNmdcU2eiW248iFQG6+Z4vhqycfhdgY+AMRnimqzF6TqgMC9wzd8eNNqCHikmwISafyq4hiR3y4L5xpZTZjx7A2q4Oe47Ci24xH+Fp01wxb6KCQFm6oO4k4FwZW9GwDj1bnC5CeSvv74gqzCesJso3ops1tr10c/hgRa2wcIRsyIfetPwsV2ifenEVNkVaw7RtbrMJ1Me6GFz1ukFBm8gNiKbX6lmHDpGRwGboHRn+OwmCavgUy85ZVUYsAyCZV6826Cev72iuZ4pKZ+JcuO+SX07WGpTvEzgsNLNCEsPNYCPS32uWw5rDf5gmeAKKk5oXbeBQLau6EK6W6L6YuS/EdaMi4vi4yCTfEjl2EX8f9NB43GnE4xjUyTWDiQVUgiiEMhZTpbHNtwPDLSiRvkmQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261009223027099003)(13003099007)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mOhlMZQc7dIgh6JedHW2qoeWsrdnPs2q/MovdoLpylJUZGXuep/8gsGOL7ytT+c3COX5X8P0hdxAQoALxK0GFFJESOJKV5xWEH+niiel9xOcaANZeI6sn+cpU03uThq7x194+qV2a2QE6e9KEEj9AHxJYfU5jfqZmraG59JDvLsxLWrRKkBpuDXv1adZNVRT5O1oj87d4VvN/6Mb8grb7R3HCv3YAshIW0Tedm/XA2sKqknrEID9HjhRisL5euCL4QMDvyBASJi60FYckQ2im1cRQJ4H9emOzCgIlCsL/h5b4pz+PlVTgNC2VnvqIRik8SB3smSKwUxY17IHGNoqa7cyDhQXI85W1YSZelBqgKUNYp7TqaRbf9v8BjCdXXGdZ1lSoN9WoPZew7E2IAzjy5fET9ax7fookN4148PKHQTtq0JueDOWj+THPmmTaRIm
X-Exchange-RoutingPolicyChecked: PPTB+J5GdZX/FuqS8z/ib6if6WQkCQBeFZMMRekqY6ya7vqBvtk6qd9Tc3Jji/0mOhJT7aESYl3F59bhfWF6yQQQIMZAgS4p4GT8ODyhvvwmVvhhMRtmICpuQNJN8B/+yiuBifLfkcgXMvLyWxa+YTzQAVsGCWqZB2zSkqfTjZ8aykcVvwsUOu1BRatoNVK/lIvEZ/itKaT2Ak093fiXGRTnOxM1g3keNTqAe7i2Ob1RdcQRofbmMAkEETVtLWoqRXBE0Ey7BnqKg04Pxnr/ggCSwC4liajG/9O2sFNfeAHl8ACpbpwDJI1c0M4arboqaRWgrZl3gkmTIrtuPC17Kg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:13:11.1709
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 416a1c0b-7308-4f39-855b-08df5adf7617
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF0000009F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB997714
X-Proofpoint-ORIG-GUID: DnJT7QsLpqBSQQMPr8yqLikB4N7_z9Wk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfXy+U/G1Mtgkux
 Uf0rvNbijlDcxJal70OsbTmOTOtKNITq7SRfWUTXag2L1hqVgaLjC2UoRdC+YZwfB+RvxmNi0RE
 gJV9WnQUcvfxE6lDep1UqcMDDLGSvNvAl9iTftK2CKToTUYUqhi3eInHZIQGeYKqJglxG3PIiAL
 SkYcvHaISpdXAmGyQ63ssjVA2mXio34YoNgHJpee0wc+Ow2QKHK1+z4kWa0SGsJYqRjfLWTymJY
 wMiQi0+Qma0g7Lw2Jn61JmxV07Yezn5Ko5NO8RYyf6994f4HRmSP/jYh5geHe8xyNf+C0QxIn7d
 i91NtHGGeOJrHMu252HtInprlGcC2eiIvks9gCKcaSXkwV28oGFMZ0pBoCxjzmS0hA4ae45V6qu
 aD2IqvvBMixjgViEvJSHtWnawcn1Sdnwp1/khmS89pym06KihB/qZJK4/NepWc+6OniWOJ8xgjW
 iaL1pbVG2EbFXu1rk3g==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b21914a cx=c_pps
 a=QXY2dPTpL+Q+r2h5MCHSUA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8
 a=sSx0bkwBeTyUr5H3YWMA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfXy8zE0A9K92pW
 YS53HRc9a9jMT2QX3KGLP/dQ0iHpy7WIVW8Sr+iNWPH2k0yDV3r5xk8jfoKZoRVrYgnCv4DMkX2
 V4OdlwTUUuLEzlYCROY2Id65zmW47PU=
X-Proofpoint-GUID: DnJT7QsLpqBSQQMPr8yqLikB4N7_z9Wk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150076
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:13:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20634
Content-Type: text/plain; charset="utf-8"

A recent change in bitbake [1] introduced support for boolean variables
and follow on patches started requiring the use of boolean True/False
for certain settings.

[1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v2: Fix bug in script.

 .../recipes-ti/initramfs/ti-core-initramfs.bbappend         | 6 +++---
 meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb  | 4 ++--
 meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc         | 4 ++--
 .../recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb    | 4 ++--
 .../powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb      | 4 ++--
 .../powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb      | 4 ++--
 .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb            | 4 ++--
 7 files changed, 15 insertions(+), 15 deletions(-)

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

