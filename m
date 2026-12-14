Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.66631.1797212459265855834
 for <meta-ti@lists.yoctoproject.org>;
 Sun, 13 Dec 2026 17:40:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=W1rDmFK5;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=r6LJujx+;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BE00M8d999575;
	Sun, 13 Dec 2026 19:40:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=u7siGuAQdq1ftTNdT1RSLSIzeCFM1DrNxjfp2N0t4
	ow=; b=W1rDmFK5mJ7fOuntQCPApMlZm20M4sOGiQ28JbNj2/+nj7NfI6nD72yv1
	zOxNnXqenZ7Mepzae2j8xdsR2hDfaqik7ikioqFPGRMh6m82AZeXUqBNM2ZyXqyQ
	a5jqtJ22UyClFSPH20ThDuQgWRbTIOq9JFFX9TRf4oTLZkWNcr1YDpGUZF0vozTj
	jrKpEd5rhdqiIyQqGThigCwI6jigL4enAHmMDke+PH874OZ5lfgC/DnShnjxzfDi
	/Ww67YJx6H+LEwGst1GMftsqpjK5IEqUohPX4uR+rp23rw1TNyaC5rvrORojwNH3
	56KC0RQPZTvfXXFUB7iZMe/wYNlBQ==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013007.outbound.protection.outlook.com [40.93.196.7])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jhr5t2ftw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 19:40:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OfKztLnBBbd8hAeNYfvKKuwvDUednBJutuBzdn/q655uBqIUGUFyniob0xL4hE1qQZbsOpDxj8oj04GuQJGT6SB3nULc1uxC7NIKPrkqx4rFWNh1OcoEIi+2aRHc3ttp0HEDFrMjuIQuGi8VlrvEPWcsB+vr8j0xdwRhCHcOCRTYAZsUdoMxEBQja508WrtZ6rfYcFcZyXNgxc5YLNZZyFv8Frz5KXp4BM8XmNZMCQAjPhznADWCJiOSZDQekvNAMu2A9Rng7Lz7iEsOaIOmRb0+e6ZSIv6bsqRWo5r282E33fKeltKdz6hlBs0fYOXihZS3oB2M8si/QbyctWJ1iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u7siGuAQdq1ftTNdT1RSLSIzeCFM1DrNxjfp2N0t4ow=;
 b=eKmeOseusseDO5DmMvHXn0XGhFQ7OnaF94a8/OSG5fqQbUfo+X52PETgcVHRWwTc4Qc0Mb55znCS34S+2P8U1f+RavDtxnaM3HbrXjmbZphUwYVDjpWA9YzlOFmZN4UXFpDr8fOTws1IkjVC9i81jexRm3QNkP2tDydIVTxY+QL+3PyFBrA+f+lORRKB+TUyNsmNb1Xpbz/Bj5+Ys6F5staJ1GyQ+zQ9KqwfCNtQhTVXyDkXF6pZ4pBTIvZI+A06St88Oq970lK5Mue4gYLcW7OqQUyBvxchphYnfv96vMyFUWh5GaQRku5+G4vkuNyyXQeRQOapAib0c3PO54IkgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u7siGuAQdq1ftTNdT1RSLSIzeCFM1DrNxjfp2N0t4ow=;
 b=r6LJujx+kzG97XP/oA8ZYw8ozIIYSIFQZfMxGX1eiQo25toL9j1/e9cC4Gx1RYSb0Scwbh0LmlITt/lj9jB0tDw/dDaG2S5QlP+55muDvGz+rxinyEUehFCq2TZb9mRs6dlmGhIPc/msLu6Kas/rWRMW0xdWJuFzsoUCl1N8uahniUwFoWVahYN7mqz6/crDoYbkN7hE5qTJFl60rnbWBgVuEj2jMf+wfD55l2CKJFLSTZ7cKMB4UQpJAQF5CVUOgAgnb3Vsmp5Bsijs4AstLSxW/DexjFYODBj5d3RRqfWO1bs1UIgM7wh6KRqzaqcWzscDRkyvIw3uK+C5GaMvFQ==
