Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17404.1797010506426286072
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 09:35:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=V/HUXwYI;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=pREfimL6;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: rs@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGu5uR2994742;
	Fri, 11 Dec 2026 11:35:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=7TltcR1hAw+E4
	z/dqXhyI6wN69kT1ND9XZF3lO5a/kY=; b=V/HUXwYIglc43/AKamKZgNE6/m1Dc
	eQFy1VczzetRd0DgY2gAf/U08me7flRXhcT1aMRZ+f6NXf+iCecgNhfK4YPzB73H
	yQAjmYO69FsV3lunn5BVxGAAxxpRKd0VuQ7XoOxsBFq5NN5AhTBephzhxbk91tDK
	R/Krlv4CDdQyvVvwM7WcdBxSvBHonNNkcaMERV93TMafG83yXk8r6OFUcwHVhsKF
	q+I7prz0w89gEosqMT9xJeTYOUsehR/6WM4RZk5TEHYWW3VM/cVCkr5xvjZ23T3U
	x7ZhCE2b8yD9bTotAcVX0YJHiavAfEOGyk0hbsigvJdDux3rCXnkcDBzw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013038.outbound.protection.outlook.com [40.93.201.38])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jgea32gny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:35:03 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D/ZK13rox8FBjGHb+H1OiL3RTYR6J36yzncQWuNc2vNhpYc6c9nPwtkkuE9WapM0pQcxGUtpKze8/DCHVgDZnKC99F53qLSFkqomY6TNStr1RcwdeuTgK6+39HArUIGb/faZ88XFj8wohrKwMmOieUd9pMbwVYVldyBz2/5T8Hywfd10d2KYSfYdsQsqyMpTQh/aVktX5tv1xpULUv0EPmbrnJksBRrw4mbDmZeobrEmFS+mEKPSb1IUTTC4U1wD5kIuU1REZFIsc3wUl+9UIrclVE1f0mQoSE9hjvfwP4PUb/PqdVzwJf4xZThyQr4zJbwDCt/FOvVYdGYy2T2AuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7TltcR1hAw+E4z/dqXhyI6wN69kT1ND9XZF3lO5a/kY=;
 b=gLcwyBKSppVrTyRWlu9LKLS16WT3dmpA4jq95v4ZcWzyMjQPHoBHh4klcAalVzfmuljviGq+mNhiJboDdaKnhHQdqjh3XPejuUmHl74PXhh3/hRMgNcB39mEbF4QthGq6MbjUOCAbDPcRqcP4CMZ5x2K0jj6GhPLlvHHk8c/0GuLG7IXtnoHoO15EW7tbFg5gxf9IGWpsegMvHKE+yqKNekWj8MWqd4oO4ekYjgEE1Um9QcQ0U9OZdba/N2KlQpKIb07QHXbbgumXlNwzOe0Bx//s0aNXQAvIvA/ZqjgyCVG9BaCK+mfSz3lxBuMR68hj56JQZHH7GzHGf+asKqxJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7TltcR1hAw+E4z/dqXhyI6wN69kT1ND9XZF3lO5a/kY=;
 b=pREfimL6OuTQzCT79QpfAAxDzsMdg7SRNN0RBozdrhkvy0U2kR7kfmCcRdYshr25PWkwtvruRWdkCZ9CJe6CmxIp0FH5zkc5DMpQhGSo4fpJImAaYaMjtEE2ZMZczrOsNtY/P+//LpF1ph2SF9jzrusez58wFvK796F149BWxL4=
