Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20386.1796155831983862925
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:10:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=RXAf0lHU;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=rSgMXVpB;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J1Q0l625242;
	Tue, 1 Dec 2026 14:10:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEm
	B8=; b=RXAf0lHUO+afFzrANNFUa4br4YXYKYvYANSmcP0Awgj6nzSe3tmKQnQD6
	cnCHerXxMAIiFa/lRotqu3ExUuMzhbYl+ZjLPJv5txPH7x1qbsdqEjDYcHrs4LPO
	7g2wNQiQteL5w+DxA8ux21q2AONlI5YVzafq84QLzux1eld7gaQ4mxCW4JLIDYCb
	fjDYJalXc9KIVXAz/3Q0dbeMXkUqQOT+rVWladh37Jl4Xf6Ar4dUNhLSIzs/JM9a
	C1NsD3qIDyLblazzoJ9dEmD/Fv0uGZOjoUKpYrTH0KdP2vCCirX8fEFqS90DLgQV
	D6S0FbtCi+zo1l82btpcTTFN4VYHg==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012024.outbound.protection.outlook.com [40.107.209.24])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36d3dy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:10:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOb5htcF3u8MWCoUjT+gnfaSJpoAVxsBqe+FAWTbm1xCEBZp/exYzk32mDRQfsEkPqBgRRO+e2en7wH/PsAf632kFdaMkr3f+JgUhlDi7G+uxeRCG4zO7bJMIXddy0RZwK7YvuKN9K1A9h/XSINf++C6Lbr1k8SffidtcHAeKI99amSxz2dBpfGDWe1h2s4BD4dgTIGDi37BCGKca3D0L+CHQ8ZiERafj0vXN/5zYJtgbkn4W0vb1bsJgNoYqdGFwkjXlKUwOqS1u3SrI7Cj2s3ma9kx290ff2sGp569WNZsRP3owfxoBVm9ZH94rKFWv/gSW6hCBeKSck58PcmTOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=qcVxkr5mcsepmrv2kfGkZx2biQbMUwF92bDDadmZymCfuFo7oncmOi4H9ixNqBlZhK7Lh8gZWCJwbXBU4UQMKdaYhrr4R9iV2UPayCOL+OpZQEC8uYW2xdazTOHZUmICF/K9rv9Ze1CC1VWl1agC3RiG6lR6svnEKcw1SizCNLjV1WLR7HTC3wTxNiwx6c2M9c/+Oc+NXNBGVfHydlIiB+0Mei1bz02u0BV4brrtEetAbqbXfT9So5r5/SbgOiEavZPE9JCr13ylKgjT0zIz7ZxWd30YQc/ho9++owqHR9FErJP+XHXqujXM/B08sXaVVEWI+kUqE9H7QLoOP3iRfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bpmVAkXN8APQPnUJeQx6Loyjcfc9RfPQSQ0BRDdEmB8=;
 b=rSgMXVpBCYBpUhXLQHtzXj27rK0XsbWORk7FHGVVlJ0Vu5ifKa5jX68jIdt4Q0ro4b2hM0+14gDRxJFclcvuInCpnGrJ4jE0GApviBqwEevfrnKaP8BAe7nZsaGbpbeZuvQaRAQwi4JVmXnDRrW5976R89B0XRnrH13eNhOZvBo=
Received: from CH2PR16CA0008.namprd16.prod.outlook.com (2603:10b6:610:50::18)
 by DS4PPFBD26857F8.namprd10.prod.outlook.com (2603:10b6:f:fc00::d44) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:10:23 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:610:50:cafe::7b) by CH2PR16CA0008.outlook.office365.com
 (2603:10b6:610:50::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:10:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:10:22 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:09:27 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K9QrN3124801;
	Tue, 1 Dec 2026 14:09:26 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYUAI-00000002zvi-3b7u;
	Tue, 01 Dec 2026 14:09:26 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v3 3/3] ti-bsp: Add initial ti-7_3 support
