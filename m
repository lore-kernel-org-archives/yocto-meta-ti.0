Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20627.1796155607827687619
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:06:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=LADdBG0i;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=nh/leSiM;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0ZJv600126;
	Tue, 1 Dec 2026 14:06:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=LADdBG0iiE+YINvwkEOxc/Lbei0/7p7p2e6IIyRJpLNNOASJkh0z7PjN8
	Q2yUwmqg6uZcL27LcOudNtUtmgW+koL1pTIhxov9WCTm5fH8X6VJHhB3CFUq5V3d
	cg9evNmxanpIZdxzFsQEUGIrffDwn4xDYlP7DA2gnIS2MKhze058dbBg46JWmNkB
	GSNbag5XxOng5wCH/t+hUB8X1C8oPgE36y6E6CHeTvMiECvC9rbJDr56Zorq5adu
	AVnWUhWulZIdlQgDKCMMaI6MppXGXSGY7GNkcAdVtAlEb/ePyWcbUfJp5LkZe3+D
	QKgrTvXVXlN47RIbFATXF9DC1HKCg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011050.outbound.protection.outlook.com [52.101.57.50])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfmb31f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:06:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FH8qTtwEZvLFR6cT7hTq1m4jB4fltCL6GKLwY19T8z0P/mXLsqJh9VRBBaeRvQDL8GrDKgVI9SPHto1O+7bDzF1Q3JYE1GaioLdevUC6Kro9qDGJk//Z0Rz8GSeyJG3U1PdtgAtKcSXqc+EylrB9Ji22lPaff83HEysMzVqoYzRbixz1/LOdBnRwz9mEE6bTBK+HDJAGvjhose5//1V2aNM1y5fD8dbrAgb3b3fFydy5KoirWbwCkRqaMkDd0BSMLt0+sX1isNxfDa9MuDiQIvjmJTS+lkW1phbdFcq/b2VBgJtwk0EobCtj4gjl4XQ1Yi/5fMbriQ7/HdNzcCOWqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=QJcJt3/GxCJXvR5n9nMXO25/bBh/6LuyHPJxHXbIDIy9EEdS65AFqWsZ6nrVGmcoukaCJpGK7fVPYTv+rW/ib3CGDEXYw5SRO4URXaQUfG8Ag4zq14hU2xSk/Lu1tTYL/wEJVnqe5Jse9EKkLuqZM05d8vmkKHruOhLeD5G6zSZoszMSTwQuhvHWayA6ZRCRtsacpuPublYE16YhwSZ3w4U9EjQKIwM4VGhfgfWP16IZHesD3zbLko8YbqdPA6cZvTlNO10HWINcDxbD9Rl/EqvhtzyDC2NKJjJhKFp34N3WO5xF3ck6eDWqsS6DyU6bjpC3VIeXTCnwXXEuGxurEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=nh/leSiMT89ttieGF+568SexOlKQsz99Lb1Fn6gTo5/j95gBsxpXMRNvuGgA4OoNk1CnpEAaPNAIyDrX9azCYot5S2fCSGZvmwVM99aRc3+MsPQ74WAEBNNRnFXGNEptBFQNvJgrx39WqLPlpnJE8scx7j/nX/YjiCza1fP3ff8=
