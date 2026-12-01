Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12410.1796136760670194853
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:52:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=boGeV4yG;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=FkUyJ55g;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D29Fr666550;
	Tue, 1 Dec 2026 08:52:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=boGeV4yGvofiq7A8JnH2UEe7tg6JC6A4NnWiDhULwXB6CYgBFpmr539Yo
	X/6+bAWorOxsNXykbiNw4yAxas2AUwMa8hsa4h2XP8q0ZvFuDCB758GB6Uo1xtVP
	sJIWOaX47TM9GHhPe5pReGtNPpRvTQwEqf46WeUUTSCQ94/Y8a25w4NsEdyjqmzw
	yP1LFjTLJyksapT5rnHfSPdLhzV3Bpq7x+N7GVY1qAAKtcipJ0aRU2rqGa4QWfJ/
	KxPws+4FtV7GpWTcpTCMNQz/t1VaEjr5ZlYDjHU+ur2kvVbyPvER/OY3WYzWJGsf
	jY4zUJITl8IkkTPZoIR3gtdQhbpRA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010017.outbound.protection.outlook.com [52.101.46.17])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9jy3ca2p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:52:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKxrO16x5q1t7evYqZFki4rEavFdwhT3s+lWDIgnkP130pP6T7py8RifgjPmt23NRiLxoajjLUqUG9Y4R1xpz/MwjE4cpTrq60MIFyBda5SXBeKrIUy8Bgke3ldVrDZbmX4u39YCqBxpRtoCekXsyU0LvZ0IJaKYJCB3juLitx/tWK0vEp6p/XgqIwF6GgQu6bXg6VDSTnNub5LD9qIw29jFcqH8BdSuhxU4zjGElW0pBCKzE8trYtxtz4Zc6D1rLzmO+fbdMgeSj7aD1R41FDQA4WVHpPIGsX+9ktjhHQX4Ojv9xr41DCNRuM9AGJ+d298v7R1Df4kytSQQOqsIkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=FHgFuNLAy/1tsGKd2erfceq1OpZdBCycLq31YMQ2jW4vK8VOquswoOmeodcIy03JuCM6HnwH5KBM6W9/r/81UD7KwHvcDFjG/FgUBaiZnck3VbsC9WiyHj8zVogCNxkvdy/eQlOmS1fxRWjyxN49DMJ6OKeIsDkOmvEwbpJRT2k2OBxKRmvQJwaz1OdOpcmk68aiXNZ0to3njDpuLu9hY/DfcojSIRm1Wl4euCnqYkV8e7UO+cE5Tbc5qff5wxAs7dqqlCb15Opii1XxSx/yy9nVa/X9ayw2Ek4N7WnlPEiNAYxfPnnjMB5bZXAUrDDi4UvHHKSeD0x3dEwgPt5xrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=FkUyJ55gMDmzX8DLBaseIvp5TZfKSoFpZ8X6t6aYY1JYWyhFdZOVeuPVy3GTLBRfbaSAmHKYmLZHSdbnyAeSTn6qkbx/Bdv3kDwXBgtAWlewMr4+jMfcjbS1vLS5g77nM1+uEOAQcetZtYq7zrIv3jmhCYm+aQNpJAhDoC7sdi0=
