Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12804.1796136715944532646
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:51:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=YbiBrwyz;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=ggOv1nvi;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1D15WY4100134;
	Tue, 1 Dec 2026 08:51:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=YbiBrwyzzK3/rsIB6lPIp1ex70vH3EDirrS6SIIhHSLTctnCNFVJy23NT
	aXJ+ILcJnH9kuVKnrX1VAdtkDbVFRl3z3oozUmq0xqX+ntM9ImH/QYNfJ4sx4Q79
	qgTN1Qxzca+seG9XxWOpDTuLbeSS+aWeJvFbvtCri3zwrzQRfGvaKaHBJRURvm4/
	BKzqt6oMRV+7PfKHaIfW18MlNE9+pR4zaFjnGiAgG33kTF/8XkARBxk67GR6bM3R
	vilNpyf/xi2yRnFpOfULzDw5WoyYGw2nXBUwHkaar/LPfKnAtTN2XTMZQ2kJz8NL
	CnfvLP0ZRBMfaO5dQgKfF8OLjn+LA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012050.outbound.protection.outlook.com [40.107.200.50])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm93aj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:51:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbMYwpoEvA2uYTl/klxHpo3g6eD5KDuPcLgUJHBnlbK2VH1ZDezNVwdtUTIaZaIrTMbLtxGu+s7Je7Q87VIfKy17utLOWixEYONuiWC7pQusaHmC43e3kS7w3VZpZPCDFHrNYDV6Th783RMElBAZoQvoVt7ctOVO4eEPeUeEbkUDEReShqVCiPFrsV9Mb08EKEQrile1Xi3Q+WPjZw9uJTbdFhMXO7H8zP0FFc1J6+XLOCgCZyHNDohZxhPpfZLeGZ7khmlDzeFdIdBT/GwLQHeG/nmOqAoIpVArxoGlG3XmQVnL3kIiKFvaxiY0BT0geFCIVAg1kIrgqsCQai8dIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=tJPVSVcvSu9vf4uGKXTNGFLnAoZZCEs47aTHDrylge+aJkLRKxbEd6CZBZnwrsvCGahUmxwkjqTW9HewXW9q2RbKIBcqDEunPZf+TG8hoFJKDPeJh2AVXDD8RDsSshUhtbXot1C1iiRsgLYKGgZTKLZcBk2GyjrYhqtxafPOnAI1InXljnK7+CEtQ5sV9pk/DzzUo41FyJxBWb45ECSXXBi1OD+pnW0WGqdTRaCd5tLG5b2ZQ7NCAuqf+TIf3fag7Dmfel/s0fJsU97Z6lspuKJ5D2o5ZWrhENHcF+DM1GHdQU70U1fquocCqriBzzYjiyHF1jDhZloY0cBO7gIaiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=ggOv1nvi2lLcrZFObV7EYNiVhp0aLtoVCbZVG0ztrEZPQehIkJs8VYL4WYRfamqZijvl+N01aSijoJ10y7zNW2VgpkBfy5Z2uHyvCUvxTDrsYJuMQaAyudfg3ANW095VDYjQbK5W1CEnh3j7L7KgoY7vZObqoLVVhx21qV1pULw=
