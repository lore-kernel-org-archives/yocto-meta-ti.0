Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2108.1797539939276344910
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 12:38:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=NCUDtUwY;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=pBeNFXmr;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHKW2Hb3480156;
	Thu, 17 Dec 2026 14:38:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=NQcP5kQi/soU5
	rlYnfLJg3KacUqPUorh9BfE1Z1PFeo=; b=NCUDtUwYy4oP4EfBSB+T4GkIuFKCN
	sLqLf2jHcEGjY5Dj65cKvRWPblptCmFajtuX0OvAG4D+CDMzAkNlXyks5TXfMAv5
	HRS6rKZanpvIjNWelD9X97tu1N2B9x75PAbE/AOq8gxwngdoJw+QnQr/N7uVqsjI
	C+x84cZne/ercrgjfB2g0ygpGYwTHJ3d1wJYDgxUxpx4f4vS/g+AUlXy4vtpouXE
	RnDTSh9GyHVbbeDMUjqLDo+X/jqukCw+uiPhFh9CkME7Bz/NDL0c7kOYwGLO8qgN
	pNHyhQLeYvm1VGeihL9QxPMcBR1/Hw+WvYb5Ye3Y3Zt86qCsG4ccyozYg==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jmpuw0148-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 14:38:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pK4EOLFRfR9hauhAYrH2fSEj0s0dBrv1vh1JoAx9EPmB53E6fLQTr8xK4WYqPcWgbZTkyzotrQjmAn/Z67LGME65VPdGR4QGGjqCxMUfrDFu4Hj96CunoTbcV3kyRuU1DWmJdVwL4OJmGp3qkfLn3E/9CsT/zBEVm3TIXN7XVmKVbHsiD1KZTey0jLu9J1frMqKeProT5HgooD8efu6+VfJqGTr/eAwJ5zW1mtBZ84RzLPnXW0uhN4y0tG+Z1Ul6nfQUhUladt/NlBdv/PqNogB/ZFYUXEk2Np+4ZSlq45qnMML7nKa5gSHcxOWrYfv9ER8g120lHeDm813LKMoUYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NQcP5kQi/soU5rlYnfLJg3KacUqPUorh9BfE1Z1PFeo=;
 b=HmjasNbIIToG7VjN2h9zvdqlb2YJGXERQAiEOD1LIfSMKUfYYDpGFcgAfTMIFzYQoli2oUvFh9e7k1t1r6RPtLeWTdfdXHXZ3BU7e53ytplurhFkmJ6yG47//LrIOmYralsFOtvJomCQR3Sjkv6m81Ho/i54TeypN7l4FQoomLEl7UT35kVgeG4VpxK+HpRgdy7d1R/CcC2FWRhuhA724mKg2WjnGkMF6JGKTTy4/TZ/1Yco0Vy/EXai01c5C+7PUfo2iIkA7kD/FQLhTAel8arQyw0aI4q8dvk8RdFNpIVfpzDzcIuN3mmOyyen55PSJ1vP8gYDPNE7Bjp9Q8n7BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NQcP5kQi/soU5rlYnfLJg3KacUqPUorh9BfE1Z1PFeo=;
 b=pBeNFXmrrkzitnHogUGfByXIvQ/4rRjhJ310TtLiV0MMN30rCE8XqJY0jTcjFcGUuSF520rcBfa79vkADKS0l1kSDDYe3cUFOCzuTPOoVmOgEn5R1B/eTQElcOQcpDxAp1Nj00jtz29WJ+lG5CFyagaAVPcDrL/QeYc362YBm1M=
Received: from DS2PEPF00004556.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::510) by SABPR10MB997941.namprd10.prod.outlook.com
 (2603:10b6:806:50d::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:38:56 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::218) by DS2PEPF00004556.outlook.office365.com
 (2603:10b6:f:fc00::510) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 17
 Dec 2026 20:38:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:38:55 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:38:29 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:38:28 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 14:38:28 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHKcSbw2188796;
	Thu, 17 Dec 2026 14:38:28 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xeIFA-00000001D88-2Llo;
	Thu, 17 Dec 2026 14:38:28 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] ltp-ddt: Remove zip-native and unzip dependencies