Received: from BN9PR03CA0477.namprd03.prod.outlook.com (2603:10b6:408:139::32)
 by IA4PR10MB8493.namprd10.prod.outlook.com (2603:10b6:208:55e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 01:40:56 +0000
Received: from BL6PEPF0006C3DE.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::41) by BN9PR03CA0477.outlook.office365.com
 (2603:10b6:408:139::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 01:40:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BL6PEPF0006C3DE.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 01:40:55 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 13 Dec
 2026 19:40:35 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 13 Dec
 2026 19:40:35 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 13 Dec 2026 19:40:35 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BE1eYpY3522244;
	Sun, 13 Dec 2026 19:40:34 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 3BCBC9ADAD; Sun, 13 Dec 2026 19:40:34 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: LCPD Automation Script <lcpdbld@list.ti.com>
CC: Ryan Eatmon <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][wrynose][PATCH] CI/CD Auto-Merger: cicd.wrynose.202612131800
Date: Sun, 13 Dec 2026 19:40:34 -0600
Message-ID: <20261214014034.262258-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261214013825.2892060-1-lcpdbld@list.ti.com>
References: <20261214013825.2892060-1-lcpdbld@list.ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DE:EE_|IA4PR10MB8493:EE_
X-MS-Office365-Filtering-Correlation-Id: 96f4dc1e-2d3b-4e5c-3b87-08df59834bfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: PiDmh/T1WsrMiZGWQNzfjnSyotYeOy2hZmgDk3PLPC3/mhe0BJ/VeZNzk8OH5o/8P1S4Ysk0KJeWEiFA4k25dOv/soG7LSLzScRX2pi090RSSqgHG8BK2ACr75lpr3lEP6D11VsBs+sD9xk29HVoQYOd4TalgRka91wsAf/WmogmweBnQN+d24XXIYDWwrrJ8XARLHnHBjrRt4254hGln90jYV5cu9t6GZMJYXZEeElyV4X0opOIzqpvOx07tsGjMmYOj+L1FRjFj/KM9OiaUKEm6XnkeMPxrF/UnIlp18CtsCfrsaNNr91eMp15NOmPQmR17CoDgH2mksxkViAGSrr9HYJoJopHjRcA1qE2i6N+6JlHg3IcR4W9qRrNZBkiHjeNr3W0IOYlu0Jlq/qN+oz9T9H0p4mui3Xx8ZykLDP1Cr6c/yjzmPb1poVVX1oL7Z/VuzMwvP32Nq2EcHv4URIpOTFusK5GeDtr2KxI89yl3dV/b349qhfIadqHcdcpJ6rpPKcqbJBBxHLUq6pQcJ7aWIV9on0frwmV0esvsRvMCLjjqHXIAZkBqGljex9hk1d5PBdDuh8yONhcTcZVYr0mQGTBu8r++JkC+c9CsdTE1usnBFVK2KE18xOjPLLQTERwHeLlekA0sYtT5BSjmsoztjXvEER2KMCkUU/d/ceG2qrqGaMrGVbXx/MyI0m0BByafRvG1pDnCuL4Kg12Ag==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tpVDYHWtdp7CnoUpUbad3hSKLLOb97R4txO2MaUoeG4YqgJk2NmtRb2VfFHxEGzcFv85y7hjS0wNdnCCs1ASafs8DSbkFlnNoXJq3ptvXwAcsT3Q+OeTwdbpC8huYiWyUIj+MpT8UjmELprfCBCKsvPTkDv0cTKevCAKrf6Q1JmA6QFdGYdm4OGfFyL8pnLX6AR/o1hPCzMTrl/gdwkm0b2RM7elgYMNv5j+yFLbny8mPhyq6SRaMgFiauuromXqBWzxu0rRTq7RbBFvb+ombj0U2Mjkt1Uqc5EcfQIRlovXnyuvmTK/naceSgvkheyAAnA6MJyekHnkC4TefXkwoqWK1Gy2Y2Kr9HVwzr+y2DeQqc0+J8V4ZDsY//FwkABX0sp8xb9wlueuqXp6HP6fplqps/oOuogfsquLQGL232jcW1GMuj0I7A2haCoGleoL
X-Exchange-RoutingPolicyChecked: eMOENCbpT7OiTdGlbhhkuhrzSGxAa4r3KUMIXrESu95vBx5jS1gz1IJ7NM/MsXFU2kb/DYVAetCKRAVjYswMMi24VmEOe2qJ8gbimnzmLs1Xm+Krh+mT5553Ye3dwegF7zst7j/49U0cngCmkpnSL6GNOoyXLXn+UHO7KtPit6aw/HXeGNSbBlTZWwGdkZXKmCXB+8/hgfWlNqETe/UlCZOvcCVgaCHZvBb+9fDIP2W0h9O3GifDnBVlx/R/De7AhtWy98nZQCYtBArshNbo3MA4FJgJuzt9UuIubGxITJtosxUzAWQb2X1ya5WGf2t7Rd6HMhvK9RXFGRQkeZD4PQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:40:55.8972
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96f4dc1e-2d3b-4e5c-3b87-08df59834bfb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8493
X-Proofpoint-ORIG-GUID: -jjq-CGP6ye2kbbvUgy3ihU8BEylnJ3K
X-Authority-Analysis: v=2.4 cv=U9kHnuru c=1 sm=1 tr=0 ts=6b1f492a cx=c_pps
 a=B1kIKGfTVomdQYahC0fm5g==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=xYtTvUCFlOU6ayhkbI0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAwNiBTYWx0ZWRfXySrIx4JEAfsB
 X+Sf1Rg6TFtdFs1MY/skllrAp2KQ4o7327BQ5rrCHD4nNz+bzdI/liRX7wOKGUCGo8PNF3HYqCf
 ly5WQlJtcPmKS3fJ1a12XpNWZSWHDQDfWnv3JWr4aYz5L1mByzZIhUIRVGR1bWrPjIA3Kbp8yhG
 RBs7U/3dcYXMpT55gSKAwjEFdBIOfMbBg2EdFQ5H3vNf2cxQLDljIqPBpzeAVkux/0QZKB43QXS
 +g9pqV4aItI9ioWCwxpgYhbBEBAN5gQYJCIxHno8jfMYFnZOlCVStPOozekzmEG5ZAJyVwRA5s3
 +iQxXUjAYBz5PWzGXQkzmnFQ9WoN3AMUpr0vFKAJ5RcZpv9RuB35uHux4Ljj0h/bQtZvAPsK5Zb
 snHzrrekzHUvbk851R+KQOzBpbuIuVtKUQ0lH2tuIAHf+56NyZQvsLaSn9HWdNRRmbiiABHWdXe
 CNi3sG8TzaiU8zlA/fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAwNiBTYWx0ZWRfXxYPhK91Ljg6J
 DwgizphaQ8bw4tbEAIXTaRm8XRkL7MpAiGqHANZyH54ldMkruCLUtat3mpncQYSjhdk9kERGfW1
 ulPJbelI3jHjYun/oy7I+2BP3xBSai8=
X-Proofpoint-GUID: -jjq-CGP6ye2kbbvUgy3ihU8BEylnJ3K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-13_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140006
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Mon, 14 Dec 2026 01:41:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20627
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261214013825.2892060-1-lcpdbld

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
All patches passed



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH] CI/CD Auto-Merger: cicd.wrynose.202612131800
- Submitter: From: LCPD Automation Script <lcpdbld@list.ti.com>
- Date: Date: Sun, 13 Dec 2026 19:38:25 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 74f29e7b538c2bd0efd6fe79e8156af3c636cdd4

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: am62xxsip-evm: Fix default uboot config
- Commit SHA: db64208573c88e24f54951ffadb3c521b961088f

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
wrynose
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
wrynose - PASS
=====================
All checks passed