Received: from CH2PR17CA0016.namprd17.prod.outlook.com (2603:10b6:610:53::26)
 by IA3PR10MB8538.namprd10.prod.outlook.com (2603:10b6:208:578::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:51:44 +0000
Received: from BL4PEPF000003F4.namprd04.prod.outlook.com
 (2603:10b6:610:53:cafe::88) by CH2PR17CA0016.outlook.office365.com
 (2603:10b6:610:53::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 1
 Dec 2026 14:51:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL4PEPF000003F4.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:51:41 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:18 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpIbh3612441;
	Tue, 1 Dec 2026 08:51:18 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCQ-0000000HSfy-0eqN;
	Tue, 01 Dec 2026 08:51:18 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 08:51:18 -0600
Message-ID: <20261201145118.4161788-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201145118.4161788-1-reatmon@ti.com>
References: <20261201145118.4161788-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F4:EE_|IA3PR10MB8538:EE_
X-MS-Office365-Filtering-Correlation-Id: 552ea919-022c-4434-f34a-08df4fba9c96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|18002099003|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: /UoS2WuYq1BPKY2maH7Xg2yp9FqeaVhHtANo60WOE+bTjKS637T/H8G5SHPGAdW0Epbpq0Mp8ZoBuvQp6nBAXeVVtizyubhjnEkidAkL0pYVu74zxDPX25FZsgEtLMt/Yo1WVbF6XBMigRJ5/AAdj6WVawbV6h/3nLipglRCfJ3cvBSfx+ghY3cyDVlQRZW0HFiBYTlvtCedasbNtFKX27xDCAAxyf2OAwUePGwUPflRtxm0hzcrvNX3iKT1vsYWDDL+7qwXk5us4OCwBJmi/HWdPE3VbHKcgPT5zRRAw8KFU5BxKcBFE7pWmypDgipAE1X9ZrjlpsSrmgpfwpQYjrv52gxwuERJWx+tkXAxOIoCgZXWW5eAEuD6znpkzDaiAzJwMdNq1FDh8dS0neTwUtith6Zw16Jm9xA/gy1Od+5yNGR/M3JKLBBBpXs1uGKN9GphYYpIYMnS3fzw+y3pmJUv3U+Zq3etq20NZL7/An9RgaxCfu7RG2h8U6OgIskexlL4nt/725OwY2KLKVjckuRMEZpKFcgfh5WM96er5hvplU4k87wQ5iIImXxL4buQ4wo7DXq83WlUPro2EaNZB767nD713tT4ESqAvV3hqfwTg2MAkZ2dFYCMZ/iF3znP+SCAI+YqaCkdU321+UYvuAPZsch7P+ceADfWundXNeOxi34E3OyaruBv7lXFJT7sTlLmY78h4DJG24MkXw5yzg==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(18002099003)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oBoPJkG1dfwikBdk93zcX/EAZjeD7SBzg1Bfmxgjnqg6QN9UryG2Y+Z6DHI9TL3JCMZQkuVAMkC+If5qrxsdJh3vn4ZeDd8D5PYxQbXhjDeWC1SZ6NmNdyYwBfIPBg1hhyEtfredA3iNZ0laeOvSozQWLLkcwXP2cVnk/Kp5e4/rnwajAq8IP5OgGpN/5OLOYxx9FEcGDqyxZbHoCtt2662OfuwLa3u2/mLrF+n39Dj0AySOf2qo07R0J0pXJTx94ThRabCP4mB+6dZzch8nEiHP5RcpISGYc50iov2wWXGwcYFKF3swfOS5jxOn8p+dNMXdBCMYSHuJHUggjGT8dYcP/2vANbbzNm4GNXhFxsGtrrsjAElLQVqB/AL4wzcx7z/4U+Gp/absnf+OOVeKiZKOCBwz3tXATZ/0LyihceN7Yc49FEIY/y5YY7fBQ0/i
X-Exchange-RoutingPolicyChecked: Is1j0JD9fZp29JNkiCfq0cKBumOch4H6dIkB6ShuUW9RSOUzE+doJV7pUU/3bMiyV5uaMQMpuCBq6NCAhyvyHVHMuCp53X7MZpZMh1YadFJJ91wrcps/IHcwbhONRW7jPWSyTbOjx2ctpNSlOeen04DN86V/PlO3eXo7UXcrXQ71ZYKR/Zmfaienj6emGgMlLXFmNRhHP2Bz3tGZhjRyU0s+sn4tXbJTVCHk+dnRh+Xrpq4QFOX2CTtVecyASURITtkzBejB57nmuuIxV4ZXi9ip6WsHCsqzIUW6Wh1rsEyphW9rc15vDSRKs7bTuNatCM5Pij2O7Wv8n4n5Oj3sNw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:51:41.8415
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 552ea919-022c-4434-f34a-08df4fba9c96
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8538
X-Proofpoint-ORIG-GUID: n8wmzbfyC2sVzBk0A3LNrCyX7SlR9OnG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfXyTq9VXE1SufX
 GKg/MYTLDlmSByeG8HuskQv++cf7D+zEjVPIMIglerZkJjugoe88rxwUdKI4J1ngQ+rw6435O1x
 y18a24ie77OpUJaa2haqI2chSwylk8s=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0edf0a cx=c_pps
 a=ZVLNonFp53krOPJecICuKg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfXwrncsuN6VqAD
 V1V0l8Uqp/7HfECPxQRl+uAMdgPG6t+TArUqJs37O/Fd7Tc8wAUha0NtiNpWYaEYvnMfhx9eCa9
 sO6PWaUlkCQEpGuHN/RtV3IrX47IYFj/sgrUMF2ViXdXCrbRuyvq5BTmoGHw8wrEyZfI1sB2Akn
 hLtdAR5FOeTTQhjPW6yKNpsImvzQmGGDXzFseNuSgBTTitWCnLM7lNrca4Cqc2HFitPJk1waNSb
 m1HBvUTDJeFnTy9ZSszv99T5KzOIyt7tvxpAnw4cdHuj7zZ6/EBScNrOkTofp1tWg6ly+Br8rqB
 1zenWfSXevkxoDtbL+riz1IQkOLVfBmVlCBsOPA9Q+JytLynzm6ZPvuXy+pouFK3Qo14E7mp2dZ
 RQl+L07pYeE5Kq3YvwFJmzVZR0y1SdGbsWncYR63wD6wwAPZWOPcGBCas0wAZw3fehglAfs2RJb
 9ib9gIaTv9x+LL79L+w==
X-Proofpoint-GUID: n8wmzbfyC2sVzBk0A3LNrCyX7SlR9OnG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:00 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20574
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