Date: Tue, 1 Dec 2026 14:09:26 -0600
Message-ID: <20261201200926.714696-3-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201200926.714696-1-reatmon@ti.com>
References: <20261201200926.714696-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DS4PPFBD26857F8:EE_
X-MS-Office365-Filtering-Correlation-Id: fb144662-24ad-4780-186d-08df4fe72145
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|22082099003|18002099003|3023799007|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: BsJhUTfKSpjwFsGuC4JLh1xdsRw3PA1/AzO4s8fF7cdTlTpRmi2HhvUdFdc6v7QBc+CJwrwcgjckqa7dgjeMk+tqXLyEQ9nTPBnzsgdvzdlmk/U+MzvvdG/ERbWedVdy0RRAxibdPT6Y3V5UxMLu6xNBqXBLkjyF1Gh6qPSlLiybmLGdKx4a9iRNja7/YMbL8LA57654DvwujUI7LBoeyqvn0AtAO57tdQoVp76oO8aIqC+4FzEVgFLKcpDMCXKQ04Y+oCVUvtulsjl4jhuXZaHT/ihrs6nAKt8TimqPmQc1pXu8eXYXkZnmwMkvpPgUk/P0TntO3Q4WVzapKvtWu7m8RTaltKDZ5Xer3Alcyfj/kZR/Ngzy7n+Ny840PzLtnNIbcQ4d6uj0vQ6LMBWPLtRpV5OJ/EMiANftV6uctUpFTg1cN65gSy7anXgjgiZsu7z3sgssCEJ9K1LVEPpq7tvHybBZyOv11qA7FE33V7ndFjSg1LMe2rCRB+U+TpjkBd3eQ4Gpvi7OoMbmYJYkoJeNatqjornUAlei/BTfpIBrTiYa6pQxbel/roB0a6AVZpZJL4ZqOx7s1aiK51hfapA2+X6EWxYP8IB3bpT85A5EDajWoYOBBgDCfabEyASv5Y0CBPY9O/s/CyVTBMhyFIqDQBZMrZJQddXrnPF/2tD4buwlR3WPVOOlQw40HUoLucoTgPpnaFj7cLMCJ4BEIA==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MYzNFpH0wXfYUj00FTqo0EPaw6Xzlj/TYHD1X2pVCTIY8kE/AKEw4rjQgJwkLXyimFaEDD+cpvO06F7iYyl0aw0uojE+QMFI74h2BJjsJt1hmCNgkE1ZtNYN8n1TjdCDSqjH/WbgmLoglyVEEw651CTcHcoBXtRsX0Ns/me3QYS9rSWJyszC9REhWNPe6T/j7aV48dZdTemXzmL3sTesPN29JRqJ3SLrbdiGRkbhTybfYHlfRZgVXCqIlsK2gt5z0jw4iR32u2Jltz8MxStfkvmq4nxEMdx1Q4c825fffeWbtd5SUFx3S2XzdL+xCmXsuSzmVmpAsc1Xb0XwhAAzupoA4lbBmdIvMEntx+V9uWHRLxSckJbchk2ZkkWFyyxVUn5kqIo9Kt22/q6R42Nh+fNy0Dre+z6fCTa+tibMYuULL2VNoNcdcJYqymcQzdua
X-Exchange-RoutingPolicyChecked: o5WRLXsNJAN/cz5YAUVsxDw8jwIcEoye0vH4Lo6ri4v7MCQeqsVV4YQktBlWNSEd3YqvjXU7E+HBv87a3UK44tTOhgPkiDVPGJ1Qs6F9dsI4os5+LnEwY5+Fd6SbqIIH4ByGSb6CTC+7rov4BaZSxmT/E3aEvw6Qz+k0BJ2+aBRaqsGxF298g5jCimz4EHB4Oc3U9c6Jk7J1HgwiFoXh4W03e+eMso24NXtVXeeOMmWVg1wYqpjkWVLXzYiA821oSb+qWcUxz7dKFLsIbxoAmmndhGeQ6CB6BfVC7hWC7xBFlLjnnzu5WjgnDZwCRUoRFBZnMGAA6+RCTuMY/NfFyg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:10:22.3068
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb144662-24ad-4780-186d-08df4fe72145
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFBD26857F8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfXxsHUuvh1cg2U
 tMxT2j1wjUS7C1ZHS9f4TqoV+S5r4LKsuOnWrIMm5+nDfyKcI+v0tUsvcOD4hWoNyT4KvUEblFP
 Hjsqi641VXH1NMDi943CmOvhwcAYvvpcacQ+FIWjW5QGGU3vjopDD2IbhbZjjD0RfXJyXP1YIOE
 mqqGalerBu5M2Ljo9WoPJMou7n1vHw0pcVAExZsq0wBskSgGelEh+sWVBHhSIja0mtenOgtNncL
 l2/1AOcIkfMPWhrFnJ5lFL2B0m8ua9HO9ZemkMs8LNv1R8FSaDqtY411HRe20W1fgxU15L+Icgd
 +inFo+uEjCO3plSkHVICd4tqaWYRU2JDWm4zqHTqMXx7EpFR1uyUjMLg3xsUHu6HcBREAGQtKNE
 icMhs4WoFhFcf/bMCj7Id0gBYIdaRsk/fQSvPECoPJ/lRlWXWC9gz0IeyVxq7I7cAhONCh0RcIX
 FDb/35xgL9yheot7OVA==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0f29b6 cx=c_pps
 a=IDmSThB3jRGgE2uwFnJQpQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=LWx0C7TTqjSWFG242bQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfXzpCSt4Fkn4eo
 gb0UMALqlP05nAwmNB6UnmH52r3D0hBDo4E0AhOxcZEUTJD6kNPYj9gjYJpePutr7PZSduY3r5L
 zWomF9eml5d5GQa2vep+uZomL/OYq/s=
X-Proofpoint-ORIG-GUID: DF6V35rtfXUeZqZOthZIwwsEE7aMVYnw
X-Proofpoint-GUID: DF6V35rtfXUeZqZOthZIwwsEE7aMVYnw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:10:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20596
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

