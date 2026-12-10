Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23109.1796915871212779007
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 07:17:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Z9bdYYjE;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=N7Kmx6N/;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BABKPCw3525080;
	Thu, 10 Dec 2026 09:17:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ATl2xgMWd3/mo
	nsN6X5uXMh5B+uhv7736aORVA6Joqs=; b=Z9bdYYjEKIfquAElVQ21xTH9PBSjt
	ZGUv4vSpV0PDWpxDMEO4KgbWG/46a6d0MaQou/C1CGKaxP0QJqNt1OSk55G0l1QY
	cof7V30U8CXZaJVzKUaQggmfqHXx2Nua0ZUkVgW7Rq7QnE9CwSHUSXCdGYYddjow
	yCrXbnEluBagFZ5hiVmWAkGNWf+ydMPz0SBXLFf9AN4z7fCEVp1Bh5L5P6xBtb/k
	/AiXchND8BUGtYf02YEN+8sUozhmu8fCZTHxLtqTx2BN8Og+N3H7G6A2e4cERtBZ
	SEe0Sn9Ow5RabWoHKTg4rrNJ8nWSn+fwzRpGEUM/oj+vCTbN3Gz7ufu7Q==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013050.outbound.protection.outlook.com [40.107.201.50])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8drch-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:17:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCJ9pQK/XBSv57Jz6+YR9aEa0sQ5nyqWPLJO+xrJWCjiLTvA1deyRcwnR7wUnEXHwKTJVc21ytc6la/yWWdDktqHIRxizsm8aO6GtdESWp+qlqNaapQbxQu0PqKWCuZjNPgYRZHdnqnvUMzW6hsPOHGa7hFV8HofSSl3hux0Vljjnlfs0Cbez2abWvm/K12XpQo9D+3FWqLSQQc3Gesi6msDGrx3tjlUIet3/BgQUELmiYd7tCkNk0prNVOq67CMKE4XT+MCcJYaG8mnlM94OZq3EPPXsDtq5B3xVi74PdVImteGmEwtsRw45aCJPnfNje+oJ+ps+jiKnHE21rRodQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ATl2xgMWd3/monsN6X5uXMh5B+uhv7736aORVA6Joqs=;
 b=NdwrQA5hGpRL5jOq67l1CbgCLR45jO7Rh1s/3i2godXMCIMh3LR8MN532SO3eJWOEmDCakQi/bZuiMIKH6HRSe8nUbNgQJXo3590IGSfCSKMFVmCw7UaGFvrzUFYtsPqZ2t6qN5nCMoueNCUe9KFiX4N9PnPrUtF2lF0YlC66YUw93vhN4F0ZZpwVQ8B2jcC+2Ode2nXuD5U7htvWKhF0qQmn2eKnMEPxoqxEoXvu8ZsjLzZXwPAp8d6WOqC3BmLaNXZcFJqvrO++YYZRQGZBOBqdGIWzHZzXYRnWg2pkP/W8pspCT+9ecAxxwpSr337vMKXmkaO6CenzIu2md1/Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ATl2xgMWd3/monsN6X5uXMh5B+uhv7736aORVA6Joqs=;
 b=N7Kmx6N/H8EvESdJ1b3ELs9iXQFAXxvScGSEDr6AL1MSeJe/PVtL+GjD2llGG/z2d5P/uBhxVIpK5lp/k2HRtLX/gt5aszMcs5GxVQ5AiqJOmXo8bgFVkyiAUDyPqRerXaxDbnBvjXJNrXoWAuP7nqr2TMt6/W6kEjW9BzM+Jkc=