Received: from DS1PR07CA0027.namprd07.prod.outlook.com (2603:10b6:8:44d::15)
 by CH4PR10MB8228.namprd10.prod.outlook.com (2603:10b6:610:1f6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:52:35 +0000
Received: from BL2PEPF000352D3.namprd02.prod.outlook.com
 (2603:10b6:8:44d:cafe::ad) by DS1PR07CA0027.outlook.office365.com
 (2603:10b6:8:44d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:52:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BL2PEPF000352D3.mail.protection.outlook.com (10.167.254.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:52:33 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:32 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpWPh3612887;
	Tue, 1 Dec 2026 08:51:32 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCe-0000000HSgq-20v1;
	Tue, 01 Dec 2026 08:51:32 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 08:51:32 -0600
Message-ID: <20261201145132.4161842-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201145132.4161842-1-reatmon@ti.com>
References: <20261201145132.4161842-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D3:EE_|CH4PR10MB8228:EE_
X-MS-Office365-Filtering-Correlation-Id: 79681c50-c504-4a91-a06e-08df4fbabb9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|261009223027099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: NmBoGCuUnqPEXIP/uCvgWPHgQNH3Vp+oC3M22qthmjqcCO17Bkqk4ZCtJFvwsyGmMGOnveBBXfzbkfOP7IJgwZ838kYwgUq2HcLuNtH8BQNkQQZkCAtrvgXhiLjAkOMvh/epBco8dC0aNWSFxnyEUdr0gmSMOdo/FBk/GRTa/6SmlkA21UqnmpcUnSW3hg5N9MpwvHHqAuruqB2p/msrVrKeE3mFnQIhFWAPlVVQE1YAWcOBzfwqVPFO5tkJ57o78EZulPqduamSj4UDDUOf/kBq0t3rv//F45tPWfXJIjb/1y+X0+n9Ef0evxqrPxIa91kBi43yG6HiIsZ58/V6A9GVyYnM0mzEWFj8Oi7M04Lxij14PkL4rq6lc0JJ6n7ooeVnicV7ZFq8nkh0WmORI3Xftscq1yGyKeN16gfnQlyaIZYdIoej/w6TI/nz1OvJiXacHaXI1nC9WLeW40yvEaCLZADw+bxh7ziW0Y3n+TJm4B5JHR0O61QpqNxbWbdOAiD8noalBKLPQWoSWsMUd/mYYmVjd4NGeEWlvBZA1Pulsbmz2HuTeAye9e/bdvoHEBp/b4UwuHKFgGjxCoNVyDfblfC2AxFRWBxRIC4TmEspMxXzp4nfIO224p/Ym5ZdWhmkyH3o+rZk8v7/Y6ioww8+x3oAHbm6bX4ymMJgNiDfXD+KcP59IlsmClgaWBdYunfHikUcnOYYd5gFld04fA==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(261009223027099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WxEuZjK04x8yDcWCYmNq4jMlGD67w12+Hj4S9WJ7Zw1HUfD9dDgaunwJ5tgGxBrlyoKqOc29dJHlRyI2fRqCwogAzcQU+vunQbeRs7Gz0d+j0uYUUClv97GuRiNUvokXhzzR+eZ5J5JbHusM05TEifyqROs0NqEhwdoHFiVZa9aFEwbjyDPoX4vBPLxIVXY064tumNO2YCYAK7brOKJMezA6K/+9gZTZ5d+X9P7BF4PBUV0OBqZLDwZ1O3jjm3K8+hS8UJawFqNPTZ5BoPIG6jB1ptCKnJjQ2yPw7rpqowzq0sJnwiNE2wAim9ksq71J09eGzFq33Q4PIsm70y7ErCDKV9WTmr/6h/NtoX3WPduaT69XL33et9Y6kyQP4+LeW4W4zvCjoKMH1W2IjXcFkixw3O/t6fCkJ/khx2v9LbQGP9T/MQ/PP6nVniyz0/CH
X-Exchange-RoutingPolicyChecked: GM+fuU1/O8oSxLec1vmOLELQ5kiVebY96vUx2JMAyRZmt62Ai/QC1Xdt/yYNc2V0gDcJIb2vnL0HPaso2XOwtgtKjOhq0u8x20uLRRUCWMLpmijZ7eJ08tu79HsNYS6AK1ErX6d1ITLT0Jl4Sa4H5T/N7b58eyMCohqb7YTaXHqgHrdZBzkCxQC032LOK27n7JZoYsZkEMjtIYAWwVnVv8Nht3FFI+5R2YhMQMUwyDvBYpN5j83aKeuZuYhRkZLsKaXW478keL/EFLgVp9p47U0F0Bqgt898H1nNDolEphfbHQYv72Rlwkshq1/kFFzTtcZV/sdhqz39Ht50skaHRg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:52:33.8749
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79681c50-c504-4a91-a06e-08df4fbabb9c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D3.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8228
X-Authority-Analysis: v=2.4 cv=S59MU4sP c=1 sm=1 tr=0 ts=6b0edf37 cx=c_pps
 a=y6Y39UqQ09MdvbCyrKLMTw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-ORIG-GUID: _f-ZMv3D8r2VM2L8MfpsyUmb99uXu7bC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX8+1Ta/1tp0gC
 diga7EGnwcx/oUITLBuGBP0Y3aMX+GELT4dfqGhxBF7xf7cdzkOrN6B3X8eK+z0nIUSxzN00k3k
 nS2bHTyq+2Bd7FfkE1ePOTBlNznr4I5haEBYsrp+j8Q16zpEP3QMPf/0HdEQ+dipchhu++su6AA
 fU+2sfx/Fj0FrKOOQv2G7TlAiVtOmW7U2q26G0iLemf/4kUAdt852DVn+h42nI9vZ72co3XJDvA
 m5N+IYl2I9Hyau50BQqvZVeiquBq9Zuslqvj1vZF3izlZB4yqFApJQz0lT8C/nRoyMQmcfV8X46
 13SY+inQmDQwaE9T2+hMOZNm6dFFQj6MThNI3ZBjb/HC/A/mP8/KEmHf8/DpUXV5nmpeMC/QWUM
 YaR3lyJQAjDVAPtEn9eT7llZLabLF8CTRf58s5hJ5gZDusyqEspWs9F5R3cLZtilNJaq2KutFtc
 XH9PNhnDWehBzh0QMuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfXxpwL8O82XIGl
 LUmMKFhM4ZNw+6OrLhZBRGrDmYmnm+/E6Uv6rrhUEoH6uPbhK2LpAHByDSKFI2ptCI2EStN4SOy
 efVv4VhAMLqhpfFv1QRfSdYYId6Qw2g=
X-Proofpoint-GUID: _f-ZMv3D8r2VM2L8MfpsyUmb99uXu7bC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20579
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

