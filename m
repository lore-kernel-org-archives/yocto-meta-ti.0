Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12824.1796136737703763432
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:52:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=ftf1umTv;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=AwS/cXF6;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1PZs4101338;
	Tue, 1 Dec 2026 08:52:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=V5KE3ppvNQg+x
	fP5kzuonS2lc1i8hnwigOmaxT/DlIU=; b=ftf1umTvs/01JbZiQ5vZEYAdTXt8j
	GjeR7vGzlM0V828KcvnbHQZdp7Hyxy7vomQ2ECswu7vRSZGPh2WCHRjMuVdCcfa6
	eVaQacW6hZE4TGcI9DanZF/QNrd36ZfvGDA9B/OMVxvMe3nKCU0toSAxzYAO62dc
	MnOJfBHNbimFIn9AwpcHy4IOKMBz81JU8tcXegjREd5y37zjmJAepNFysoVRDABK
	Uxf/w6bhmFiUIxFk+2jOCPkKU2dj6VPNzN9iwHPSo1FXh+EzSsxqwg/zMCAlITSQ
	7Z5v00urCwlaOU++uWo06W4b9vwVzJk0l1Wh6xG/QG8NyBRs/UPhFjd5A==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010060.outbound.protection.outlook.com [52.101.46.60])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36b304-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:52:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LUM2wn0JNtnMVZBsJHdt0jyS6AYfYXrfME+X3uD44cV0/Qev6LSOUTfvsoJD+RTHijE+P6PZ3HcAqRnPyTl9Z91ori+FxdHDjdNN9IEIm+oVTFrzi007cE4faS3n4qcMGystCO6AXEwTygj/kR3zU9P8ts0slrXPcD6rEO53BOq7MQYe2+b2JFWkp4mk7SDMLq0oFJjNxGCsZ7A1kJqrai7W2ePXKeOBrpMh6o93/Q/kZvfWXIeXUh0RaGyMblc4PQi1VEPgiTNHeXVHPaFXzGIQZDOKHehFQd8Y7An2ZEbebVhHffxfdA6QYSW7vVzPNrDd6UniA6zBtNF/Zbu+HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V5KE3ppvNQg+xfP5kzuonS2lc1i8hnwigOmaxT/DlIU=;
 b=fMKMmV4Tg3wRWbcc6NNmsURRKIj2HXoY0II5gipVdpjvyWV7AwhdqRkORiNX4VFXJmbGmzOvs3KyFiZqcIl5ETNiG7q4BMqcuQKbzIr0VNipdjrevJaUKaNdzz+XQLm5ehr0NXYlytQwRbjT1Egb2/l6BbykjgA7K3WhS9PkPoIfgPRfvUbWtmou6ccI7Ub2w8aNLecihxvNc/Dbiunl4CNOJii6D1/dUGPpzVrjwFL3KWaQOKRkTUafocUh+5dQoBOrYn4G0kfD3GcVYCM/y4Yv1/YLW9Vg6Em5hxlEZv3CKntgj8JfW58AodhS6nSo400YBNrVWRJMRCiBdPFU5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V5KE3ppvNQg+xfP5kzuonS2lc1i8hnwigOmaxT/DlIU=;
 b=AwS/cXF6S1jc1rQ4zhJmxW/i8Da2jXdO5DP/lD8sdqS+Op0U+IUsqOBsFA/+WwmY1tAhWhSGOeaLKQFGuSQIwUeinbU9wV+aokFVCNwgwHEC4NnCanpIO/9QegI8y5vvf0x3AnsIq88tXL/Ynb7xtyHhsYYxE9o3l3ftsX1soIk=
