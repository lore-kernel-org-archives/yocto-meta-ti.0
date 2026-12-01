Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14951.1796141653033629855
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:14:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Oe9oFCzL;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=dqXBtgQH;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6W26666560;
	Tue, 1 Dec 2026 10:14:12 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=Oe9oFCzL+WqR2bJvEjzN/yDjtLrhv959D+ae5rsIgHT1tikIDEh9PKIaT
	XS8x4jRuPqpA9m9KBrnUzofu2IhHSJQTp2xZwkS8bkck762E6ln+h4qIQBpsX9rS
	ICJtGGjHpnmxFPyYz2lIp1joy0uVbaBpHA1lgEhhqfqEV22YK9Eq9KVRsfPgvX+4
	aHMB65xJQ0FirPjpI0YltHtGgjs6YdpcnM0sjLcFmcT4nOUqkkBTI8azX5Wyucg3
	U91AniuOOxGIDwJ+5HKJb1O92AIOcHU0rWbwz6wIgg0sIuSaOhT58c35arIH2ex/
	IIXfsZtoCnysQG2QYt4CohvTxFsTg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011003.outbound.protection.outlook.com [52.101.52.3])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j9tcvjmb7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:14:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AYsoVb/Yt8QuVRLXHyAKZOzcnu8lFLsV6bm1wB2Swld5g4MAIm3cmz4tZ+d6pB0uM+ZJ72n0LCq9AFeVnGLlYcp3ufYNERA3Bn+DeQ6/yhh1SC627Gg3vq4Gn/oHUgpubJvgt/dMncdaJfSrnHB7fJI7xzR8++C9nTfoHgtC+XS/yYTq8Q9TPx+8dRZq+A5j90gr6hmQA0FQ92kGtx381mw9hC4tC1t9412mcQ3glqrxtznozwfFvLWRs89eBUVulXDFKxnvjqOycwbYsj1Tde4xLpX3REW71m8dCCjxS6FK7Dgt+qBzRC5wC7LsE5hRATOT+t474lnmxDW6h2uk/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=WNIiChNOBbii2wLFARL5flyfCpCLBcmLTvrbMHEaU8K6BKC+Pi56m9ejjxMUzVv4po6JqcMqyDHWQOny3RU1HutC9RfVHxhBU1X3mMl2bf+fDr4KwBsU6OSUUgCwGR7RgMQwA6ahERyBFf+IXFB0xNv3AgJbYyqPTRS2U4RpW6Sd2ZezrrWpdm5MINKSgECcwwDw16576CtBBpVqgWR1dbVTYi6YzyAWSN1aETpnSRYVAVDdrAmvN10X0Xrwp2jULHTszGRNa1Cz/hpXpknjm5l8RC6LCU8hGX1CjG84S0pCFNpG3ACnCJRChLIqSTb+Fa88a93tVDB/HRJJi0YYWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=dqXBtgQH6u0wF48wc+qm+1YfFIdcZv3iMuYVyUDg0qt7BovNJqRpoqK5z4MP/wTZK2EXB+9bhek8w56dwB+Kev/6VMYWxTs74NGSTKtYsuZKGrRGj/jbBSH4toWYTc+f1r6euCYFgzax0sVJ+OGQqkgT5HQWJ45DYlB5OZtsEvs=
