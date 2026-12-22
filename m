Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.73012.1797940072439606615
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 03:47:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Z6zvMvzi;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=IWZlq/XQ;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: danishanwar@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9AfRw3613875
	for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 05:47:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=//RzTCXzTCN6Q
	g1Q0Joc18vrtO3naBLPFjrZoNcsxEs=; b=Z6zvMvzif73en6ov3kZiBSGC3YZj/
	AdeR5fAQqpFF/aFPXu2Cp90zWRgB0HGOzk2Jd/0GKC4uVWAiLLP7XYY6eelmoH8A
	s8jIebH+k3qyLzzrzeLXLjtjBClP5akxwnftP9+F0z37ZDcr0CzjcuPC7YhIaGxu
	Z0xXUyQaslY4Y5ZhoxC/ZVxn4+gDtqIjLRgw0IlWgGGsy8XcaPZPaEd9r5wfboq4
	DP5B+HjRCVKmKWYJz41Gv1FaeNIKgu0F7ul0uTNNOJITMNtE5J1n1Yj2n9augDJ2
	Z5Vx6O5zQ79JAkrOnzayTXIPZSGbqybPF5k+rJX5fam4FEBPzl1Pum6aw==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012006.outbound.protection.outlook.com [40.107.200.6])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7s33h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 05:47:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TZkdn5foHGebh1GxNNWSYQvcqt1ljaRgcurttRivhO/lYWFDVIRlCnaNRy6ShKvUt2H2XKbV1gb9TKK54wSbFF55aESFBIJw6VP/021UAGs/1ISIiirDc4v3gNaMwZnk3ICFeeiO79d0hq84gKXMLO3/L4YCqLIRxLI2tE1PqJRAYHOAmYot7H55gnFFxgNz8rvRpgWWmcVD1VmHc4ZqVZYH/3JYHWep//FEtq6ADokk2eEIyHoQzycZET0wVkimIkNgrI7SKqWvwGcCmlb0V/41tQc1bRaaNagqVw+D7QyRdb8MQPVwLV4Dyq6x2d5O+CBauNZK4gjgq6s8EYCzcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=//RzTCXzTCN6Qg1Q0Joc18vrtO3naBLPFjrZoNcsxEs=;
 b=KvY/jixXG6lBQmPw8izM/eNjM/Y0sxKt5StUlQqSvUPrXy0WzJrgsNhq5RM52bJXksBaYhpCVy1R3V+3XPw/iffzaAWExAQy0/xfVC7fgDQTZ//exnHk04QIA4ldkLX/be6++DYj2qVf5rHnq09dUMTjlnjt6wSHuVLRgp+VlfqNzuGdS5iIf45YvQOft45nIWvlBlwxVqot4NkMA2j41JwTo/EZLTiw/ZdP146u4QIW92ZlXsJv6Wiz1jCN/Dm1EDYWkQdFZCUCOHNxFXhpf8bQeUpwvMErjpcZMKPm+bGaZ5NUCjXn8CfE8liLf43WTPGwFN3WMeYNdygYOVb4PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=//RzTCXzTCN6Qg1Q0Joc18vrtO3naBLPFjrZoNcsxEs=;
 b=IWZlq/XQAwPn+bx79h9I9aOaSBaHjuh6rBMYgZCFU5fkfhduiojQwYFyXyMDLKsxxg9NNLuY1nn9/SSGIXKUPVk/y9NqeOMJsqXpIXioibJt/hC0soVVvJShaGd/6MOABpSYz4hjGu2lRu9QjJXJNUnHpyl/F6ge+z9+oRVqCHY=
