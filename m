Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20288.1796155610613941792
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:06:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=AK9QFilu;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=jXq7BXRc;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0ax0600200;
	Tue, 1 Dec 2026 14:06:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=AK9QFiluemmxFf5t78gLLl0UWVLT9vZrxiloLcA5OP7SqlAx5TGyKJOU8
	+roEMACjtr0UDwTuje7LBKmWtt4VKaLYB6EHTvJEJd7WHvJFx/rtdX71GM2xOtBM
	7nPgByoLT4SuH7dgcy429U47tbGtWHjLq+9X60Pd9QS/wC2zfvpYeWKkjuuF70To
	Yvwc6xZ3aq0jEsz69iIHgzD6t49s2pghtjMWoW/T1IQ6o7DAsyxlfJN20PrttnjZ
	K41GaSgndu5niAKza4K5WVmum5mg4zAkrAzkrQtFD9cnHWZGar7Xz1MSrd1BgOtS
	0HhrWqw6YF07OO0XgQnGZhqwKMxNQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfmb31w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:06:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RX9qJzVaJXzRg3nMGxpOzWN36bQjdFUcvUOGPsfSi8Az3pvTApAn8r4GvpBgpHHGmRw5dQaml49Y0176h8FWz08kypmJ5bh6GeVzQjt53pTUsFgToIxWk986XJwoIGiXDqXHO5/i9E+hwY3hcsRBfZtRagcd6dQYQtIGi5pKXH47XzG/C/7XRlLDxptqAZzYuzNJpQviu1i8vbffUuQzVrn1/R4s9hPt5l5ITh/plw4JD27zNeHKNhG4HxfQLt4nMXmQzraIO/20cuL8vXwP+tJ4Qu/M9bxVORAfxdfcvBbnGzEh2eKHc/SzRW5dc8KLf+WkV4FdP1CEC58pY/wnSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=cXIywUODM2BOerLBA31W9w2UppCyXLZRRqaynOXyH6jabdWRb2gvF8MLO3MmN++P2GxXR83w6k13Hs/dFPGiEPOYUdroqmsK+2dd+2Z0TSUPqsAku2oJM9e0UOnWDGFMP/+BWqHSyDJQiUZt//1eDCZYjaX1OhidFWZYKtCIP2oLugWLqv/m4+JkfS/V6N0MOoKtA3kgmC0ga5GluZYZ09EjTYxjWfx0xc+k3NpzXNCSH3lcg/2DVhnIKJFqedZv0WMuM0s1vPv0EV1zobzFRzVTsbDbESejw9s6wDpuez0UiuGuGGcvv3oBtzgI+ESPeQRLZzvvypdnKeJbrNRWSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=jXq7BXRc6/OjX1gxx+YJn4vrEKBGfANj2/MQbwkXhxoI4aw8R6/jouS9OqSZUYK/NKy4wvTY42ZAjo/STD8lYb058G4RZvaWAsPsAHiGYTqsas2vkAzkpVxt6BxJHc9oc1xTDt6Biwf29SyuIgOPjCVQgKx8iZp8BKaeHf8a+iM=
