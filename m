Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12400.1796136727669449904
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:52:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=a3DgkDFq;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=lEwMjMQj;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1D14F04100112;
	Tue, 1 Dec 2026 08:52:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=a3DgkDFqGhRYMv6SFkKG35fkUtS2nNTk0dtrwSz5B1Dp8UNCZX14qAdDP
	5Gh/rkpVlt5mSqa/3//rD6UMUA9pR84mDz4ahtegsTIr94YsruFW3TJwUVQqkKxw
	CZPlNi5h64d5yUhX6LctrQu9ggYUNgjrqqOuotUGNwYBg/r8bQOiUQ8LEilOjluw
	uTHUYI88Xmq6g7nuinDPWwsPG7pScmULV5uOOaa9lVm0N+YgGUAHepLD/eKhRr23
	nUyU+CYfg1lTH2xIMaWUQeLvrhukc7p8L23m3jdsaDtHKV2ziO5fSBpSwfVpm80l
	qHN65hIAZtaP+6x8uPNOju4JgbV5Q==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013051.outbound.protection.outlook.com [40.93.196.51])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm93c1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:52:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J0Jreagtq8rQ0Gj4hM79BUVXDVDp5RmAIPerIWxw5hwlZPUNnSjlfR+e7qxw4OIBXrFDb//Ge9pAKUgcyHINozjk1mRWQIFadL69wCVLCclPiy8+f0c8oNbBjHhqoWqrSYwrfq0Lkl8WujILbgOUNQKxR8lJUvIeTaJCNfqclvHHwiGs8Pw9y3FboX+Q5Jj4R3flGGTVAnMsroh55bZZtIfmY2ZnjJLHlKMB7OstjEOj9ojyJVJsVuxgEHp2RANl7P7TlQsGbpEEQAYcH6I1wCqASIGnEQBLQGCzUIsOm6v/1bro62tijV3YvdSbQn0P+b7XY+lTVuOtDyCyy8ONig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=JGWASe3slR5AYBt64fP1CG0NDCpA8pUeAQ68a4iV9vITor+cf3+HGr2gkqO9RuQGZF0jtN5GKXm6b41E49BhuyV2Nui4vTbthjoJvFNGIPHboNFphUGkg0NtD+MGF3ayp1F+g//N/qeudZClR2SQfnkXiEOBWQChRDXuZte7Tc6rIDdhaPssn66W4ri9v+4rmpEdqFRcAH8HpGb1x6+8czcQ+dRhMrgtYuI23+tGEJ0mgx09/ZFQIcTlrD0lj8LLqB/Go62+xHOMhE9waAQNMgNZp5iR+nFto9nrCnBtupph7iBrRWLL/K5lFxHgS4Tv7GV0oqqMMq2QWclYByjMag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=lEwMjMQjueqPFrXt+N8pgCXrrNSgkpKyF34W0YqN8RExlIRsKTYfIQj04/rV9Qb346sisV2K51Gxx9c5qZGZe/0OVFH/HpHUAWFIrFa2KR+49tQsBldMLFiI6C1MyuBCagdNy3PwytTrZ869oFBU+UKWKQ/pLjLz7bb0pK9NcJY=
