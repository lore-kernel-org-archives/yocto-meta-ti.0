Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13550.1796832842015997236
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:14:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=qVO9DY+K;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=UZnJZgbO;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FfcN6786582;
	Wed, 9 Dec 2026 10:14:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=qVO9DY+Km1nWqniCJvp7EsdxQ0foBoe2iCpslPdvRoRzSIwuckU81N0Gb
	cLrZSVI2q/2yv4fNbfI9gjLtL9ZWC/hdbEJZmPFi5H4RmLoqyPXf9Tem+hrXsD8Q
	6QL1p8f4h1a8KQwcTXBTewjYUfYOR9fvBwpAhdopIfNr6HjvVGNdza8SpXOleYaS
	IwxZdgKL50fMzoF98PnOm2zRsibxpjbltZX/vznLCukkSzFgfJAAjnkhhUQWrCEp
	+IAyPDuljr8YU0TW+P9AJh7DW7dIE0a5qL6/kMkUqlCt9V+37RrrcCovqRfEVWov
	sTeWbFw6dMwssb+H5Q+d+Md7RldbA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010036.outbound.protection.outlook.com [52.101.193.36])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jeur7vrnt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YDKJa99GLXU+BEEUlXsLLBzJGSw4tQO8D1WpBbA9zPPF6af5i7NWAXXyNM9PZEjph/yZsWJmmjkVUhLUU/TTXDr1Mn7Ya9LI1jFYQ2XvdmUfXpxFoa58E+uDXHNpPOArKyoJc+EyV/thkTlQG88Po5WOoWCe8xtjcBKS6PSe8KAfKTAFLxPE5lLdsTRNg5KBOV9OQzLUXcJPSGNgqlblHhXqzbXa9rpJKzcLdG+W/cz0idG12zUYAf8Qs3rXf61rOov1wWzFQzKcHiF3UydFeiyBAeI/tgvWd9Ccg51WqLq1Lyi23QXGxTTlbswlaGKYR7Ey9oDWcDwoQCe06pIaCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=JAhoRrjGA3g4BS7k8huv95QQp1NUt9dhir0kMTjglyac7TvzpTqFvknBVHu8gl8XwW8u1Yauf1vkDBNdD5WrG1geB2Za7bKKht6vZ6upH0b+gDplxuVFgNCkER32+hoMkfVh44+YEpj6T9uCtRjyCqs67WVwYjGw8RguUSvU+VSIOiK1lae6VTA7xEYeUdhcplhl4HUA1OHz++0jnOg80lLQeKAZR18ZwFJCbliM97rL8yu/EFxaUbq2IJ4d4/8xiVZbpBCEoCzrzdDEstdOq9ZRd2TsLh9gnLxEAOKAKdqNmjZc2yl+vj892QQDtkR6AlaK7uBdY5s2tcSABJqwtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=UZnJZgbO0K9hHToeVYuxohVhyNDW446PsI5UYyHbY1AHioklrUzMPY2QGgx4ME/PbDCvsn5HG+NZ8OmpEg0LWaSBVYDLQeQNVMjFmcZebD91iN6mEOKK4gP5h6QjtI9cKBSz07G7ICFD7HOCVmQQ+sikq1X5vUKR/Z7l8jRgmLI=