Received: from CH0PR03CA0067.namprd03.prod.outlook.com (2603:10b6:610:cc::12)
 by MW5PR10MB5692.namprd10.prod.outlook.com (2603:10b6:303:1a3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 17:34:59 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:cc:cafe::64) by CH0PR03CA0067.outlook.office365.com
 (2603:10b6:610:cc::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 17:34:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 17:34:58 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 11:34:30 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 11:34:30 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 11:34:30 -0600
Received: from rs-desk.dhcp.ti.com (rs-desk.dhcp.ti.com [128.247.75.60])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBHYUQS3640575;
	Fri, 11 Dec 2026 11:34:30 -0600
From: <rs@ti.com>
To: <reatmon@ti.com>, <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware sync for gl
Date: Fri, 11 Dec 2026 11:30:31 -0600
Message-ID: <20261211173030.3752995-2-rs@ti.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|MW5PR10MB5692:EE_
X-MS-Office365-Filtering-Correlation-Id: c91c8b75-4314-48e6-da12-08df57ad1400
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|261028144727099003|261009223027099003|261022115727099003|261026140227099003|10067099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261021123027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: BvLnL+DI+v7Lwn9RF1uFnja3H40GRwE00cjWR0GHHoCYeDzs1KaP1tSxAOoh1o1CPt20D5Rjkv9emlPHKLAm3jpLUDC8W34WWde5w7OkdAv98tIjGHGvAxXaiJjf/tD9wxVk+hJgYQBiOEjzD+EJ71+Idvr5Wkkz3qIbFpimJtO4L8R9HFeSbGQ2B/qj9qxtZPYwxNokRF9db0CdoqfAvN4ec1hBHPDu6ORmEloHemV1dE8mVwz7odzKTPvuWXMXA00RYVFMTwvWgMwxlQZe35HXUTwE89YAriB4xbLC5McLj9DWejCnqEE2c4vvEZLjrc1viUs37bDxzmvQdIChxZ+FPxYDuXYDHguRzX5aQzCJE2OOIhnFThCHDJ7rQsy9zuRR97msFTZocAAbLsxPC5dLrYpRXxG5aeW2Mj9tdcU/AT6xkU2Ab81rAVUZhljmoRNKCD5Gn3AMfm8zR+WGdgwoahhY4iknUczlPTMCe/UiKqwVlNcsrcqsHfspBmmg1kqfgqdRKCLLfLHD+22YZv1RH3eQ/fCO0RthykASWRJWAD3o0Gh/FmXV1UpN/aNjigKFuhS5D/4oyqzNCE2x3PyEWEjD8BnIPWZdxOwj5bAdKle7fWN5fjW4G+xz0KevdsR8RGCsc6uSTVshlztzpNqPVfldaUNxxyHqtMUFuYr9bZK+u52GaVqtaI8nh/0g
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(261028144727099003)(261009223027099003)(261022115727099003)(261026140227099003)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LcqTnNC/KR2cfexFx306HHJcqjzdMqTDMCEPCwbKQ0ZvsQg92pz2iLEYzMQmvC6nHyY2AKXm1CmiwT5i2dI533ewjIzjpQrJRyHi50eOcPIXn+Wh4LpYfBqlI4A0BPzOnxrSD9yTOsmYIkosDE42dVYY9pgLwPxknKpVERnkCkD/B6RiD8sOEPxbG1OiuUVUhJ9A+2QNo85T2TdT5/MTjxhW5zXWD+Pgs9fOVgEKnGArfuqMAFgIfERyT9LxWy2AxEvMm4lklxxDwrHTtD10GMzysCEsBZyg7JWWh+p3JcL81I2whf9giA9Vaj1+8WdBb+Kk4lkiAt+qDNPlO/DquImNQ998ioCUUTw3XrBgSMBMEaADc5ryVEkwRxkNskz5HD0qU97udJRiaVUhNGRNZ2YeES3n3ieCE3dPLPrabyVw6sAct8OiDB2v3pP//rw4
X-Exchange-RoutingPolicyChecked: GBI/rC5XSmNb3Gq5YYOKY8T0GqwMCiE2p6jJcw1L+eamTAJ6UAMqPGY8fZCuSX1aQdkSSClPxEDNb1l5r13EB44txN0dp+u0U+1M3PIS1JhyAv7eVpnqi6dXrSreUDozTj+Y91CHYioWPpNmt3mvqsBeWlU1pfN0vUMwA6+aYk21AYyLfKoJpFx9LajxxMS/SH5nDXZweb516b8TBRS/GvzazCz58rRZAUDb3nkBDH0FEfLdWP782KksruUWve3SSt2e+mYhbZ7CnFiNd84eke80T7sPVQbXl7kS7MAnURXusmFB3Ry8jSTDbipxHG8S311Luvzt8yhRMDlSWs/cmA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:34:58.5579
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c91c8b75-4314-48e6-da12-08df57ad1400
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5692
X-Proofpoint-ORIG-GUID: YMYcNmvtx1evGsf9J9ahVK6yjrpfMpnq
X-Authority-Analysis: v=2.4 cv=eLSGH3p1 c=1 sm=1 tr=0 ts=6b1c3447 cx=c_pps
 a=n9MmWVbgKLYxIbvHr99TLw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=_D_mX3Lsb-y6rXdqQ1wA:9
X-Proofpoint-GUID: YMYcNmvtx1evGsf9J9ahVK6yjrpfMpnq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/FhZy+Rgo+32
 2D1WxBntXtzoawB5WgrZUuENerCdvFdFq4l+/6w4Tuul/iDsfyAvnuxUqerUZC9TxiJS0XZ2uZJ
 p8hrz3gVidB+X1aQcKIUBB2T6kWolX/xF+0u5lZ68TSAm7WoRlYRIisNv90+Q3kVbCpaI2JEIWd
 oO45Pp5XR+GjnTaCYBSwA3li3cIzTqHeqd8oBBDHTw0C1hfKW8g56w6rOo3Gxqo4arDZDf/CIuQ
 POVd4InhRQzpTsufdGljxNj5bJAuE2wg1xfwyFpgiqp+o9BwJm8jL7P2OEVDIgig+/T7eaZOvcZ
 nCGUODWJhwz7LRtaKfpOz0pqdVxzGjF8x1+usT3Aq2PiOXEJOdtilhazA/h40Jyrww0OeGOeC4u
 sCsAjEtqoIA+XO8o9Nouoq57giuv1kAi/AtWVWqv3hwC00XU9sVoPg/HVIvIL89Qbboa/etMezq
 MO8x/vO3MLwF5j0LcEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8ukclOA0ySZY
 THAb0nWcLcYdshkf0YAYwwAJNCSVsHDGxOrqhqTfKH8c2Plp4YBmHcvQvsW06FlhtBkXRPzTJnU
 oru4dnG5Kb0nFI+2usRZyE7u+jeqY9w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 11 Dec 2026 17:35:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20622
Content-Type: text/plain; charset="utf-8"

From: Randolph Sapp <rs@ti.com>

Fix the spurious hardware recovery issue. This should be the last of the
known issues with this porting effort.

There are still pixel format negotiation issues with tilcdc and omapdrm,
but these seem to be applications failing to query and limit render
buffer formats based on display buffer formats. Performance problems
with Weston 15 are actually related to invalid vblank timing information
on these legacy display controllers.

This concludes my SGX work for this year. Unless I magically get more time.
Final results are a ~15% performance improvement (platform dependent) and a 1%
EGL conformance improvement. No known regressions at this time.

Signed-off-by: Randolph Sapp <rs@ti.com>
---
 .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
index 98ffc2cb61af..87e8fef27f43 100644
--- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
+++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
@@ -13,7 +13,7 @@ BRANCH = "${PV}/mesa/glibc-2.35"
 SRC_URI = " \
     git://git.ti.com/git/graphics/omap5-sgx-ddk-um-linux.git;protocol=https;branch=${BRANCH} \
 "
-SRCREV = "28394219309a381612c49d94d9cb1bd85fd23b10"
+SRCREV = "6bb4ff4941cb6e8c7d9efa2789cd409b3adc4c81"
 
 INITSCRIPT_NAME = "rc.pvr"
 INITSCRIPT_PARAMS = "defaults 8"
-- 
2.56.1