Received: from BN9PR03CA0936.namprd03.prod.outlook.com (2603:10b6:408:108::11)
 by DM6PR10MB4363.namprd10.prod.outlook.com (2603:10b6:5:21e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:47:44 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:108:cafe::8f) by BN9PR03CA0936.outlook.office365.com
 (2603:10b6:408:108::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 11:47:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 11:47:41 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 05:46:57 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 05:46:56 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 05:46:56 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMBku8X529218;
	Tue, 22 Dec 2026 05:46:56 -0600
Received: from localhost (danish-tpc.dhcp.ti.com [10.24.73.69])
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BMBktq0023322;
	Tue, 22 Dec 2026 05:46:56 -0600
From: MD Danish Anwar <danishanwar@ti.com>
To: <meta-ti@lists.yoctoproject.org>
CC: <reatmon@ti.com>, MD Danish Anwar <danishanwar@ti.com>
Subject: [meta-ti][wrynose][PATCH v2] conf: k3: Add ethboot tie-test-builds configs
Date: Tue, 22 Dec 2026 17:16:53 +0530
Message-ID: <20261222114653.164514-1-danishanwar@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|DM6PR10MB4363:EE_
X-MS-Office365-Filtering-Correlation-Id: 762a72ad-4850-4766-ee0b-08df602162a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261021123027099003|261009223027099003|261021121427099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: BA5LPHCcsHIGn5lg/gw8VSpBmGjxrEPEmNXjNp6jp9WUq0Z4LwJ9j4QMx8JTkmMjZu/BJWjtas36wvimo5zVqmhrN5QkiGZuPKJJJYjyvawI4AZ+zOI24LuRTh+urs9w8B5UgQL/hHUecKVAV1DLIgAf7AQKfeSGevo+dDJaJFIdpXNBd3ebSPl0SzqNH745vMq82R6VXpKijiaXNWVED2A1XG0YQn36SKVbjojO0sKFluplFnUT8n8BsHg3kk4ABz7Pyq8+FPd5iQHfzYzpxZOTnjoXQDaRFG81ZuYT1KcmczVge9zKu48GLsKQmNGly8G+i/IcYKCwAKDJujBbMjxAYJG2kbVSXEV2PIi7tw0vqOgHq9m1lyb8OF24Hp/cqljd2hxIWTSkVQ/nujMO1vuxtLiginHgBsX1kuZFagJ7/lxVQrGQpdfyg8l1UNFLWKZNjP4CbkvddifRgKxBWUHYFrzQTnAyC+gtTOFDfi9ufz+sV6APvGBInm0+QW8UevPa7loMD1hf/7d6DU2HKDYZbw6ZatRy5nwMmhnvSPBrUOar2BxIeCoe1ZawzwvfrpzVdc36UvcXNJ4eaa/t1tJEhFYlVMahltPxRZwAzneUDwgSF1dneeNzUsSKCO03+OMRfEkv+Z0xL5Z82ZakI+5cbNKcW/W4mlaFt1GyM3M=
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vZTMTBhteTbN6tc99JaaZaa5E1pBsoX7p3joB8Q4qDdBbQTVRlZ80csoxKY+QwviSmWGYSO3j4HsYO93zacf0SANWbTHMqEEC+PC9Xttjui9bHoAOG3S1x7RmTuLAMh0gtMlElth2gfppJNhTRYaQb4K4BbbsYejZ7UdQ837RYDx+YYMTkb6c+2QJPP4HRQgSZkioBLUIWHvS5jebF86fCPnyHevX62+8deRgAwt6x0hdCgBFTTYfldNq9n/1AIGgX60u4YM8gnzUERW957MDuUgK7RAmEbBDH+SI/ZbetRLvhQIjpDwfW2qFnS6IIMhpK5eEW5bmRMjP3YW/nWvTmhFPm/+5IfSpcsGzg9ij4Ap/X9/84A5fVuvQYQ5WwzCtiX5UqNpsL5RY7mDaWq1o3bHI2MlbUOPHkyWedisl+fJrBw1aUWQwREArFg6NJ5h
X-Exchange-RoutingPolicyChecked: Uxph3TPEwYEF5JZOqRsscE/4M1o7mtjQZUCeKc4FDZ3ehjJa2QLFvjvLEGqVr1Zpy0ZeLzt6bfm43NmkKwUKjOayGfQQKylzZV+ccQZ+8oRiAdu2IxbiyYcSJIj0Qbq0BxG1FqT7pfFKExochraJ9CmIwOLfhiC7dofg5DffqkpLoZxu46ohJ0A3PJoXUbh5PU0x/swSKNXncT+7Dq4SeCVWBZ68d8w4lJcDsjrLvdn3gIVbF4LGUIoBtLOt78B3pKe6+LbOJp/Yif5aAiKtd6Y+jRPtMn8X2mWWk0mmkRyxZSqqLT7H3qa3Ty0y3Zo8Aj2K+6pnTttrBvH2MMg7XA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:47:41.4232
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 762a72ad-4850-4766-ee0b-08df602162a9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4363
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfXwgLolpyzrjyD
 xrRTJEO6Z2qixaBTQVMHm2OgtR5aRs+LK+Igg5KJil0W6+aUBxnDrdJO0CMmq/rv3A7+h1BcPKa
 9cJ9nFeqG59dSDcc216OcFi7/v09aiqELl39MVpaIiRqet6CI4LNIdUAphQMqfyjEFsyvZ00t9V
 tMyqCP3p3DVy1GgHjoaOHYv2NiFExoQB622Wg8W2fk+MypIFCNUuHKCy7tcZhzaPuJdR6V8Slhi
 Yl8IWaorI7uJoOsfrBZ8+N/NG8JKd9FJwg29Jm+gdUT+gSesY8RIaYuxtaDcNOWxLTxmKEDfLh2
 4GrdNxb6VelhI23Sm6dGatbMtdpqn+iwCUe3ZPLIuTDP6l5SAr0XMSmpQbaIFNdSaaheOg08Ld2
 L0Y7P0BAKmjh2nefzUZod/o2HMulFdSMevIMYtB/IXT1gu2LcsPoZIqQFhHZ6FoTY8rZrhDSlmk
 zQ2ltFYD93PBnbeIeug==
X-Proofpoint-ORIG-GUID: FjYc95VNeZtx7nlfPOBVGgW8xeIfWeBc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfXxALihzVWFi/B
 PtkKoWEv/dv4F87EK80UrXCNd0c0H4CV8e9ZQzl1dtE8hBeDzpeIhctc9nnyi9lz4KittcyOa/1
 g/anpKjQXLWLwgyF/s5mPvDA8Fj7DBs=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a6367 cx=c_pps
 a=wcVwjJSTJ+Ev3TLsT0vURw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=VCrWPUODVJsp3Wyi690A:9
X-Proofpoint-GUID: FjYc95VNeZtx7nlfPOBVGgW8xeIfWeBc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220030
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 11:47:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20659
Content-Type: text/plain; charset="utf-8"

Using the UBOOT_CONFIG flow, build the Ethernet boot variants of the
R5 (tiboot3.bin) and A53/A72 (tispl.bin, u-boot.img) U-Boot alongside
the main config when tie-test-builds is enabled, the same way usbdfu
is handled on the R5 side.

Covers am62x, am62x-lp, am62ax, am62px, j722s, am68 and am69.

Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
---
v2 - v1:
 Addressed Ryan's comments on v1

v1 https://lore.kernel.org/all/20261204093423.3309136-1-danishanwar@ti.com/

 meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf   | 3 ++-
 meta-ti-bsp/conf/machine/am62axx-evm.conf        | 6 ++++++
 meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf   | 3 ++-
 meta-ti-bsp/conf/machine/am62pxx-evm.conf        | 2 ++
 meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf    | 3 ++-
 meta-ti-bsp/conf/machine/am62xx-evm.conf         | 6 ++++++
 meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf | 3 ++-
 meta-ti-bsp/conf/machine/am62xx-lp-evm.conf      | 6 ++++++
 meta-ti-bsp/conf/machine/am68-sk-k3r5.conf       | 6 ++++++
 meta-ti-bsp/conf/machine/am68-sk.conf            | 6 ++++++
 meta-ti-bsp/conf/machine/am69-sk-k3r5.conf       | 6 ++++++
 meta-ti-bsp/conf/machine/am69-sk.conf            | 6 ++++++
 meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf     | 3 ++-
 meta-ti-bsp/conf/machine/j722s-evm.conf          | 6 ++++++
 14 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
index fb2fa7cf..e3d1769a 100644
--- a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62ax_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62ax_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62ax_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62ax_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62axx-evm.conf b/meta-ti-bsp/conf/machine/am62axx-evm.conf
index db409e5b..3679966f 100644
--- a/meta-ti-bsp/conf/machine/am62axx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62axx-evm.conf
@@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am62a7-sk.dtb"
 
 UBOOT_MACHINE = "am62ax_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62ax_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62ax_evm_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
index 292b658b..59a8e3b5 100644
--- a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
@@ -12,11 +12,12 @@ UBOOT_ECDSA_SIGN_CONFIG:bsp-next = ""
 UBOOT_ECDSA_SIGN_CONFIG:bsp-mainline = ""
 
 UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
-UBOOT_CONFIG:prepend:tie-test-builds = "usbdfu "
+UBOOT_CONFIG:prepend:tie-test-builds = "usbdfu ethboot "
 
 UBOOT_CONFIG[main] = "am62px_evm_r5_defconfig"
 UBOOT_CONFIG[ecdsa] = "am62px_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62px_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62px_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
 
diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm.conf b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
index cbae21c4..8ebca5d4 100644
--- a/meta-ti-bsp/conf/machine/am62pxx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
@@ -35,8 +35,10 @@ ECDSA_BOOT_FILES:bsp-mainline = ""
 
 UBOOT_MACHINE = ""
 UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
+UBOOT_CONFIG:prepend:tie-test-builds = "ethboot "
 UBOOT_CONFIG[main] = "am62px_evm_a53_defconfig"
 UBOOT_CONFIG[ecdsa] = "am62px_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62px_evm_a53_ethboot_defconfig"
 
 UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
index 9c8147e8..6b707007 100644
--- a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62x_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62x_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-evm.conf b/meta-ti-bsp/conf/machine/am62xx-evm.conf
index 5f75943c..9eaf1a99 100644
--- a/meta-ti-bsp/conf/machine/am62xx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-evm.conf
@@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am625-sk.dtb"
 
 UBOOT_MACHINE = "am62x_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62x_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_evm_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
index c65c624c..46a13e3a 100644
--- a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_lpsk_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62x_lpsk_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62x_lpsk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_lpsk_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
index 44fc82ff..10f5e01c 100644
--- a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
@@ -27,3 +27,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am62-lp-sk.dtb"
 
 UBOOT_MACHINE = "am62x_lpsk_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62x_lpsk_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_lpsk_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
index 4637f7a5..4cfa6d56 100644
--- a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
@@ -5,3 +5,9 @@
 require conf/machine/include/k3r5.inc
 
 UBOOT_MACHINE = "am68_sk_r5_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am68_sk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am68_sk_r5_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am68-sk.conf b/meta-ti-bsp/conf/machine/am68-sk.conf
index feabbfd1..59e9c0cf 100644
--- a/meta-ti-bsp/conf/machine/am68-sk.conf
+++ b/meta-ti-bsp/conf/machine/am68-sk.conf
@@ -21,3 +21,9 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "am68_sk_a72_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am68_sk_a72_defconfig"
+UBOOT_CONFIG[ethboot] = "am68_sk_a72_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
index b989cf98..3d653592 100644
--- a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
@@ -5,3 +5,9 @@
 require conf/machine/include/k3r5.inc
 
 UBOOT_MACHINE = "am69_sk_r5_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am69_sk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am69_sk_r5_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am69-sk.conf b/meta-ti-bsp/conf/machine/am69-sk.conf
index 3785dca6..64758b51 100644
--- a/meta-ti-bsp/conf/machine/am69-sk.conf
+++ b/meta-ti-bsp/conf/machine/am69-sk.conf
@@ -22,5 +22,11 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "am69_sk_a72_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am69_sk_a72_defconfig"
+UBOOT_CONFIG[ethboot] = "am69_sk_a72_ethboot_defconfig"
 
 MACHINE_ESSENTIAL_EXTRA_RRECOMMENDS += "ti-eth-fw-j784s4"
diff --git a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
index 3cb95142..b3ab772b 100644
--- a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
@@ -8,8 +8,9 @@ UBOOT_MACHINE = "j722s_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "j722s_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "j722s_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "j722s_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
diff --git a/meta-ti-bsp/conf/machine/j722s-evm.conf b/meta-ti-bsp/conf/machine/j722s-evm.conf
index 8d69a23e..6df44eae 100644
--- a/meta-ti-bsp/conf/machine/j722s-evm.conf
+++ b/meta-ti-bsp/conf/machine/j722s-evm.conf
@@ -16,3 +16,9 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "j722s_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "j722s_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "j722s_evm_a53_ethboot_defconfig"

base-commit: 2c268c18f86660b0f62c8511b72001e369d029e9
-- 
2.34.1

