Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13736.1796833084385780736
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:18:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Q6n3yBwX;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=DQwOefZ0;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9GHAPN838750;
	Wed, 9 Dec 2026 10:18:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=GtCl7w7ACyMUcyt51bKL+8HAWEGGgk4J5StVftxVL
	ME=; b=Q6n3yBwX5BH5YB6BNSd4qyp/ZO+x3oH6DRhD27xj9KR1qSzsrnxh4b+Wy
	7YZUR0dECrJKlOvRBXqlN5C4V6O0wGt//bXWbydM00XtjV8VlJpIuIamr8sC8A7e
	pTxenYNzJEIc6g0TQcK5MAy+hHdgWdHF4U4CB8vg/nRLvi2F3vVq04Ie70tsAEpO
	O16H8TlRxNRvkhrji9VRfYjoyyTEPcQOc09xSV+1PsfWHWazNuCiRTwQMw3dAerg
	Xl5bxRDVYDXG58AmxoJiYBuSlxrylnI5mKG0nqIMdhJxwgmhqWJQUYtNAZSbYDhf
	IMqq8r01DGnjJcSCa7zEdbQAoRIxA==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012003.outbound.protection.outlook.com [52.101.43.3])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jetd24yp4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:18:03 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yKWGkHYxI3JcRLKxHbOiiyI4Vc6VCF9wDiST2caeW2v/DtwBzOSsV2R3asRlB51TuisJBgb7BKGrgf6o3tId4rJnFj0fi/vXuXbMyjd1oaD9AcK9D655oz+xO+TWY0TdSYYSeIY7wkgEoUj83pV93G31onR75mvVwBuN8zpgn6skSy72miqqb392e+/3fGhv5cDwYwZXsK1XTeJ6JuXGgykd50+pUdy+hrlVaic2iqPqcAqwQgeo3Hm2QFPirtupBQTaO6RCNAp8+8PXEmFnIhIcOz6cMPhtmOkav1QZv/1JewzORXTCf2wSGYflSWe8STp9PThyFLVbKeMU3nq3Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GtCl7w7ACyMUcyt51bKL+8HAWEGGgk4J5StVftxVLME=;
 b=BoK7EXoMoaiOfGcF7zL2Fx2CFd2rCrtHR+0+YVxtKauxG6uHQ2RcAhpit1tepkNlHBIGlc0B3Q2YdTLSJtPvwq2Rn/DxgkTtUrpVqsPAHned3RTgHlWIO3hDVhzaD+CBy7zHJH0p1sBkQNMhCaFnJkrmN2FToxybWv3FX35+QNjQQY0BIJBnOrBCHproGMsbrNbAwiZq/2IuGHHoVFLuxSHnCJZVO34fFS927Ni+u7ajpdz32tLfaiyo+fTf7mhyRU5BH7LXSoYsV/vLsZ4BlAe3xi3iHkSV72cYdJysVQkKNQUV2T+E6lE6WqKw68nx009n3dcINv5OR6QcekWyDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GtCl7w7ACyMUcyt51bKL+8HAWEGGgk4J5StVftxVLME=;
 b=DQwOefZ0oJDZv2IqSVWyJcHu91Fq6fz5ZXblsUuJWr7sYbvIbrhyoAV01DwaUsUlNUu2L9Nw58dXUruycgqmZDUP5ohhOoVOvPoJSoRdxEcL2b7jG1N/5LADMiIJMlsUo04574ijaEQXvtF4nqS35GF5ourtyGf7HeUdRhMWKk4=
Received: from BN9PR03CA0353.namprd03.prod.outlook.com (2603:10b6:408:f6::28)
 by SA1PR10MB6495.namprd10.prod.outlook.com (2603:10b6:806:2b1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:14:13 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:f6:cafe::3d) by BN9PR03CA0353.outlook.office365.com
 (2603:10b6:408:f6::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:14:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:14:11 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:13:13 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GDDJ72645630;
	Wed, 9 Dec 2026 10:13:13 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbKI5-0000000B013-27Qo;
	Wed, 09 Dec 2026 10:13:13 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v4 3/5] ti-bsp: Add initial ti-7_3 support