Received: from CH2PR14CA0009.namprd14.prod.outlook.com (2603:10b6:610:60::19)
 by AT6PR10MB987455.namprd10.prod.outlook.com (2603:10b6:170:113::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:14:08 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:610:60:cafe::43) by CH2PR14CA0009.outlook.office365.com
 (2603:10b6:610:60::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:14:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:14:08 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:40 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:13:39 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GDdCH3738018;
	Tue, 1 Dec 2026 10:13:39 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQU7-0000000HTxQ-37pn;
	Tue, 01 Dec 2026 10:13:39 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v2 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 10:13:39 -0600
Message-ID: <20261201161339.4166714-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161339.4166714-1-reatmon@ti.com>
References: <20261201161339.4166714-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|AT6PR10MB987455:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a65e487-c9db-4107-cf80-08df4fc620c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: rLNOfJArFmJ3RNgXH3lUYb9J3T+8Rl4yYP2hfj75FUUB9VYTbhla9Hakt8F+2CcHgaVfXKosYER+nA4O/ldPdEeq69AXMGiTEb+JaJUAliYDgRTPoCFpHuGRVwGOEGuZUd62nTzf/w/LxGUmULmGH+CSNHGLH4lcMMhzR2H3rCSYKIW4q//3vGNdMvmGc5E0AXbSW+cnqIsf7Rv+TAHOwQbfWrEn0dZmkdLgmLWfOBl9xAutnjF5aQ4IywHmnRW34M7LC7DhlsyAi19DBEg3i5bvDRzSNwZ1mk94YtlP84385I07y7hlhaEGmCCchlN7vyo2KrL7IVp5fx/Ta5GD93GnugdTjlbB3/Yu+HZlhyHEcCIJrDDwK4dX4bbrftQfyOG0RI5kBnrMCEiKokGi9iub48K2a6AW8El7P8SFWe9p9r2DA+p9IbGw/f7VCvPnSMBR3iaZbPphw1/h1+RAMpa44Lqru4i/0pFkhEQwBHXxBoMAQ4999M707/ruzt1yiihSifWW61mDNPv+EDyrwkxzwHQ4qZUnKtK51m9NIq3uOa0zhoolN9NRE78JafnAYVEEuMPc6WYOOIRFJQSLBAAQ7bjo/sehqc+Um4ehLVsLk/ybVQMYFfGjnZ01meL76Z4pskf3iHQZfvBYzPfbBb/ENs6ANyMcIKZe1WPXnFbHVBZMuIUSPEYuKufWpK8VNx86Fpr0K1nOmXWGDbU9iw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: S+YPXhRW6Fl4LFlppMBRo1HlmL4q8z88/tDyiKqrezP2d9wRh1CWPRQKTOShRKMPrqgWRVckJX15xcntwbHjqxQ4q988w7sqzVTNacijcHR+0oA7D+LBgDqW/5tU9k2PfaPuVurxOWMO8gqKVQtGySoUVFmJUOgjRsS3b2iFqzBXqceI40wcYajoYiL5h3JFrptPii+h6H61bfgIVQXIYOb/inxgGarae16BxZxSXGQfojiAPYZvMVLKo7ul+kruDO9OtHBAJFI6kZMcsKOVzoQf/fAznVSjcI6/7A1qQr0Oq8NxzdcEw4FKa+NF2Ky4uFiUm2k1JYjPWQ7GlwbL4hvX5aDbbsC5o8Faan0iQghOGCSjecqTLmOydCrH+B2dWzuDoTfQ49u2wsVbIOqbdsKsmvQiRoB6PFqGRL4DqhCa3LIvxI/WWotwMg7+q1Cj
X-Exchange-RoutingPolicyChecked: Po0PCis4idNjz4GTy6K5I9fIxzCgYjyyGy8Sd2huWGI9Ov63AzCDf+XvePjk4lRisJISoihMXUGEy8LpSTUfiwPfWVVBr5hiV3s6sZ09Pdla8rUr1ap0FtU4a9+wX2zqvO4/bewq1qVi+DHQHkUBWhREBe1vt+vuYKPxKrjSsvdn5LwQDujcP3nDK77fiFo3NYjuJXgOrDX+pl3qsg53gmINNfVL28pMlzvs9SHsCx55g85ML7gtiPov/hfH8+83RPTZmH04rt86MOwBwi7LtK5hyJELiTMDvb8KdoNmzEF18/p1JRA5soXsMRL/gnLGGK/mBRqXqEvPCNFcDFPFIw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:14:08.0870
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a65e487-c9db-4107-cf80-08df4fc620c6
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR10MB987455
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b0ef253 cx=c_pps
 a=n2iMVF0J/Egc90AivcUAPg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX1jDu4RYRWVDZ
 P6oguV7ULJL3RktI6iYn/pnBCq9qzKBJpaefhScrHYsdZbnDmG62vG+dA/mPMTgsIgkO0mrqN00
 Ft3axcYVtutxZbHuO49wHBcyHHwW8uM=
X-Proofpoint-ORIG-GUID: G1KJiGyEJaBPaGmtQpGpYOKWfx9Xqmzj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX7WifGYV5irkS
 6iWqz6KanAoQ8krHn1lllXg9QFaBxSub1ZFPS5actz0WZRp4FkJ1TB4zYuiZDMwSzDIk/F4tXgY
 TgxqyO5HedHCnqNqPLdlhxJmnA8RB4vJj3uVCY09PbmjPXtSHhqHPwpsf4XLCBHepwameYbKzAf
 GgyqdGVqdYOFtso7Cc0MiE8gLItx3iIMfTZR4aHK+xO8aK/vWJezelnzzvTj97rYTulRheOC0W5
 PtPKFGKZhmUYVTJDskAqPVX3fYgGfmb3hyhrCDlRPuigbfimpplpJonHxSgsFe71NRjdETW71wP
 4gjZ2m4xxlRJ7W/lORMYvPipphSvPPqUmewnS+jBXtJkYFXXl3xNrmshrE668/zHCLmlJT/jPy1
 ms9MUEYnBouAywV5U/MmTM+8XUwrdSeSYEhubP917RU8CEXLvVz9PyxpUX/L7F03S7IF969C+tF
 uPSHHaHI56vX15FU7hg==
X-Proofpoint-GUID: G1KJiGyEJaBPaGmtQpGpYOKWfx9Xqmzj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 clxscore=1015 spamscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:14:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20585
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-bsp/conf/machine/include/ti-bsp.inc | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/meta-ti-bsp/conf/machine/include/ti-bsp.inc b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
index d9f59159..c55120de 100644
--- a/meta-ti-bsp/conf/machine/include/ti-bsp.inc
+++ b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
@@ -3,7 +3,7 @@
 # preferences for kernel, bootloader and graphics components, as
 # well as a dedicated machine override.
 
-# Supported options are: mainline, next, ti-6_18, ti-6_12, ti-6_6
+# Supported options are: mainline, next, ti-7_3,ti-6_18, ti-6_12, ti-6_6
 TI_PREFERRED_BSP ??= "ti-6_18"
 
 # Use bsp-* namespace for overrides
@@ -33,6 +33,21 @@ BSP_BOOTLOADER_VERSION:bsp-next = "%"
 # GC320 support requires out-of-tree drivers not yet available in next
 MACHINE_FEATURES:remove:bsp-next = "gc320"
 
+# ==========
+# ti-7_3
+# TI staging kernel 7.3, u-boot 2027.01
+# ==========
+BSP_KERNEL_PROVIDER:bsp-ti-7_3 = "linux-ti-staging"
+BSP_KERNEL_VERSION:bsp-ti-7_3 = "7.3%"
+BSP_BOOTLOADER_PROVIDER:bsp-ti-7_3 = "u-boot-ti-staging"
+BSP_BOOTLOADER_VERSION:bsp-ti-7_3 = "2027.01%"
+
+BSP_SGX_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-sgx-ddk-km"
+BSP_SGX_DRIVER_VERSION:bsp-ti-7_3 = "1.17%"
+BSP_ROGUE_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-img-rogue-driver"
+BSP_ROGUE_DRIVER_VERSION:bsp-ti-7_3 = "26%"
+BSP_MESA_PVR_VERSION:bsp-ti-7_3 = "25%"
+
 # ==========
 # ti-6_18
 # TI staging kernel 6.18, u-boot 2026.01
-- 
2.43.0

