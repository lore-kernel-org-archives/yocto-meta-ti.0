Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10976.1797470073414144893
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:14:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=nGisIr5g;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=sEySO4+D;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtOew658319;
	Wed, 16 Dec 2026 19:14:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Xe+YsxqpRKiov
	DVkTOwBSG7orX9y1mk6cKidzbYVxcg=; b=nGisIr5g2reLwswwGd8su7z2IMeVt
	0RUSlHvhNiMBMDOTwU5lANEvjQpyjKkU5WGeipa2EHhk6QrtFYjhSwXKDf7x5sFC
	M5HjGWHeQYAa3khupUQJN4zFPkK4fZPoW+Dyzb8RyysetQuLqaDZcIccaBOKiN61
	I5vq32LjuDzp+5YXYiUiTPW4JevtSon3fT7hj43QWgpQ6y/SR5qzpHNSmkxyY+/n
	4lnau8RNSytYT71ggL7neeGq9A+J5DZ9CeuQZ3uBjWVo6M8zt1avmI2StAOd5gtk
	oRppwR+/PjsbNE/1zbVL3VnzxgkXX4PxF7a0d4TrOxrFpsP8K6oDSUGIA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012003.outbound.protection.outlook.com [40.107.209.3])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpn2ee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:14:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DSYj7F2t8sjX7Woi6EhJG3hJOBGT0ip2NFof9BWlLFoJECWCWKER2y98P/sJL0XzhE1xG55qUsI04C+GLNx1Aq4PUavBqwuRyHrW1nVS2iNyQwxgwAPol+a33Xbi7Y4SYM/CEgR7ZIQ6wTo8ocMB6wTmyCM538/XdjdGjSfqwxe86+bDAXVHw1TWR7r+sz+2Z1IPfLmENQgWdwvUnnasI9YqX1nppgRDW+2DrWjRIqXgAZeb0Q7A0XblOK92edXRYiz2pkft4TKtAs+75EUFhOEbZHXaSYnkRKTiBddr4aqwiDUIPxaKahj8bf7rM09FCUateGxN+Y5DD30oumuFHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xe+YsxqpRKiovDVkTOwBSG7orX9y1mk6cKidzbYVxcg=;
 b=X/oragrJZTwzcCz8GtV2SF3aMdy5oK8NKAEJI0l+1+7uEZ8ImwP4V3ZzxPyN4Emi6fzcFIoc1UW4HuNPLdL49f9/ZZS/tAWtN01z6PwWiUe1sJP6p3sDu8q+K1DAosujWie3/e6lCeKQQU1D9378tm36h3NVJ4bZ1Gu9Hm2p1sTZzMrVvBctIxN44+nyaIYOofwPt/wPfZkXcqJhwZpe/XRfLdeuW+3+VBcZ49hLEIlHeqryhn9Hdf4Uh4TOR93Kb0tMwSZd2LaklPFgVGaMhg5leJfNyduMU02bERo5pbPu95Ma32ixUTtX6WGbbscCc0iTGp0AvXU3c0PE0ZprBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xe+YsxqpRKiovDVkTOwBSG7orX9y1mk6cKidzbYVxcg=;
 b=sEySO4+DxF+sV+ekjEm0uXKFqrO56fbyJb8HFnpS9BLyKnzs3JdCQ6n2B7WwijAyHQgTYUILOh6vpmxhH+w1+U0kRBYJ9gMRsSLoQ04fO9zQfqhIRRXjTg3cCU4jrIBvcBfzhCrBpZPjfF1JbxRGMulYgbYkpaUlNjO5fdTo7WY=