Date: Wed, 9 Dec 2026 10:13:11 -0600
Message-ID: <20261209161313.2621647-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161313.2621647-1-reatmon@ti.com>
References: <20261209161313.2621647-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|SA1PR10MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c6aea5a-dde1-47dd-621d-08df560f7648
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|18002099003|3023799007|22082099003|261021121427099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: hypXcpTDrhz5YCHeFOjSsn64732lYglBXzW3IxMK0aMurC/Ot+EkAcW5iqQ3LwsnrOjZiBXBiKpJADsDxHfEildRAfrA/iK0PMzFfV/BrgOGoylxo7QLo6IJhNJXT/9h+/3UOKVJLSADn1aE8Q7d+UZl1UQCW6uXetxiu7YfhwSGr5RRhyUS3Y2Xly1DaPJcWWqolGB8stBkyNSAzxvTAfKnj5N+LrBJH/3dRx1Tq+xXK5T3SMKGWHoQRRhz/S6lkRtk+GtPzVz7Sat4AcWm/NBp1ij33JVX9T9IeWYNKauB6l08I8wGf56UvveE8WTSsETuLR286j7X18mk038sP798NUtz+zgPJn9GDkQwUMuKgAeFVUQl+jWa4qnvqb8mAy3gPrxQ412H4tV1RZoF+ia5TwvoS1bgrxSzgvX3DNhSHckscMh36t9gNo6ERAj+GIcY24wJD0+vkw5Ep51kdcA65zY+CpuxxoXZTh8JiPTE1CFry+yfskCd3wISsJkTlTtphIOQGEHZ2dNF160QE2jNRBH95l+wlAWsOVMv1GxD8UVg5lIAdoiGZ7X/3LiaQNdmfgWIWSCRd4Bzk6h0KpULkxj97MtOx64FeOplJ8w7feQQUU0n0Q9yyTwQyCxHqoerOB/PFdT4Xx15rkVhcOiOqy7+jq2BJbdP4P+fMvNmiMKciblNCova5bNDycZ4PNFOVt2uTCcwOX7U4bJa6g==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(18002099003)(3023799007)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dO8/XBQo/3h4Xj8/ylacip6CtQTkX4IDL1S7JR8kcQzJ9LTLT2Q+I7gmDByFmrjy1mTonM9rSXM2SOTSiCyH+7v9aGaTpMXc/OCJ7HcCulz9Q4aqWb7tStmC9YBx2VjnPJUXLMdlQbEjhVeKJ0kukDTNCu6JaGg/XcNwsb6upgDUHGNCwPsp8DwPkmsDMxvYwmlIYJjojrAC3WKuPRGNlaWBy2zDdOCemSDk1XBJnpb+5C73JvsE36lMW8XdBodfvVGJHm3f9tfASlNbrkRe54T2aXHV4vhWnQBvSdWrT3IrN2EDYUc2X6HUmZqLACJAn4nGdVpe153vfBvV0LIIKVig0MkqZe7EfPqve5Oq7S2Q0M6S1bs8ryBuMR5Q9ZdoUBKHTWSdj9MpsnkYrGjuyLDM1Isbu3OHaJeIQ5MlN1+SwooiKnRH1syfk4djb10g
X-Exchange-RoutingPolicyChecked: R6L8pZBHbvnSY+dgTHfmW0wiqBRPciV5PC0YrYMn14kxJ9LS59Mj38dzbFRIlUJdmOHUeyw67vxR0oQw6l5xrCc/Zds6QN1iGC62HJOYPlATQnUjtNvbnpoTA7vpCIBcp+GVobf1kot+C8blG6E4D2EGxT5q5wwbxEl+Ipi44bTq31q368Q2xge3m+jknyfCvEMTZbpnHfEn/i4ax9z3vLXhobBj1e8OkNV6iJw5eLPff5+YZpO9CsXzGQyyZJY0sBWe2oqSornY+SBaJhQB+Cu57gs9Jud6Xph+S36yaiJNzSpUIdBUag65c8LmFQ2OR3wApesP7QKuZEMOR7ZRng==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:14:11.8092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c6aea5a-dde1-47dd-621d-08df560f7648
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6495
X-Authority-Analysis: v=2.4 cv=TtRzFzXh c=1 sm=1 tr=0 ts=6b197f3b cx=c_pps
 a=ayBBURk7jZ4GzqZFlR2IhQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=6SeRoBjBGCBi666keAwA:9
X-Proofpoint-ORIG-GUID: x0s6zYJ77-ciu-e82hEKRgtfTBnYBUFV
X-Proofpoint-GUID: x0s6zYJ77-ciu-e82hEKRgtfTBnYBUFV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX355OWfdB+Mk5
 li6IlI/LV1fkchdM8lDxQR9Pf2YFljGZHQPxJj9/FitG3ItAJGA4ZEmpAs06k+KRH3WgyOV79HA
 lTtzjyfaPP9MTucUeHCCdchWcPWzGuvHg9jz0dkEDv7Nm/km7X7KRpTBzmBSoe/07LEYs1N2Tnb
 27BK/LhMH1cAO1MGA7OJgGlXnz9HTDnVd4SMVglLAcWYIqdXr48/Tl4pH8eTn2PNbjDyu2EzdoF
 xvBUkBuR6MnVm6DOWllwc/DrA2TSxU3/FvtlkL7vi5qz6xIYMcYS0mEEngObda3jaYWr5twDFsr
 GCYw5U7craiJnIuxtd/YeiD6KeC510v371RJav5Jstak0sGweaQQfGVNTz/qvKe7i6A9QfIOIYF
 ccezTub3tUpyNU1w34YfJ2yp0s8+jolFj70tzm2yhFeEhEHBaId3ZAyK3PDaqUmo+Ds5bIZEAsJ
 PNY+9lTfK3yEF1yVXVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX8ziVRDTfDO7F
 louUq1xJl1moTbhXEIq8jtRaihpfi8bOiZOou3ba0q4apq6ic5fHIfFdx6BsNxw+MylvxvE9xE9
 7X65k+LFRqoFpc3jB2qdFKAO4dydNY4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:18:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20617
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v4: Disable SGX, Rogue, and gc320 for 7.3.

 meta-ti-bsp/conf/machine/include/ti-bsp.inc | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/meta-ti-bsp/conf/machine/include/ti-bsp.inc b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
index d9f59159..5ebf17ae 100644
--- a/meta-ti-bsp/conf/machine/include/ti-bsp.inc
+++ b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
@@ -3,7 +3,7 @@
 # preferences for kernel, bootloader and graphics components, as
 # well as a dedicated machine override.
 
-# Supported options are: mainline, next, ti-6_18, ti-6_12, ti-6_6
+# Supported options are: mainline, next, ti-7_3,ti-6_18, ti-6_12, ti-6_6
 TI_PREFERRED_BSP ??= "ti-6_18"
 
 # Use bsp-* namespace for overrides
@@ -33,6 +33,18 @@ BSP_BOOTLOADER_VERSION:bsp-next = "%"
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
+# GC320 support requires out-of-tree drivers not yet available in 6.6
+MACHINE_FEATURES:remove:bsp-ti-7_3 = "gc320"
+
 # ==========
 # ti-6_18
 # TI staging kernel 6.18, u-boot 2026.01
-- 
2.43.0