Date: Thu, 17 Dec 2026 14:38:28 -0600
Message-ID: <20261217203828.288793-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|SABPR10MB997941:EE_
X-MS-Office365-Filtering-Correlation-Id: fe94bcdc-6485-4f51-8a0f-08df5c7dc4c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|261026140227099003|10067099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261021121427099003|6133799003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: MiaSORkfyYW2sVKb/fqAua8CLqiOBfMSGl+8g2mqNsqP8HcqfXngEUZoOjNiwaot3K6Db3Koe1mgKBZfTCpE9xFOpRlsugnv9NJzlsXgmRqPaULAp2zBC9TYvGGJiQhCWL7oGmGMv2f4sMqz3EcsIl0VP4s+ARCIE78wJ4JOgIGgf1fDLJkqkLRXFWXcUOYUafeVcoh7bUCtQDF0Je2rarIhFyCtqksEYeZdWOLHBVWSMbaqVPPk7YCuB4lPEIRdhU/i7iKGECTDhKKwSorwkLAP8WAqsFZTz49TU1NPADtQdFx6CcnUojzHGm7jIs6Q7X/Tx9ytnlyOw5LANqoNshwx4ErxUsMD089ibY9skqtFRX/ggmO8mBcEzHfE84+D9r9jbv387NCBr0iqlDoglsg2N4UHsaAsSYuf1AeZqotJ+w6USvbqeu0H6eoV+0Ivu8gUqJiOM14Q4ATQW0W4MCjcuQkof3UxaCuvUn84dkROyK5R/BNLh8H0M2LP5HjW5KZDej7mz57SD0l1hLFYCr808KyCpTFrKQCtWz9LKk82gRH0c5+43eT1nCm9Q63PXyMEIZJXtjhKz/S9fG3w6lZZ8OgKPFXaILQgGG4J1nKVeD/G4fZnR2vkh3jbqbWvPn1F+QVu4jjIny6Aq0TlU73HTnQovd4TuEYpyo3OE14=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(261026140227099003)(10067099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021121427099003)(6133799003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HYJ8hJF01FbYWo0HWAXVI9TwUXlW1AztjP5HQWMvDhbyXFLpvl6qOYz9u0rYRqQWxLQgx4jmm7AUoEI/jvX11WFBX4igIl8QRaYw7uYuSnW2ic9+0SktoCDsstAN2bRNyZevMDk1WSElTyEGuEnZe/O8nkDWlyyCkT9PK6FLu7alZl466N/McuBwPuo50HXJRSHSoSQVqEPdYiDMmpBLeBTCVMfGRcJO93c9pVQCYzvBLk8F9WXwwqT9+FxHKhHwzyM9JywEKj0RSVi0jEtMrAa3jO3g1RseO1anoroP/Lc0JTJNr7/m6293A4uhjRinf0ceOBZyWZ8H1BJJ7Y06fZbsnVvGw2Q8H8Djeyo4xAY9TS/H7aJS1ZPRgFxhY01Z6msyNOHA2ODLywqrdokTMHajGVeIEShJWbW+oXQIGr/rAwSG7oG80P6wjEmJ9CRu
X-Exchange-RoutingPolicyChecked: NgYRpjnV+LwEsjsubRfYuLN5Dx/24u3I5D7DN9Rjvfwln/Hn4ShjVjRMXFsVupbPIRVQr1PXNYdkHOTJA3e52ZKUeNroYJDbpsxWGFge7ppXIX0PpRnDlSgMYfMiEZHQABgywoIzCSHP5BRQRDyaT0yf3HV0NG1tdZj/p2U7nS5UDL6ZBYGSElKn0QG/lvCGN6VriwphZ+M00I/JTG0MQztjGK/XOJ+hQiZfiJxvtpXAboQB3WtJ2Plgy3PjzyjwiMNpzbBqY3WEjJMpCtvi/ZORXB9zBbrYJy7AhjLjuY1qOjq4JZS2sS7Pv0l9ZIsgpdIZIX4l6IiJ4g9Z6OENPg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:38:55.0448
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe94bcdc-6485-4f51-8a0f-08df5c7dc4c0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR10MB997941
X-Authority-Analysis: v=2.4 cv=XeccX455 c=1 sm=1 tr=0 ts=6b244862 cx=c_pps
 a=JJOFz727VvkGy7wKLfv01w==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8
 a=bKeHOcp5zEbx2488cOgA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: BIbPSoE0mGXZ92gALrH8jfSYdddahKF3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXzHlvI1rhWBQL
 Wt+2AII9Hik5dAxkOXWc22mxtaLp2UU+HckkezwLPwWIrz6kotBy82LPhs2b+NHRa7khRxGDDnX
 Z0nuT5tW7DAOA2Jftjc9HaKdGe6Ktak=
X-Proofpoint-GUID: BIbPSoE0mGXZ92gALrH8jfSYdddahKF3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX8ES3WP3UW7Yi
 NrrbGXM/agiTqHYawkj8L/N9UnuBWJH3laS4s6H3jxDtzrPY6/qvc5pHOaZP1aSqMU0HCcjuGFF
 Jw4ZBSBhEfRoGoKNG05knnxaFHPpscFsX3buuH60qCn/BFd9mXUkY2PnxHv7EohsxV4c6VNKfSW
 QMBD99zR5/ayn0am7SOVSMu86+4bhUsrhtzS8fV+y5NfPBGZEhKprBTln40U9J5b9ZBK7Es/FgQ
 cBZvWEJCrrvyh7zYSeOapKZH+ZCs7KQOUqfc1XPEuZrsuLkg3AKSnI1QSzDdEKRefHxzX5Yj6hb
 8UGbwjJj/TgwY/5PkCldTHqbUzfcZ084nC4d2XTJYLJa58ILPb6sQJJILl8SzSnZ42ugM3AjsHJ
 CJAg/AE9ltXVRZhJP5GUGfmVYi59EIZRf2iPduEHHww/0MwlmqWtSip+6OtHsL/4fBQfNlk9c+5
 FQvrEuebUvVvL9+N0bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0
 impostorscore=0 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 20:39:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20655
Content-Type: text/plain; charset="utf-8"

Two recent changes ([1] and [2]) in oe-core have removed the
dependencies from ltp.  So we casn safely remove these from our copy of
the ltp recipe.

[1] https://git.openembedded.org/openembedded-core/commit/?id=eb84310802a3f35c84238c70fa3457585dae6b42
[2] https://git.openembedded.org/openembedded-core/commit/?id=a67804614299331fa1fa9ed2f180d09e3a9b583e

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-test/recipes-devtools/ltp-ddt/ltp_20260130.inc | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta-ti-test/recipes-devtools/ltp-ddt/ltp_20260130.inc b/meta-ti-test/recipes-devtools/ltp-ddt/ltp_20260130.inc
index 5d71837c..8a61647d 100644
--- a/meta-ti-test/recipes-devtools/ltp-ddt/ltp_20260130.inc
+++ b/meta-ti-test/recipes-devtools/ltp-ddt/ltp_20260130.inc
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "\
     file://testcases/network/can/filter-tests/COPYING;md5=5b155ea7d7f86eae8e8832955d8b70bc \
 "
 
-DEPENDS = "attr libaio libcap acl openssl zip-native"
+DEPENDS = "attr libaio libcap acl openssl"
 DEPENDS:append:libc-musl = " fts "
 EXTRA_OEMAKE:append:libc-musl = " LIBC=musl "
 EXTRA_OECONF:append:libc-musl = " LIBS=-lfts "
@@ -116,7 +116,6 @@ RDEPENDS:${PN} = "\
     python3-kirk \
     procps \
     quota \
-    unzip \
     util-linux \
     which \
     tar \
-- 
2.43.0

