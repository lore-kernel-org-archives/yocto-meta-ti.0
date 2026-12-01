Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14969.1796141702747414165
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:15:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=nnaE7qVV;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=nqPXaUh7;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6sKm1042334;
	Tue, 1 Dec 2026 10:15:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=nnaE7qVVCn1mIwrXAa2hXYJbQec9neLMkxPQflItHThFd//00vGhX86Yh
	8Yw4v86DPa2L4N1S72K/4pvgC3KWPgczxjV1fYudtmkUOUImsagMSqFQGVWVZRBh
	KhQ1leYdkMv+Fs5V0lRXoFQ4xGwX8TneT+4J4GLEWV3E8F9Tq9gV/Y6LHQAmxl/c
	0E6Bu3nuEIP58ptRlkSfgrC3gVVr1DkeTlK2/1qny6mXQZMPFeofkmYJ0QruoifU
	Znkw7LVKoltYddTuDIDvifKFqN6ucbzAHVu5rbpGy52kaKc1J+fxzUQP4jj8bFFv
	Ytycbs5fG7GUiukjlmh80kNvjoGtg==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010035.outbound.protection.outlook.com [52.101.201.35])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9jy3cxpn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:15:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RdQa1/RJEPi18fsSCFhuY3aW8eRKZ3EZ2GxnZhFj35TwMTIilc9kEDZiwtj5kVNiu3XjQTRPHnRab4HcIsBa1vHDN93/wb7hfszTZ56klwDGFMomJunYjmrm5hi1W+ZeDxJc4zFRK+dB69drC1h+xar1yTticvp2SKmMWKhLpqCGUfgtNdzmO1Id10sCQmMQdidByrYVwoUMp5Q3f5Q5csdYup/69avScDAcZzC9GH9VojvLDWfi5b/OBxunXUr0v0P0z43+qLvmOG5SZZKnDSg15wm9MkMpOaC8np/PRaPgLai/TXsTFR9HOiwKqI9p0x06bymR25ljyPRVvl/ATQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=j5cH7NcGqpZpqVayFcTC+cziC+ftK4NBE6akCasySXurx3360J0NQDviU/6aqVll6CnXCck8kng8mqMxlTJMnWMSsJqG2MMveQN384aBLs9Bt8Qoownr18pF3di3QNsqFbeYDt5UUEY1OByES0xsFIiBQ1qKmZ16GKArx0uam1dvJpmgjymWC9cBtpva0pU4IM9B8WYvhqzJSkQuDfwnp2uEj1rM3O7FwSv779fn72P47RNWGDujdICBkynwO8OA9+UtLr9xhiPYXZ8xURIYGY1JlKz5iSI0Wsg2TRk6hkxbuZ0hDM8Qs6hePemIx1YK7MEwQoUEOTF8dnowiWTh/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=nqPXaUh7yTWnRiOOG3NJvjLMJoWklnBobcnphVSZpi6DT2OwujFcibuTKcUkBmBCR/eizkHOmGbedOwuGlkVSLOLdwhtXY4x1XaT9b9P1mF92qrVGhD0ii4PLsyXf8XaMsX/rrNquxAoYk++NsnHkaxlZN4xma0GeufFYGqww6M=