Received: from CY5PR16CA0010.namprd16.prod.outlook.com (2603:10b6:930:10::24)
 by DM4PR10MB7404.namprd10.prod.outlook.com (2603:10b6:8:180::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:17:44 +0000
Received: from PH3PEPF0005961A.namprd05.prod.outlook.com
 (2603:10b6:930:10:cafe::a6) by CY5PR16CA0010.outlook.office365.com
 (2603:10b6:930:10::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:17:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH3PEPF0005961A.mail.protection.outlook.com (10.167.243.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:17:43 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:17:02 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:17:02 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 09:17:02 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAFH2Lg446155;
	Thu, 10 Dec 2026 09:17:02 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbftG-0000000HOHm-249t;
	Thu, 10 Dec 2026 09:17:02 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] check_yocto_rules: Adjust to new layer changes
Date: Thu, 10 Dec 2026 09:17:02 -0600
Message-ID: <20261210151702.4144923-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961A:EE_|DM4PR10MB7404:EE_
X-MS-Office365-Filtering-Correlation-Id: f2c0e454-8275-40ba-0f0e-08df56d0bd19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|261021123027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: KJ4GVXzI85nInP8cHpJqUcDsBZfYztDmEQFiEbIUAf/Wcw2ucf85++CDUGFUOrkxyaRsF4nEKNpIR+enKD31PIil81+1R8s/Qwtst2/UqGktHJ8Ysb9IkSY8u2a43qMljcEJpA1yKVfqrql91+/B5tmSQi6lmv4XBkiLX20HIl2RgRVLhSHEaCqgc1mwgrJh35G7XD9RLPr2vtsX16Rlmh/NrjNQAVk+BQs3V1EkvXKwUu89tWWNy8Msk8qHnTK55jqvvPVY5cIWuoM9rtkcWmRHpg83hx/XsKuSurmwPwzaDOrIpBKHbbfJWsZ0FEwFpNt2cX+24CUKZ9jDxmYa1UdKe9F+QrxxFBaw6M07wZdzAmyQIHjg+vAZJiFBv2i3ax0VnuNunfq7FU1eiMmN4Jfo0k/qKHXCrFPj62VrHHQI5EN0Yt3LwkzHshg8WFJzUmHw7yN3DcmrMhB90y4PkaJqu5VjuUKX/mMrYho53nOMBXwxnSwuHvxMKITrWYOsebIXa+NgvMMNpnMWwH74jkMJ6iJkgbIxLi1yNHiqUqsSBkzczYouZt4hJu71Jv8qf++URRipoKYDmYQBvCwVCK8ccE3qk2t+stnHrHoQGb/ABZU6O7ErWAw0SoWKMmp2kNwNgycrTUSplSW6IfJJ4yRoyYRHaMoab5kGuWNLa80Z5I5QksmrSpVLUGnuEFSCx6gXzIv/eOyPj79G95KlvQ==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fHh8I0YTwa/JZ39bx/4YPedyL10I7yNEV1Asw2nBhcyjvhMvTIY/LRbjOiMYbxfeoc5gAJFVXR1wcn7jA6wncbGUesXwSyTd5jgoZtEFpKn/g3Y2Pm5dZJvb8FlrScpPzGF4icsO1A5ZnRDoRnetkKX75VdFWomkkDwdHyRrs61SlB1dokUeUR5dyaQOcsxUncUey+s5l7CiKG6l4Fq4O6U2vmGebbdDkL+LQ6G5ZO9PL21sEv3Dm7o17MChW69zlgAoVM6aqhQ8urqhGiArp0mtAliGxY8iJpyGmEmDp7SJ7GNEZQ3My33oxxSnK2IUI74OZUbkd0dUqhvaz2y0oS30IHwgv1Sbc+4SC153geUnPufzXw6woINjAhAnS3YVKmWG1FFSqtmOjfxxpYkzGk6e8rt3BOXw95itB+7igwIiggzTVRp8WYHtrei2FQu3
X-Exchange-RoutingPolicyChecked: DnUy+ao42uIizCfWpk3vkcFSRLXjHJpkTzz3ASXE8lHkyM2Ar2iXZp0E9iWxHRHmZqWlBbZLIJPDzT18extomHY4mTFx0c4uNIUYBKPqcM/gKJrCXGaum4krkmWiq6r26IlQBIJJmqxr66t/Lx01fLv38ERLKVnnLDMzr14bOTx6Lubi58YDtB74cF/iC4vgCSIGav45ttJyHOa6wVWiO3he+2rLvDGSTGG/Qw2muJa3c0jO7k7m6CHrGrmNewWFeDMaEQSizgbmoaPBRU8AKixueQEePPIh1+HpBPcKHNzMJAoePc+8yKaCmut24k2b1OZFyzvehSVytsL9lHX8TQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:17:43.4635
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2c0e454-8275-40ba-0f0e-08df56d0bd19
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF0005961A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB7404
X-Proofpoint-ORIG-GUID: kE6Y6a5aCqBrzduHkqchdcMaJFw2cJ7I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX6cpEY155PedS
 NDBhzC2Xqcsc9M8qMhkiwD6nf/+LWIRw/v5c0Qgd3VxSmG9Ofx+xmOpZg5YEd66VATC1oACopxc
 W1C9kYGklvZMhpoFbAwRRxB0V3VLgow=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1ac29d cx=c_pps
 a=/jEiNo7mPoItVXs2NspnyQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=Hz0q757lFI4mANfQhzEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXyBX+ZBEVIeZW
 xVZ3BUAm38zEWCOwjSxHXlpBTM4VYFop1ZMVzUdBx7RCAw4gpTTRay63CJ8Lo9gvp5UzbJzQyC+
 pAIKulnhM0sROhebquY9bWDGA/FORi6Nl88sAXjxnJ7PGffR7vXuUKnZzPL+SVx4y2He3lcOahN
 uV2BZ2C3H5avOWAZeRXrbxGcw5jPq8K+R6FpyABffaTr2Mj7zJcGryyAXhhE8Sc8n5Il1ObvP4G
 UyQBCpX9LyTMVaYCHZG3letlHCZ7bzZKRHkqXTO+arh8HqEXTtiSLS/oNJUYTw0oW72yJae1DLX
 dgeDwSMekqdh9ZkmCgM9WBCZc07mIkrWoJTq3FsbQMP9kwffym4QUFMzjBWRtuQZkQPQ98qJ2Db
 sR+02jgHpWKZeQmjoiRWqN7Tby2xKlWjzaC1CqAyvyEJ2ZmRTRDSE2+o5vaVJohg/1P7qx1eEmH
 aH3Asnas5dvMV38UJ0g==
X-Proofpoint-GUID: kE6Y6a5aCqBrzduHkqchdcMaJFw2cJ7I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 10 Dec 2026 15:18:00 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20620
Content-Type: text/plain; charset="utf-8"

The dynamic-layers changed to dynamic-recipes and the layer names all
changed.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 check_yocto_rules.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index 5f67f7b3..e110cf72 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -11,7 +11,7 @@
             "meta-ti-bsp\\/recipes-graphics\\/mesa\\/mesa-pvr-\\S+\\.inc" : {
                 "skip_vars": [ "TOOLS", "TOOLS_DEPS", "GALLIUMDRIVERS", "VULKAN_DRIVERS" ]
             },
-            "meta-ti-bsp\\/dynamic-layers\\/security-layer\\/recipes-ti\\/initramfs\\/ti-core-initramfs\\.bbappend": {
+            "meta-ti-bsp\\/dynamic-recipes\\/meta-security\\/recipes-ti\\/initramfs\\/ti-core-initramfs\\.bbappend": {
                 "skip_vars": [ "TI_CORE_INITRAMFS_EXTRA_INSTALL"]
             }
         }
@@ -22,17 +22,17 @@
             "meta-ti-bsp/recipes-devtools/binutils/binutils-cross-canadian_%.bbappend",
             "meta-ti-bsp/recipes-kernel/linux-firmware/linux-firmware_%.bbappend",
             "meta-ti-bsp/recipes-security/optee/optee-%.bbappend",
-            "meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-bsp/u-boot/u-boot-ti-%.bbappend",
-            "meta-ti-bsp/dynamic-layers/openembedded-layer/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-aragoconf_%.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-core/udev/udev-extraconf_%.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-kernel/linux/linux-ti-staging_%.bbappend",
-            "meta-ti-bsp/dynamic-layers/security-layer/recipes-ti/initramfs/ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-layers/tpm-layer/recipes-ti/initramfs/ti-core-initramfs.bbappend",
-            "meta-ti-test/dynamic-layers/qt6-layer/recipes-core/packagegroups/ti-test.bbappend",
-            "meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/flutter/flutter-wayland-client_%.bbappend",
-            "meta-ti-test/dynamic-layers/flutter-layer/recipes-graphics/flutter/flutter-samples-material-3-demo_%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-ti-%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend",
+            "meta-ti-test/dynamic-recipes/meta-qt6/recipes-core/packagegroups/ti-test.bbappend",
+            "meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flutter/flutter-wayland-client_%.bbappend",
+            "meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flutter/flutter-samples-material-3-demo_%.bbappend",
             "meta-ti-test/recipes-benchmark/stream/stream_%.bbappend",
             "meta-ti-test/recipes-extended/bc/bc_%.bbappend"
         ]
-- 
2.43.0