Received: from BN0PR04CA0176.namprd04.prod.outlook.com (2603:10b6:408:eb::31)
 by SA2PR10MB4665.namprd10.prod.outlook.com (2603:10b6:806:fb::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:06:42 +0000
Received: from BN6PEPF00000071.namprd03.prod.outlook.com
 (2603:10b6:408:eb:cafe::65) by BN0PR04CA0176.outlook.office365.com
 (2603:10b6:408:eb::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:06:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN6PEPF00000071.mail.protection.outlook.com (10.167.248.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:06:41 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:06:09 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K69O14099242;
	Tue, 1 Dec 2026 14:06:09 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYU77-00000002zmq-0VmZ;
	Tue, 01 Dec 2026 14:06:09 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v3 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 14:06:08 -0600
Message-ID: <20261201200609.714145-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201200609.714145-1-reatmon@ti.com>
References: <20261201200609.714145-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000071:EE_|SA2PR10MB4665:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ecd519b-1d24-4189-853e-08df4fe69dcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026140227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: eqRL3jrMTLhonhoJQojlbFD/DKeZB/W7+ey1OVTcDxX/7Bmn7N7xxPdzfYOzhckhemlqn0Pdsob/isrUGpYX3AZMNwLq+I2Esk73clmxgDc2+wZ1dsm3u6nLu/IH6M7VeYp+gQZmiuhUG4gyAPLEhFWTyhYe2xBGXM2eWSEQaT8usnDevopHyLl5fitDW5fnLZ82i0susT0Zxsy1XfKTRFO8ECQ3TExC9A6fM7GfhFCNfoqdL9l920BH6Jm748Cov0PoKZLVayIlck9sAfxQe5DReOvWxthQiybl8Jhdm9G50hv2QaxNMj0L9L1FDQzBHCwbdF2B6SgcnngLOe7F0LKMO1d5oS4gCkhixcaY9AkxQ7/NBmfkN0Rc7yB0GUkw1+wZi9xs3j2FglUN38duRa4jxEsCLMAJBFSGRGjZAcTiuT4IVvsXkpPOqgFmblUSscLkFzOLgMu14mq7y3Ns/rjYZee42W9dSVartyvPdlkswNt0dhCOkfC31/PYeq+/mU80/9wt+ag3aUqL44HMNeFOCXtXAIx4E8FWtCzAhiWiMIL/ufvAh0QJsQRseq5Z8spOh4p7YQ04FziV7clNivebH0YAiOdSU3pVbcMZnqOAosv+/JHhTYViwCpu32XXSfA6VUxHTDvrXhz93bMlTIST6rp9hleznFnYFn+RtQXYV+qGIm+2IdsncdrtUEWCRtz+nkSLxFB878xjz0srrA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dsfX/LlsDI+XelhzjeLZscOSCsaPU9k+aaRUiryF3NlvU1dyX7JpdWFrKMPYcRjd1bXliDhRPpZtU64x1z+GPDY6ro/lk4AEdAzGPVb6hsZUYuzbG+O9ZuogMnAcQbTIxYLYmTPudRtA45u61qw/AHF31HjKkV3KhL4RysI2NB6Ex59GQ0Fy5ydycls+16fYedDEOsCqVA0K9SuuY01PzNjwdmGVF/dX9L1+o562Z25l4shxN8hOrgfa+k1USSibc6R2628zURBwqBoeHHaQmnCLzCAMVMc6E6uPGSoxADkOd5D1ag9tqJqa90DjJHUGbguEpLkyTccO1ig9jGV+6X32eRfN87x3ddJNj4ErMDiE40+jx3bI/5qgzO5TP2uabvXXKKuiL9LZiU9VU1z9PxGgLj6q138VonSsatHVkBsNjAge8d30LpfZMVsHVgTq
X-Exchange-RoutingPolicyChecked: EVvZ2fq7+svI6z9aPuRqYhNOB7InolKwNOe29UNMmNkkzOSJajInf6rfRWH0TSiiNEZWdlaVbcYhgiWXkNU0W05L788Ece+AcLK7YikUMMCnBpZeRUZ6J11/tkZujoqn7M6HEZ0wzALi5CDK6VUC87tWIld3bBtHlAQvT+SyAXreszggR2JDaj41Iv/jV9he/KfF0MPYEAqTi4kToAeXGRVy1HAKkhuHzvj2mNHm0mA5McmSHdqyF3eqjFMzdyuL0YV973Nt5Oo2K2PBq+fTSKxicXTN/kNiV1VrycM+YhZOHOe0T/FCGf3Ss45R94J3IslsMKBxMiqjEHilMKrpKQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:06:41.7092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ecd519b-1d24-4189-853e-08df4fe69dcb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000071.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4665
X-Proofpoint-ORIG-GUID: jkD58ysJ8wwD8Uzt6h2qU6E9jb66JY5x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfXzQHarccFROzD
 QUtSSXeDlMUE6YC7TEa+WcY50bUcqpnfbgKh6BZIxmx3wJOc1BG37jDy4TEbAue/O4JPxJPghav
 yIxnFCHCB9f/61zyQBvcXlBSPHlBk5g=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f28d6 cx=c_pps
 a=l+Dg58WJtlZLJwH7BKFLvw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX5kPFe/EBuapZ
 8ycF3GdJNL3OoCxTxXfDEw3tcSlW8psiNP22xkK7nqnxHw117cM7pvo5QOtR7UDrVXC9yMxQ7ai
 qL+94pXxgXpi/rm9/f9u3ksYEe30xZFQWENKPkjOhZqEQmKLk5xlF91DuaGgnYqdAym95rLyAfC
 QyYMoqQyyh4TTjgBtuYwos+drThYEz5pqb4CktBzFpLtTRuipaKGr0rTdbO6olcqAaRx0n3o1zZ
 AR2+xYPXXFNUGO54FmXUuANvOQGJe8py/XDRnEhzAnvMobLrxzSszO/LN5yoIytZ7El4hxLOm+D
 zU+j9r2yk4L9yUABSDox/wLBiOyy2NMEvUz0/vLnr09sKOoW96/pz5AYba8YKK3yB7HIiuiJL9x
 A1/xaPdk1YqJlCc34KsCDWu+3YMa57tV1m1QjkDea4dgRy9EZGKagcFlOwxdhKhAN0Kpw1d0rFm
 pKSVHq4QFGEC8cQIA2Q==
X-Proofpoint-GUID: jkD58ysJ8wwD8Uzt6h2qU6E9jb66JY5x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:06:48 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20591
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