Received: from BN9P221CA0011.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::31)
 by LY0PR10MB218828.namprd10.prod.outlook.com (2603:10b6:404:217::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:52:11 +0000
Received: from BN3PEPF00022BC2.namprd05.prod.outlook.com
 (2603:10b6:408:10a:cafe::6f) by BN9P221CA0011.outlook.office365.com
 (2603:10b6:408:10a::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:52:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BC2.mail.protection.outlook.com (10.167.248.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:52:10 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:18 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpItC3612435;
	Tue, 1 Dec 2026 08:51:18 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCQ-0000000HSfr-0RBf;
	Tue, 01 Dec 2026 08:51:18 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 08:51:16 -0600
Message-ID: <20261201145118.4161788-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC2:EE_|LY0PR10MB218828:EE_
X-MS-Office365-Filtering-Correlation-Id: 75e45508-1963-4051-9d14-08df4fbaad71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: H75CDUjVcVDcWrsJuXZj0K3RDfO9OldAhj34DNduA5t/q7pPzTUxz3Wa0FUSkK66BSxU927Ymx4KezbWADw0UbAzlY715996t3o/f5U+6W/HSSgiGj/nRcRb+Ld4uYqEzxrugTrHuf74VIV0f4fzfMjUqS+nzWSn1OXtmsyj1NjauLaYyr/Ey8bclp4MVyWIjb9tBj80BA1Jv8GqSmsVHoSprXD7Dv28XEIYP0ldhPv1G/rSIKw1T4QXt8FskeMLah8MgiOUgKA5UugIEVB3SRWdk4BCI9VFCyCep1gOQtsAx/WtYGwP7TC8V0iM6fhSxv2xroaCbYGj0AHVYDS7HOnUYmTaQE5HQI9dYIJr0YPK/dBfRiby3TiCoUvEGEwTR1GnNZZ0xhBDu5I/RtE1af2NYdFTYrhqbzNqWxdkIl37iX/xdby5YK9zZs6FA/P3Tm8irgrQu/X+9N5aazk1s1v1PSYwRrY0P8NH2uIQX5uh5qYmNbN9H+TFArKdjXLfbjmiF8VitTmpY1LCuDOKGpmqJnIqCucCQ/uBXWSg8HDR/t5p0PKbTuVZzbZAOqrglabaSqns/HuMxftqqBa5XlmLQmtH1PymWwz3cknHTTt+VQmspSV4LWX6ynO7OfrlauWnamz8gOE6SBudDfFZ9N1zuCsGv2/QlTEquCXLs1NVyg07vWXQDh47ZQMOpyHdRfdyIUK53UrSJzdLuYpU8w==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TSl0EZFvMGsyxbm12B+jNjotrVRp3LKtSm9rmCCZRU2WCAXTLAijtFkhg7KjoDFMsNbKofB8rENbWlEBFdl/Z7rZ+dguMhWq9wyR7ow4qf4Ft92fxTwNcskRlGArAeCApP6moexn6iDTilzSwhkvzbfKQaJodIw2pnSQwbM0cnJDBEJhZG/9q/D2gwINZUk8DpDQ1C+Z0aaMc764OGvzq19bf84jUUaxz2KBqfa45pfFQHdst/I3Sb+iLN0yZ8ORTo1qQZ9vcCCeI9P0GL/C3tsFZseq9wY2wVXxQSda2X1BSSTxPYg95Jk02gBikVttEiBIoHTAKCtpCrdpHi5lIwnxnsd6+8zDdSvYy8m+PdORFN5LT4YDOCZJpwtrIa8uFejUKjLz16KLONmsDgekehue8PEklMKUZC44SjEp3OhxmYZDcsXLw6DI9PaAia5m
X-Exchange-RoutingPolicyChecked: Jmjx0EYhX7yz5xZqjdPw6WyepnVlQAhy/40y97koC+UyLGW4QViRZCZ4DtSVP3Tp8xG7kVs1bYqSI1MazNFwl87U0IcQ57o0NlSby26ovEpPxxafjsqJtzZBT/Gf8qSw5belbfjyuhcR6SFpLIm0qyuOdRV4PwgnvtylISCjOtIqq7qX4cn4kU6ntHHT4oRv9210AfDWonsfPu5l50AD/KF8Np8I9kOnLt4zZQo2+3bsxzq1QIjmmhKckEKMtmdqY4+HKz4qNtYazkqUHTOLA6vB7yzHeHpT5Xi1Nier9WEpZRrOf4uIl/b12xwLWpyf9W6ug76lgXK4rI6JoARcIg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:52:10.1203
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75e45508-1963-4051-9d14-08df4fbaad71
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR10MB218828
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX4QKBljQXpmFH
 1ku+tP2aKgueX8tOO6ZPssx8/Yw6++9wACoWaiw5zcNVmFCw+e4N3fbEHPTbblNHU7jyWyzAMdu
 JyejpXwbf4Ku5rEDtVwOTQe8ven1vlNRZA54PquwWgFkz73cI60rOC92n+7qdPhgBeov2H7RF0z
 qpI3TVKFs0IEB+ZYSU6eBCbm2onsxuIARIRTL3x1mp06Um1YQcVCMzyqCF2siLMTREtptgaGL//
 2DjhescWfeoovWdW1Lw+n1l+TQ8ZkhDb9MrliUvQnaAXGpHvoAM6knnSVk7YBT/J+U4iA8U42pi
 796VEJA/zdOHgIgLRJaVKcyoRT+IOAoqYdZISeT9C+oeGGXnnsAGuOFIw00+PzkHra966axJlJC
 9Ao0DRr7cdSzN6dNFI/FaRYMGh9pWYWVYqP1iTm/tQf64HUesZSCe77o0+nybe8zNHFpDeEXDH7
 gmXnQwdbrBBJtdOyLIQ==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0edf20 cx=c_pps
 a=fY0JyvE1RNjZr0fjhzOn9Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=r1_RV-XpKDjJHoU5hJgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX8kcs+rf64jKY
 bm/sAjFXByXE/HfYibBx6QmT1LlLp6bgm3aLAfvuPlpJc5BaRylzbRuFw3B+CV/BxNdcXdsZHwa
 mw5Y+jbKgnNMOwrv4APk8ud+w2fggMw=
X-Proofpoint-ORIG-GUID: d3F3zHBclOzCS5cy9bfmbZ5KewF_ODd-
X-Proofpoint-GUID: d3F3zHBclOzCS5cy9bfmbZ5KewF_ODd-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20577
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 ...ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} | 10 ++--------
 ...inux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} | 10 ++++++----
 2 files changed, 8 insertions(+), 12 deletions(-)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} (55%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (89%)

diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
similarity index 55%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
index e817b530..e5c3ed7a 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
@@ -1,15 +1,9 @@
-require linux-ti-staging_6.6.bb
+require linux-ti-staging_7.3.bb
 
 KERNEL_LOCALVERSION:append = "-rt"
 
 # Look in the generic major.minor directory for files
 # This will have priority over generic non-rt path
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.6:"
-
-BRANCH = "ti-rt-linux-6.6.y"
-
-SRCREV = "c79d7ef3a56ff61dd83d5527520b419a4f0e32e2"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 include ${@ 'recipes-kernel/linux/ti-extras-rt.inc' if d.getVar('TI_EXTRAS') else ''}
-
-PV = "6.6.58+git"
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
similarity index 89%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index 00593460..6d378720 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -3,6 +3,8 @@ SUMMARY = "Linux kernel for TI devices"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
+DEFAULT_PREFERENCE = "-1"
+
 require recipes-kernel/linux/ti-kernel.inc
 
 # CVE exclusions
@@ -16,17 +18,17 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
 DEPENDS += "gmp-native libmpc-native"
 
 # Look in the generic major.minor directory for files
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.18:"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 KERNEL_EXTRA_ARGS += "LOADADDR=${UBOOT_ENTRYPOINT} \
 		      ${EXTRA_DTC_ARGS}"
 
 S = "${UNPACKDIR}/${BB_GIT_DEFAULT_DESTSUFFIX}"
 
-BRANCH ?= "ti-linux-6.18.y"
+BRANCH ?= "ti-linux-7.3.y"
 
-SRCREV ?= "63ef7e2f5df9b37eb96b346335c01a11d90f7b7d"
-PV = "6.18.63+git"
+SRCREV ?= "7bd96b217efb4bd1b17a8e053dacae92b0621179"
+PV = "7.3.5+git"
 
 KERNEL_REPRODUCIBILITY_PATCHES = " \
     file://0001-perf-python-Fix-compile-for-32bit-platforms.patch \
-- 
2.43.0