Received: from SJ0PR03CA0076.namprd03.prod.outlook.com (2603:10b6:a03:331::21)
 by FT1PR10MB164148.namprd10.prod.outlook.com (2603:10b6:170:32::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:52:03 +0000
Received: from SJ1PEPF000023CF.namprd02.prod.outlook.com
 (2603:10b6:a03:331:cafe::87) by SJ0PR03CA0076.outlook.office365.com
 (2603:10b6:a03:331::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.522.4 via Frontend Transport; Tue, 1
 Dec 2026 14:52:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ1PEPF000023CF.mail.protection.outlook.com (10.167.244.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:52:00 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:32 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpWRM3612884;
	Tue, 1 Dec 2026 08:51:32 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCe-0000000HSgm-1uh8;
	Tue, 01 Dec 2026 08:51:32 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 08:51:31 -0600
Message-ID: <20261201145132.4161842-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201145132.4161842-1-reatmon@ti.com>
References: <20261201145132.4161842-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000023CF:EE_|FT1PR10MB164148:EE_
X-MS-Office365-Filtering-Correlation-Id: 3934d125-f977-4ee1-b973-08df4fbaa7ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: UgPSvTay6XO2KC1HeqClmg/6qD7/Jl0pFw969J9pulaMdBSQMyTE4uuvdrZ1jA6jDcT2tXO5OOmyJgufyEsKsBU7jKmK9koORCGX112zHnuDoMBLOGK16g5TuWwQE+U16EClGf4xcd72RGzqcin+mNq46FkRAYw5caAB+06XzWILW8A3FVhZlCThVzNddG5W5uUR8oxvptVxbigmMmMzjTQZ8e6ZcYdbSh31YlfEp0+uaa2ApHp3pqrAd6eXvH4pDifqk419vky54lc+7B/JIr5Ef//mXw9CiO2t2qpC/Os8VoWJbfnPX2lJw4Pc5SX6axXH7GF7QkXQI+QTJpaScdoy2n84JyOg4GtCLelt3YUiCXA1yr7IuO/mjhWCh7zgeQJtbS3X6+bIUZp/E3eMlNvqw9g4ABQvL5NxeeFaJIxSTptUiPb2UXvxYCou46bu+G98bCFJc6cWXHLKsOmDYVfDnNm6fJyU/F1xSdyQjuaFaHf59sLF6vDlfY9vB2+yViDBk+z12lfzm9lQPKitobE/q/vUFsx4648kf38O2qQNgEyrX0+9Je9CkUlQ7eFpH/OF7PXfk61GHdWFc7w+P898fEfWHc60ITctclxO0Gfr+khdww+WKZN3CNZdKsj5TY1jA8l5X+980LZXQA4xoqmBIiO7jlDO9icH7hPH1BGoyoTtF43k6UvtM9ftnQ0tE2ZbL7EA1XZmxEFr0lbOLA==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gMEOZnlKmP5JSswj9iVEuIhHX4vdVEezUz0Alox72MRRmHhlzdjx5239dMB76XdlWXe/Lch5x92YdWKocXV5v1Ej1a8jqXq7LNhgqVQV3ndIJvV7lTg64ciXwWTVvdqU8Q09hPV7QAenUjqU+bU7Z+0d4lT9arcrCGY9iXhlw5UK60N+YUlTKihR3u2T9CeWWcsK+GLKOnpJV+N0fsLpvPBpasS2utW63UjEG2NixaMnEEF6PLHmwMMpwQCJj5yXOvKQDk+O2p5IZSMe/PVNydoYRRrZxebBAjvXRUIolu9+jVHSVDHXQnCMkOkoW/zaxC4CY5kkRPJRZ44M/0Vvk+Rx6u4DCAiWZrxRDgLQWNybLfso/+3YGstT5sFN3hSDC2iLmM6I8YE1i+dfTGvwA5cmTsfoRO6xocnAHKeycl3Lw418M6t+I/x7jYi6fiNG
X-Exchange-RoutingPolicyChecked: VprEnrQJJq18h8vwrIcIj0VEF8Y6nCNJyvtDDqoU5iEu7VY4fEcRjcsfGX83jE735nkIUIgylPv+PzSpz2VUNEzcC7cEpAEZVkZjlEWNV2mnjMaIiF3wmpCAf8mzFO1OaiMGfyCCzwyxY1alCt+k8pZ6I9MKpIBMvX1N5x1ekfJoAzUlZcUFO/LnpyjeE/YAGBDB6lhtkTcmJaWkMAle9LtYVqBe+JSGczsbxB8DOuggY2X+LpYatdmKHei7SpwvqGDgdL4XQ8eoHGhQBXvJkDJ4hVvYXEdJC6AMnvpWDS1uWNSEhMQMBX7AryBlhVs99pm/LiQaZAPgMUoFbGJ6vg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:52:00.8316
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3934d125-f977-4ee1-b973-08df4fbaa7ec
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000023CF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR10MB164148
X-Proofpoint-ORIG-GUID: pHug6rGETFKDfLwPa0ZEQ0SK32lKYlvo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX3H6XEopiW6YS
 IyAzLb0WqeaoN9iFWRbKGDDAgAlGYMCElqPIcy6P9SL1tR5UrNu6Qc0GnECNhiyxpLgqS5lw3qB
 zxffzSchHFdHRm5UDNAGXN24zCKjamg=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0edf16 cx=c_pps
 a=021mb8W6rIxzgUEI7A/+3A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX68EGaIpavkcR
 mMG9rgOaM1wCk9rdb7ocH+PlhaKOiwOuOEl77yV8L3t3Ywc7g/f1ZvoCTI1mjSspEODjnGk+B1o
 m8E+OVH0QJNJX6Lr/RKbQGwB1kY74nF/1rhFYWTK7vyiHo8CnXIVi1raplzNCF5AskCBof/76Gr
 3/o6l6E7f3J0unaFBSoUMyAeYr29jwwltV3PIHx+yB9QBj/ucgnrid9bAJNvkwqJyAflH0DJN0B
 FDOemwBYkrkwmESa6gG4q8PwLLFTJCLeU0BMZ6ZOW0HG2ckcQXUrjQlYQRY9NtCsHVUf1Y2FTee
 USmWb/CUJ+K3agQt1mGwBah9Q81yVJyouueXkx2jFa52y3c6HzbUUvp3ZK2euCPlDEYCu/qDDeU
 dJQbco0/+jbvDrILqmdoIJogMRrInfF99+i33W9ntO7jvhtxx+Qnp1rtSFgZmihn87LrHR7OLp2
 0tRZCkZ7NA8FdOD0UpA==
X-Proofpoint-GUID: pHug6rGETFKDfLwPa0ZEQ0SK32lKYlvo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20576
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 .../recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb      | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb

diff --git a/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
new file mode 100644
index 00000000..9b7d2eb6
--- /dev/null
+++ b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
@@ -0,0 +1,9 @@
+require u-boot-ti.inc
+
+DEFAULT_PREFERENCE = "-1"
+
+PR = "r0"
+
+BRANCH = "ti-u-boot-2027.01"
+
+SRCREV_uboot = "ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6"
-- 
2.43.0