Received: from BL0PR02CA0058.namprd02.prod.outlook.com (2603:10b6:207:3c::42)
 by DS0PR10MB7221.namprd10.prod.outlook.com (2603:10b6:8:f1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:13:49 +0000
Received: from BL4PEPF000003F2.namprd04.prod.outlook.com
 (2603:10b6:207:3c:cafe::a3) by BL0PR02CA0058.outlook.office365.com
 (2603:10b6:207:3c::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:13:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL4PEPF000003F2.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:13:48 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:13:13 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GDDJM2645629;
	Wed, 9 Dec 2026 10:13:13 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbKI5-0000000B00z-22Vw;
	Wed, 09 Dec 2026 10:13:13 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v4 2/5] u-boot-ti-staging: Add initial 2027.01 support
Date: Wed, 9 Dec 2026 10:13:10 -0600
Message-ID: <20261209161313.2621647-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161313.2621647-1-reatmon@ti.com>
References: <20261209161313.2621647-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F2:EE_|DS0PR10MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e937351-7741-47df-660c-08df560f6867
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|261021121427099003|261009223027099003|56012099006|261102123227099003|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: VK5sMX6qcsyR+G8npnIB4AGnkevqQfATud3xtQFAKw9ho7gvi7+dcwz2ThHZbcrFiAyPdnzFeuSbIFU3OpwJe/wCtH6tL0POn0MtgDsGo6EiZvbMlECF/XSrwCAPSNK0YBEzfNjFXtHDA9q5QDQZSTVYARgGy/jvhuuNETVLZt5TyktLmPvTlj6LlMCgiM8RZsx3JAiztfOeawjDm0z42y1c2G87v9uIyjL4dCwBz4gmJCg1+9Q5bLr95v9/rfgOM1Artxjt/DvbOirAw2CKKi+0W4NBKLX0dSqqXCiyLM9xai7VzmXh+eP9c26+BW3NhTuFWeKGSQrAnw+Q0ExGoElafwx2Ull4mIRusWrrkXqUGq1lEr7l7jOO51unU2JE9Tn1K4mvs+yGfy3luyPVwXa13SVNeE7j5hnle4hO0MX6hEiFNbT4gBbv5hoAYo0O3AliiiVDXhKhaF3YVocxSzd3yEM1uNpnxHx4HsepfAQV0gKYXOdnXWyJnxKeV0m6jrWRyISTfNshpdxBFMkO5HXL3YA+e7NcZT2BbPeG+VCbNDBellKNqtsMK6s4QQ0QefyXHdyzTpzWmuIQGNqWwImvMi0mOe092wymRZjk4wQztzdXDkh6oVtGRSOt3MrgT4fAI0R7gPWYQ2hgbic+MArGlDuZTP0yNIwRezbDweiKOwR/KA2j9OH0wFX5DUQMwiQVjArFbr9KBZBSH5fg7g==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(261021121427099003)(261009223027099003)(56012099006)(261102123227099003)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: thb2nmMAQmXERFI9QwdKkW97QvRDbztKL7w/jpMh86E+7gboWUuWpoYvm8FzZ5vFhqBYxXVuhyI+NrxvD1mjcFejJvgq/6FiXekWmFTtw3CB2OULV3zyvT6UtYHiWssSKC5jaSqDnUrWPzVYqJmMKTt19ahtTDnvqLrbHmpYyLmBCt0fikXLmqk7aVPX6p+RrFwPedx05bE/ZQXw/2DRtPgoxZNjmqx7kiXLPxk7mUoKgh0UnLUqtxiFxrGWSlJqgM+ia8+yiOPF64rOYHuA/42DHp7+vrm/i9UKjE5e5epKDJzHQbFz5orA8jlo+kOshmmQOks22926lzpE3OGZlUmkJXQcbqXq3LxLAhMvM+Ff+s11HQ9vqAyk4ZILw/x1q/vU6bf5zqvdm2LC29rdf0+/0ilv05+3Wysavt9hlMhN86hwt/s/9wnrjwqxsQf0
X-Exchange-RoutingPolicyChecked: RGdAH2RsYLLzWgnens5nYwNq56DBoMDpYJ5QKVD0H0l6O8f/sUDS0hyGB2B5SRiTjzdEnYi9rLvBXjJNjxPd0ShPVI+sFIHfzvEYdomIExUEO67PE4M2BCz0Fa47Kl93ZkSUa8A/Y0cEnwmz9EwNKRZrBSpa3ZUd4kozK617/06kFypaR6fLHqZ+cicjBGy0/aKR+L3AKxX2LcoZGK5y3UXGfXFCM+Dg9HMZqJHJUhpDJK1kEkVd//FoQLolJTgouzaxuL+PcV0ToP8gMeeSX02OS/LTXChrvg0MtEPzcDlfQtHh5X/UdlYoWvrd0AAjXUwggm/ImLEFn3dlnAHu4Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:13:48.5388
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e937351-7741-47df-660c-08df560f6867
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7221
X-Proofpoint-GUID: jzzfU64_nTzI8HbDADqYXTs7kf0W2Unm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX/Ejh5+Y/6b0n
 uPxe4rwAGCWWkMkI9GJ2jEuYK5aNc+9WzIsPQi7pSopUbu/imVwog01p/F45sckJiIQHQuVDf5s
 figkymMOjpgsKxtLhw2cjQ0m+TbVt28=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX9Q93s7FeJTK/
 2hf+B9ONb+XCXKJHFPIZLKchi3FHy9bh5KgXNvumyKdUMJOjIbutQU4keaLkJoESRtKz+PVU15p
 Ed/2E8l1glZ2HEYiwQZ9Ru4xFptMjZ8YX6a0ntTcx8ZpRoiUXYlE5+gckcpx2E/xzYh62uZu9sf
 +HLXG4VdYPZCUXv912rA5Yc+7DTl75BBN8g7qfyFWALp1CJfg+wibxTQjJ4Ha3RK5Jxgx+uVHgX
 I5+6RKXbm9JmYt/leGz1lE+UXTAN1jaa/+YuPl3s6FybEkiXU0Pp8b6gDIxSv4BGadwuxj7jJWj
 Maplu2mMw+mujkpa/cvlZHbH6cZ2Tbg1lZvtrDgx71wm9tfU+jRWwdo3zfLZNyTGEMizMDTGbnf
 jSlHIgHtEMunzyE9auQe0F61RTDg6h2IzHt/M+k1jgvMVO/77ImZWmIWg1KrX1t7Pr8g1nCgFNK
 7R+Pk4NMMwMPlAbIRgg==
X-Proofpoint-ORIG-GUID: jzzfU64_nTzI8HbDADqYXTs7kf0W2Unm
X-Authority-Analysis: v=2.4 cv=IesSymqa c=1 sm=1 tr=0 ts=6b197e48 cx=c_pps
 a=VaBts2rfnB/nCs5PY8NajA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:14:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20614
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 .../recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb      | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb

diff --git a/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
new file mode 100644
index 00000000..9b7d2eb6
--- /dev/null
+++ b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
@@ -0,0 +1,9 @@
+require u-boot-ti.inc
+
+DEFAULT_PREFERENCE = "-1"
+
+PR = "r0"
+
+BRANCH = "ti-u-boot-2027.01"
+
+SRCREV_uboot = "ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6"
-- 
2.43.0