Received: from MN0P220CA0024.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:52e::18)
 by DM4PR10MB7525.namprd10.prod.outlook.com (2603:10b6:8:188::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:06:44 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:208:52e:cafe::36) by MN0P220CA0024.outlook.office365.com
 (2603:10b6:208:52e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:06:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:06:41 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:06:09 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K69Ej3120455;
	Tue, 1 Dec 2026 14:06:09 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYU77-00000002zmm-0QUC;
	Tue, 01 Dec 2026 14:06:09 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v3 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 14:06:07 -0600
Message-ID: <20261201200609.714145-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201200609.714145-1-reatmon@ti.com>
References: <20261201200609.714145-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|DM4PR10MB7525:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b066deb-f31c-4ca9-a14c-08df4fe69dde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Hx6SaeNT68fK7YdNFJu6/BueqTNkGFpXie0EFamlCtwRHCz3znrHJGD8Q7Ypl57TI3v9/XuPfq1G2+dVkz5kBMvXUV5j2lseFtvGBTlcucbRxZMCbK1FvqickjuEfhBgRo17HeWwDLLzPFvlrSbP3JsreFKGWhgEmTO3ChVsomjDCyXUy9omyyHMtS6pEhTtZFMsPwB6UmYNQwMPPICtktQiDNlJxkyRACXJo9TdbGaj2zOz/+gYvEhUMF/66qvVaocqW1LzeTapTe5wVWL7UE/xt2cPAj7jWZF01YETDZVeUXsQK5PEEb9B+51cCYSfXD2NkwAP2Vc7LZsrgYDs5QneeC2Qk9cePbDDU72EgVYkKs/7rmlwCz8Nm5gPIjzlgKl4GM131NSzI4Z4XHmTdR29TfWuE8q7+dcHg+VvUciBbSOjdg1eMXuoZz6ccM6L1SxxG5JGNOGoDpT+KvzfvXOqMRCdOFS3DeEqJfRgfhDiE40XJD2Zh1507YBvzRZ6TAfsVNgsZCK0U56QZd19SLSkVapI/UV9XbqHFS179v8E/mmokHGlma9HolAUe0YF21L5pIJKEN706lxPATnuZ3X7FdPdadYoNkYWuQprbnowHh4IdlD8/4qJZWixS8fsCcLX4opcQNccqmInL19HXySwXI4w1UBsS58qb3JW8s8FY5JGdd3RvqJ0xds7f44c0FuNXFvC+LyQWdWV69rhDg==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vaqpD1MXKLDvPgfK62pJ2D3wa2pfBO3odh0EcIHzI9d/KpdNRyvFqzw7yMO60Z+oIl6UxU6l1yaZlOmn39chDysdXPyqs5TIgUSCA1kElvp7p+FfDbsAQgN3jk4Mb1R56UN37IAowFVE3e7Ri15aB8Mmau11vCifLuw6MN04LOyaDDAqdrHcWy4/XugMMltcuAfkkaI0uleSmAD2D4F7ncxJhvnrmrvMQs3onA8TM/Cjv8z7vv4Uq9OAX+kVcFpLQV/scg+R8CSipzo2hgAFVmBGFG4GGs3/gNwgg3FDjPt4B3dsJKwRE6nu0X6dnMYZzMQ3Wsc2YWkcvvhG3LcZnj1rpRJ9r0qnmLxjKZu/tsIIzSEGwaPuhLjA/EXje3YK6o/FbK3JyZhzwvujZGPgiI7SphUFSBSJs0jtU68WNn6DCsvuojYyOhj/XnR904Rp
X-Exchange-RoutingPolicyChecked: muizX4BSyDqNMGSpTyODLb1KWxXjfBkwg2cXa6456kW085YI/e1PrWdATxdbk8DXwNPtZNDUSmengXFBWhv0kgDmx58E65KjWAH9mnkA6/Xf8gyhpySkmDxX+6t0t7RCE1//qw7Lp7YdPFbXi522tChTOzieeW2tRkNEUw7YdDTg/kS+ZjnK+vRf64uvzv0xAW8gGfB/0KMVJjJcD8ATWvlnhcbW2Qo9i8+/fPRFoG+gp/76+0axNKH9UVziZtNFXAtkJdkN9X+GXCZA64/nSOxAjqR7ZOVG0128+mdZz5vsjDj1Q+cDO92UblwoE9JAaCwDGbMaA06YTeiGL37vvg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:06:41.8451
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b066deb-f31c-4ca9-a14c-08df4fe69dde
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB7525
X-Proofpoint-ORIG-GUID: PDxhDohEypsa5Xc3C0dgVLQNS3j4lNgS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX/lOgl/Dpr8rS
 +QDOnq892oovQs0icMh2DaVoJn/9LDmrilewX2aMP2mrrKxfYGHmYx3TpGTvPzTQxapEcpwxnjl
 Kpncz8NYkhBkikedi5tKtoQCrMKyaGQ=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f28d9 cx=c_pps
 a=YlXwlwCmDr4vNaLG4mezpw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX4RLRDGRnn/Zz
 3JRnsBZhzPCp3/IDS9IrmIm5HfQK/egnT4WNnxPCBl6hbzjSz1rubjfdrJZNIke1GPjNVt19oZT
 1HfqXM1dbdxzqcqk8sspjl8iL1TG//skEz+Tq4FQJmz8hgTEO9AAbSdkH4XOiKEoVynLbaS05UO
 MJz36ysmLpO2aMa3FxNricyIpytWwuhKZK+CK6tTqMOV5I8KFzh8fxRhPxoiBcWiGnImmhoRy8C
 fQCSaqMibWhZsudoObQ5KOoDiPB6SQ8sUQMwmwdchhaCUCpF5+eZ8mb9EFowZv+v5Ps8gGOnKyg
 0Wv6xEm1P5XwpYgZmFhfVBpMhWGPwNwsHZ5wkDLlOLYyqrRqBFv3XGryhzni/LxaNCIZHg3FQO5
 to+bQxPcNrHm397A3ZkXKZo8GEzY1Ww5egUmJdgtY+8FPNLsIlMvtMW1tD/ExHqpTisZokKXM/+
 IJlbtNX7s0SG7yDGhBQ==
X-Proofpoint-GUID: PDxhDohEypsa5Xc3C0dgVLQNS3j4lNgS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:06:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20593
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