Received: from BN0PR02CA0012.namprd02.prod.outlook.com (2603:10b6:408:e4::17)
 by DS4PPFC31902354.namprd10.prod.outlook.com (2603:10b6:f:fc00::d47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:12:18 +0000
Received: from BL2PEPF000352D4.namprd02.prod.outlook.com
 (2603:10b6:408:e4:cafe::8e) by BN0PR02CA0012.outlook.office365.com
 (2603:10b6:408:e4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:12:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL2PEPF000352D4.mail.protection.outlook.com (10.167.254.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:12:17 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:11:19 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GBJm42755327;
	Tue, 1 Dec 2026 10:11:19 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQRr-0000000HTr1-1SO8;
	Tue, 01 Dec 2026 10:11:19 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v2 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 10:11:19 -0600
Message-ID: <20261201161119.4166317-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161119.4166317-1-reatmon@ti.com>
References: <20261201161119.4166317-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D4:EE_|DS4PPFC31902354:EE_
X-MS-Office365-Filtering-Correlation-Id: e2f9cce9-bf72-4002-793a-08df4fc5dea7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: VYO9bWL1gQ+91/sN1JHDZLP1T5dX5lP/tlgBbbjv5Z9Q/UrmeNb+98/j+wqeF619iCo0Z02k0C6ksK9IeUL8uLGTRhxEUXHC4F41vWp+TUzSiSoJnHArzpDJIOPaeMp5+L/jy7KUF7GRof6HjPnEYpXn6a5fRQkiYx7deSHBK6uwwaPTGf7uzX5omh5F3EJGnBjXwViWIQtiilE7I48GhtIB2ldbmILrdocj3WRyWfoOKGqaB12nep5T8k0J2wFR4DzyVgIAzXXCbh37bNj21vxDVD7HiD3uomlPXCtLEM5pEqE+0LXaGZodD9XU4BVs/s3DF5NtHikvkHF9WNUEz/pBBgfCQmYSJ8yv2DtMj895e35KcYI6918+eis/k/5wlW/wCiwbq5QgN/pxpUCev91iI1jAoXoPq4dG/2YHRdgshG+Wds0AdRfyiczzLYHbj7uhH8XkqyJJLfOtlxzwujr5j+vdnDL2y9eaTiPNHz4vqQzlc9A8h6N80mC468HY1ONTqQ0PREQ/txQXfIK73NIeiHvvm19kMtQTu7yvDmuPt5jd9QfbG4kLDe5DLrL0WTFJKAYfarICCKHQgycsOoDZaiX/JZW2BBtqOeXiAsMTVr1u4TBXy8TrYyrbumh6KLoO6k/HSMfLTSWFzXgTrIDDZ/LbrJ1GhqCn2UpS4iHtqX6QIGzTR8LYIpW73Z3Ao2SpcOgRZi1GaTN2eecojg==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: c43WDY+O7bkSwxUH/XWY/ieR+KmqablgTrVM2vJSYPOy4UrvaV2N6EAL4/fKEomMsVaVAUnZZ6GwSYiFl/DdQ9edzq33KskNl9/NBZHLnqX0fluvCTyyJFVXbcTOcBge7XcZxe+Vo1A1Z413L2JMrStCok/G4GaxD0evcd+VFkFEddVvofTKS4r4nX/J7q81LsvIe9ZYvwZour/Qb4vnQfK0WMDI5uXB3FpwgQpEQ3r5EPXucVx1BpSL0o/bO55BYByS3y3VTjUSevcn6HkWUHF0DyhtCPNZUyYGccYE4FRufDmbu28kUILP4g9yadkAchd5imzp45ZvWCJnY9DKHeVvOXke+IfthryQNsj9qzOm/z2V1Q9g+nkbS6C3Xtra7mwxbAT7lkqZdzBAuk/1YD1lmupZtUfkfW7i65VDiQKTpEk2321foCyt7aWJjDlp
X-Exchange-RoutingPolicyChecked: k+iV0iBicSzKUbkDfxUh1mk0cZZY0QjrJudUDAATU3MPsnAWg7b4DtTG/XZGoGHazboUc9zHjXBq5udJAfh7VsgjUSUGGdLBwFUJbFKCjzPHBmNtKPOtjKfyhpnLd27x/8xC8WjnB5wP4c2wN/xH7XmrmPtDtqEGevVxtoPNQnLCx5TzDOyamtTvyRF161gxSd11kBjMJw8UHhS8JFgTZeuXVH07NWvagsztClU3mK9egeM/OPARWjT82ZzpBeXe83b2+oVelPFvz+2lX9KgB2Uhc/CBs5Tkw6z/ii11/sp5sMFy4WnubALgFZ5nkx+Lto4hj838rJCVS3Z/B/nPUg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:12:17.1463
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2f9cce9-bf72-4002-793a-08df4fc5dea7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFC31902354
X-Authority-Analysis: v=2.4 cv=S59MU4sP c=1 sm=1 tr=0 ts=6b0ef284 cx=c_pps
 a=gTn3qzDU66SAkKtIq75K5w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-ORIG-GUID: Tlb4nmHspMR0mG8opuBkuJfpzV8Ie2-5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX7tym1iPJrVmO
 8WXv+O0tc5UErK4WqOq/VkAfXTEnvAik2q9FpIV0ryARgAXkDJajNYis2YeytvtnjBBhLTxh+aI
 2v2xBMNcHByTOvoHWJa0zqWjUL1xhMfAuvFF+ZKE9MKP/ytFR0DVbKeHV7YChBvCAuKjKYJnA9F
 dr5M9KUAsNA1AkabsHXQQaT1hMHcQqhwI3Db4QqrmPaoQJ89obahzDTgjbf4h9kFTVt3XWtyc/i
 yxWAiTTkjoS8sy/e5TLkWn5zF50GZSWYzyPTTOVFraYna7WhctPnNKqWbpKD3mvh+fNqAl4jD3F
 D7+g8AafZ6+zrOnl8kqXoy/L4rt80VhJTXl3Y0f94mF659fsE4i2CDdwK9X60vgQXHZ3Xq+tbFu
 fqNoJwufsy3Z3IZO6xFwgFpI3+l2vhqC0+vo6XzS58VmjiJQ0Sg47NR69tsgM9KaYKSRkGMJA8M
 ErM07ExcqUT06qA66PA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX2v0VrAYTy4+z
 +3GIMWIWYhSbN+STJTgxrI8COoj9s21XMQNxGUSJo2jQQt7dLNHTjKEg2BXrtRYrmGUUv8Y8ZVY
 HjkfT+aMAIJM89IBuDQUH5/bfTDAevY=
X-Proofpoint-GUID: Tlb4nmHspMR0mG8opuBkuJfpzV8Ie2-5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:15:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20587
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