Received: from DS1PR05CA0020.namprd05.prod.outlook.com (2603:10b6:8:23f::7) by
 CH3PR10MB755510.namprd10.prod.outlook.com (2603:10b6:610:347::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 01:14:26 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:23f:cafe::a5) by DS1PR05CA0020.outlook.office365.com
 (2603:10b6:8:23f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 01:14:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:14:24 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:13:31 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:13:31 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:13:31 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1DVxP442195;
	Wed, 16 Dec 2026 19:13:31 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xe03n-00000008ZlV-1pBa;
	Wed, 16 Dec 2026 19:13:31 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
Date: Wed, 16 Dec 2026 19:13:31 -0600
Message-ID: <20261217011331.2044097-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|CH3PR10MB755510:EE_
X-MS-Office365-Filtering-Correlation-Id: cc4457df-ecf9-4173-c301-08df5bdb16ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|56012099006|261009223027099003|6133799003|3023799007|18002099003|261102130727099003|261022075727099003|261022115727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: twRN4K1hAKogc26B0gtqak3NJwwP3Xv9p/IHf0Omp5ihy2Ub1k5znPZyMB0POvhBPJTuqeD0vvwvnbCArwe9yQbFF765klDMv4ZTtHRHBCCH2CARCUhSUkwLAfIRAzUTk+D6AsqSQ2NTmBE58cDMpFdzC9J5sCKDbbdQJjR1RTj/tqXqaq914PMC35zyF8cH+xvQrzKmw1XpxrXI4ZxnZ4ZV20DwngbSUxwdMB7ofHiEESd+pQ9uprjx4s03M/iNo7+8QP9LC5SzK0fkBMlkXlJHuVibKkCZbQcrAZGyIvJQnUcwsTKhg+ai9YJSIyJsr+XJoQio2VgGEoGST4y90TjvNO3U1sckayb/CGGGf/DIknuHVW/+/Y+uuKLVuCR5WXlpv42TMiiJ0zbPcA9ow8XpVePMi6JLPdLL1PPYvFUUHrWvlxhkqRoExXeNyVWAJrse/hOkmnLFYwCkkfiIPra9d29DbxoPzEJh5HZx0NbaYLpspu7Ep4nbGwIwXeBK1H4cFFiQU9yk71XeuUYHLTt9WQgGMjfQehioYSUUIq/e+V2mqdJOeiLhZ8tyYmEyT+CMdiOBuanwUCBw/tRNt+hvVQq5Yrq54Jl9Car2G1HUKqdGikJvvrcBDyDkmGgfVXg94QJUsoFnSNx7qicM6ayCbb5TkABOfc8al7wnNxlplk0IEWnWvAaqtsKhFSOK4GrddO8Few0MdjeKl005xg==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(261102130727099003)(261022075727099003)(261022115727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /v4UpNis5D+5YbOpZMEiyIP/6swYlskX8D1ESuD+qgSxYXtFRN61uB4yMwo5lKeXNsasLE+xiSYhfQBWjf6JYr3fsLIWF6IIKEyp+xoFjQM4M5ChIaifKJXtwdspKs9eaK9tPxLuFx7JSuNijyNRz0glku03keLNP3DGG1zrWcHF3tGqoxIWVX+TP9HJVfFl0Hb5AnmbZkD3xvVIxj8/MPf5BrE9wz+41J0V+bJqO6xCzn9W49W/zeIBdlpOi4XFPqSZ3TT/12C5/M5+vfrxdOmzpj+4ZIZuaS1Y/E2DtMOWQ2HRxfIKDp3QgAgNHfE+6k7jaKz/dQnOPVu+6skARDpjuOpkktvNRXpsx5ZMsY1qlIBZ3CBqimaz+OZ6QhZfAwfFRkgNU7L9xHYJjzxgfoVIXJEr6ZKg7Xe1tJKm04H6L9gDkZc59yQ5R57cfzTr
X-Exchange-RoutingPolicyChecked: eJMrnUsm+eCa1cnqZhrWFIPv5R4LBia4BFYezh0r7lCBzkEQMAAMv2xL6UL/o02OB+ncTducm4pHuXV1NRgxQhAEwGhyt3It6920JI5zy0TdEzyzmXQcLuBeU4Won/xJp/0O5HEvAllk/5UYgTi09c/Ri8PLda/t7kIugKmFK1HDAxW5qgVK8nRUOtx4VzvARSPUhxhM29OxqJfeN38Kn8jv2uLX/JFVYWqVdNjeWDUrQR+VRFQZl9kJHxAYpK10faQwSptOj2EW4zkg7RIldPEQfWCqaM5z9+mSJ5466XsbT6kmZ9SThrkmQtHCWctlWekQ4etxUr1CIO6LKp8C0g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:14:24.7329
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc4457df-ecf9-4173-c301-08df5bdb16ca
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB755510
X-Proofpoint-GUID: 2rjAaQp64qOUxfB1Iiv2lomC0WAasSat
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b233778 cx=c_pps
 a=9H9ADJ10uJ0pYmVeXPB43g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=Swb1Q0JT1lddAil3qPwA:9
X-Proofpoint-ORIG-GUID: 2rjAaQp64qOUxfB1Iiv2lomC0WAasSat
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfXzIw9BY8Ng9sp
 LTsxATQmcI83f9iMVNWNO6FXFDdPzt8Cj929a8F1NsdjSR3QsnY1akTx5uf16a5BVzDhwuFAgKU
 YdLuJVIPgGkTFzI4C3lDCX51v+/3LKKtoQQRiPEcy/7NMqG/vEoiNUe4oog7KVevGKvkOZ8B9UV
 717N1yOu+U8qCOSHOszLH+5WuqTkuLxyO+sF+1xsZelJLCnU7tDzNQ4++qqbeqCc9fe7fBZEbJ5
 iHKcAzdTTIrzEqF6M/StnVrdkSCWZCC8mJb/ossWzsL/9PJpl74op2XfrBoRNfAGLrmLfF4Ge6E
 Eh9xpi6PMNF301PLVbIav8RewFqg5eDga065b+RGIwLYFEwFNxMF3ZAZBdFgq0s078nGS0fyljr
 p1EUk80jfWOGaUvPhDhClzH2Uoef6YkcoHNRz3badgayQV5AVv3pjxsHK9BnDdDM5WoGb4XNeIV
 1Gvpvlg9dNBcjiglNEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfXyZvlgyNIn4Cm
 kNhklKAGrCtf+lA8mpWXXF1nBk1S7oAXfhzwwE9R096mKXmzbJP5F3dfbQWA4nLVC7XuJTFb+ky
 5Rp4X0rmA47eZEp7UYJO3Twi9XEr/eg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170004
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:14:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20647
Content-Type: text/plain; charset="utf-8"

More changes that we need to adapt to.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-bsp/classes/kernel_legacyhs.bbclass                 | 2 +-
 meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb  | 2 +-
 meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc         | 6 +++---
 meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb           | 2 +-
 .../recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb    | 6 +++---
 .../recipes-graphics/libgal/ti-gc320-libs_5.0.11.p7.bb      | 2 +-
 meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb           | 2 +-
 meta-ti-extras/recipes-bsp/bt-fw/bt-fw_git.bb               | 2 +-
 meta-ti-extras/recipes-bsp/cc33xx-fw/cc33xx-fw_git.bb       | 2 +-
 .../recipes-bsp/wl18xx-fw/wl18xx-fw_8.9.0.0.86.bb           | 2 +-
 meta-ti-extras/recipes-devtools/cuia/cuia_1.0.0.13.bb       | 2 +-
 meta-ti-extras/recipes-ti/bios/ti-sysbios.inc               | 2 +-
 .../devtools/gcc-arm-baremetal_7-2018-q2-update.bb          | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb     | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb    | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb      | 2 +-
 meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb        | 2 +-
 .../recipes-ti/devtools/ti-xdctools_3.55.02.22.bb           | 2 +-
 meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc            | 2 +-
 meta-ti-extras/recipes-ti/jailhouse/jailhouse-inmate.bb     | 2 +-
 meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc                | 2 +-
 meta-ti-extras/recipes-ti/xdais/ti-xdais.inc                | 2 +-
 22 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/meta-ti-bsp/classes/kernel_legacyhs.bbclass b/meta-ti-bsp/classes/kernel_legacyhs.bbclass
index 13e11e25..28b7fb34 100644
--- a/meta-ti-bsp/classes/kernel_legacyhs.bbclass
+++ b/meta-ti-bsp/classes/kernel_legacyhs.bbclass
@@ -34,7 +34,7 @@ KBUILD_OUTPUT = "${B}"
 OE_TERMINAL_EXPORTS += "KBUILD_OUTPUT"
 
 # we include gcc above, we dont need virtual/libc
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 KERNEL_IMAGETYPE ?= "zImage"
 INITRAMFS_IMAGE ?= ""
diff --git a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
index 68b61f03..c2252bf1 100755
--- a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
+++ b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
@@ -32,7 +32,7 @@ ALTERNATIVE_TARGET[j7-main-r5f0_0-fw] = "${nonarch_base_libdir}/firmware/${CPSW9
 ALTERNATIVE_PRIORITY = "17"
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN} += "arch"
 
 do_compile[noexec] = True
diff --git a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
index ab5bd6bc..11d08a8f 100644
--- a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
+++ b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
@@ -33,7 +33,7 @@ TI_LINUX_FW_GIT_BRANCH ?= "branch=${BRANCH}"
 
 SRC_URI = "${TI_LINUX_FW_GIT_URI};protocol=${TI_LINUX_FW_GIT_PROTOCOL};${TI_LINUX_FW_GIT_BRANCH}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 # Make sure that lib/firmware, and all its contents are part of the package
 FILES:${PN} = "${nonarch_base_libdir}/firmware"
@@ -43,10 +43,10 @@ INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
 
 # This is used to prevent the build system from splitting out the firmware debug info into a separate file
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 # Firmware here are prebuilt with no external dependencies
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # Disable arch checking as firmware is likely to be a different arch from the Yocto build
 INSANE_SKIP:${PN} += "arch"
diff --git a/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb b/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
index 323d85c6..5cf7f2e8 100644
--- a/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
+++ b/meta-ti-bsp/recipes-bsp/vis-fw/vis_01.50.07.15.bb
@@ -30,6 +30,6 @@ FILES:${PN}-fw += "${nonarch_base_libdir}/firmware/${DSPAPP}"
 
 INSANE_SKIP:${PN} = "ldflags"
 INSANE_SKIP:${PN}-fw = "arch"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
diff --git a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
index f4a97522..e54462f9 100644
--- a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
+++ b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
@@ -45,10 +45,10 @@ INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
 
 # This is used to prevent the build system from splitting out the firmware debug info into a separate file
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 # This is a prebuilt with no external dependencies
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # Disable arch checking as firmware is likely to be a different arch from the Yocto build
 INSANE_SKIP:${PN} += "arch"
@@ -56,7 +56,7 @@ INSANE_SKIP:${PN} += "arch"
 # Zephyr-Firmware has no configure, compile, nor clean steps
 do_configure[noexec] = True
 do_compile[noexec] = True
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 inherit update-alternatives
 
diff --git a/meta-ti-bsp/recipes-graphics/libgal/ti-gc320-libs_5.0.11.p7.bb b/meta-ti-bsp/recipes-graphics/libgal/ti-gc320-libs_5.0.11.p7.bb
index 563f72eb..77c5b565 100644
--- a/meta-ti-bsp/recipes-graphics/libgal/ti-gc320-libs_5.0.11.p7.bb
+++ b/meta-ti-bsp/recipes-graphics/libgal/ti-gc320-libs_5.0.11.p7.bb
@@ -9,7 +9,7 @@ REQUIRED_MACHINE_FEATURES = "gc320"
 
 COMPATIBLE_MACHINE = "am57xx"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 BRANCH = "ti-${PV}"
 
diff --git a/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb b/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
index d942a71b..1ae0efb0 100644
--- a/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
+++ b/meta-ti-bsp/recipes-ti/secdev/ti-k3-secdev_git.bb
@@ -32,6 +32,6 @@ INSANE_SKIP:${PN} = "arch ldflags file-rdeps"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-ti-extras/recipes-bsp/bt-fw/bt-fw_git.bb b/meta-ti-extras/recipes-bsp/bt-fw/bt-fw_git.bb
index ba767916..3ddc4a7b 100644
--- a/meta-ti-extras/recipes-bsp/bt-fw/bt-fw_git.bb
+++ b/meta-ti-extras/recipes-bsp/bt-fw/bt-fw_git.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f39eac9f4573be5b012e8313831e72a9"
 
 PV = "8.7.1+git"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 SRCREV = "0ee619b598d023fffc77679f099bc2a4815510e4"
 BRANCH = "master"
diff --git a/meta-ti-extras/recipes-bsp/cc33xx-fw/cc33xx-fw_git.bb b/meta-ti-extras/recipes-bsp/cc33xx-fw/cc33xx-fw_git.bb
index 915ee64b..f1aaec03 100644
--- a/meta-ti-extras/recipes-bsp/cc33xx-fw/cc33xx-fw_git.bb
+++ b/meta-ti-extras/recipes-bsp/cc33xx-fw/cc33xx-fw_git.bb
@@ -7,7 +7,7 @@ SRC_URI = "git://git.ti.com/git/cc33xx-wlan/cc33xx-fw.git;protocol=https;branch=
 
 PV = "1.7.0.323"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_compile[no_exec] = "1"
 
diff --git a/meta-ti-extras/recipes-bsp/wl18xx-fw/wl18xx-fw_8.9.0.0.86.bb b/meta-ti-extras/recipes-bsp/wl18xx-fw/wl18xx-fw_8.9.0.0.86.bb
index b49ed736..92499f48 100644
--- a/meta-ti-extras/recipes-bsp/wl18xx-fw/wl18xx-fw_8.9.0.0.86.bb
+++ b/meta-ti-extras/recipes-bsp/wl18xx-fw/wl18xx-fw_8.9.0.0.86.bb
@@ -7,7 +7,7 @@ SRC_URI = "git://git.ti.com/git/wilink8-wlan/wl18xx_fw.git;protocol=https;branch
 SRCREV = "5ec05007f2662f460f881c5868311fd3ab7e6e71"
 BRANCH = "master"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_compile() {
     :
diff --git a/meta-ti-extras/recipes-devtools/cuia/cuia_1.0.0.13.bb b/meta-ti-extras/recipes-devtools/cuia/cuia_1.0.0.13.bb
index 20548443..565bb5ce 100644
--- a/meta-ti-extras/recipes-devtools/cuia/cuia_1.0.0.13.bb
+++ b/meta-ti-extras/recipes-devtools/cuia/cuia_1.0.0.13.bb
@@ -11,7 +11,7 @@ SRC_URI[cuia.sha256sum] = "f16d138a9146fdc7d52cba77bd30596da65835f6ffe4092baf2b3
 
 S = "${UNPACKDIR}/cuia_${CUIA_PV}${CUIA_PVExtra}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_compile () {
 	cd ${S}
diff --git a/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc b/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc
index e8eb9750..b3217b47 100644
--- a/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc
+++ b/meta-ti-extras/recipes-ti/bios/ti-sysbios.inc
@@ -26,5 +26,5 @@ FILES:${PN}-dev += "${SYSBIOS_INSTALL_DIR_RECIPE}"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN}-dev = "arch ldflags staticdev file-rdeps"
diff --git a/meta-ti-extras/recipes-ti/devtools/gcc-arm-baremetal_7-2018-q2-update.bb b/meta-ti-extras/recipes-ti/devtools/gcc-arm-baremetal_7-2018-q2-update.bb
index 11b5c226..756cddfe 100644
--- a/meta-ti-extras/recipes-ti/devtools/gcc-arm-baremetal_7-2018-q2-update.bb
+++ b/meta-ti-extras/recipes-ti/devtools/gcc-arm-baremetal_7-2018-q2-update.bb
@@ -24,6 +24,6 @@ do_install() {
 FILES:${PN} = "${GCC_ARM_NONE_TOOLCHAIN_RECIPE}/*"
 
 INSANE_SKIP:${PN} = "already-stripped libdir staticdev build-deps file-rdeps arch"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb b/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
index 1171cc0c..3a3c49bb 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cg-xml_2.61.00.bb
@@ -35,6 +35,6 @@ INSANE_SKIP:${PN} = "arch ldflags file-rdeps"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb b/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
index f1efb874..f9f029b6 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt-arm_18.12.5.bb
@@ -37,7 +37,7 @@ FILES:${PN} += "${M4_TOOLCHAIN_INSTALL_DIR_RECIPE}"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 INSANE_SKIP:${PN} += "arch staticdev file-rdeps"
 
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb b/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
index b135cd1e..67d78f75 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt-pru_2.3.3.bb
@@ -45,7 +45,7 @@ FILES:${PN}-dbg = "${TI_CGT_PRU_INSTALL_DIR_RECIPE}/bin/.debug \
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 INSANE_SKIP:${PN} += "arch staticdev already-stripped file-rdeps"
 
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb b/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
index 5979f046..a5c1e047 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-cgt7x_1.2.0.bb
@@ -44,6 +44,6 @@ INSANE_SKIP:${PN} += "arch staticdev textrel"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb b/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
index 08015dc9..6ca6912f 100644
--- a/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
+++ b/meta-ti-extras/recipes-ti/devtools/ti-xdctools_3.55.02.22.bb
@@ -20,7 +20,7 @@ BBCLASSEXTEND = "native nativesdk"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN}-dev = "libdir dev-elf arch file-rdeps"
 
 # Prevent internal libs from getting picked up
diff --git a/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc b/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc
index a58e37b8..7d20703a 100644
--- a/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc
+++ b/meta-ti-extras/recipes-ti/imglib/imglib-c66x.inc
@@ -29,7 +29,7 @@ FILES:${PN}-dev += "${IMGLIB_C66_INSTALL_DIR_RECIPE}"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 RDEPENDS:${PN}-dev += "perl"
 INSANE_SKIP:${PN}-dev = "arch"
diff --git a/meta-ti-extras/recipes-ti/jailhouse/jailhouse-inmate.bb b/meta-ti-extras/recipes-ti/jailhouse/jailhouse-inmate.bb
index c6b3b85b..33ed3ddd 100644
--- a/meta-ti-extras/recipes-ti/jailhouse/jailhouse-inmate.bb
+++ b/meta-ti-extras/recipes-ti/jailhouse/jailhouse-inmate.bb
@@ -1,7 +1,7 @@
 require ti-jailhouse.inc
 
 # Inmate binaries are bare-metal; no debug package needed
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 do_install() {
 
diff --git a/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc b/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc
index a10c6f20..308c0ccd 100644
--- a/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc
+++ b/meta-ti-extras/recipes-ti/vlib/vlib-c66x.inc
@@ -28,5 +28,5 @@ FILES:${PN}-dev += "${VLIB_C66_INSTALL_DIR_RECIPE}"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN}-dev = "arch"
diff --git a/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc b/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc
index 632caf76..18bd9120 100644
--- a/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc
+++ b/meta-ti-extras/recipes-ti/xdais/ti-xdais.inc
@@ -18,7 +18,7 @@ do_install() {
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = True
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN}-dev = "arch"
 
 ALLOW_EMPTY:${PN} = "1"
-- 
2.43.0

