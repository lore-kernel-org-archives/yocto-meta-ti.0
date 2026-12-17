Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22904.1797520614638113363
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 07:16:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=hmZNDIFx;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=YfrcLv32;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHFAXdC2845894;
	Thu, 17 Dec 2026 09:16:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=IiUgM0rWu0Jxe
	SsfBzLSfOwU4csGrncNU8JVmcwofVg=; b=hmZNDIFxUetIiL2mtTLCYuHo4oRdk
	DYVER3/7F96JePTTjLyi/SnQob+1mEDLbmLE+MQhtHMeJByg39qYFvajRkzCLQmn
	Jqy3U5IDbEdvG6eV2G21y/bloSwhW5Y4dPacCH0R9fXPesbjbKHiWOidFs9PlY9d
	3V3aWs2fzyxp+VH98MHpEGMmr9RGAmtQJ6sqdVXmFJVxcGg1RzPVZMJrT/l/URcg
	fHPv6uZstGIca4sX3YSW600Rq8At1njyDzP/qOoscf8dGH8EAvimwjS5rxEHas98
	XDfbzyHsDkaTTy++K7a1Zlh5q5UtXkeg4F0vBOixv4r6QvwN0z4JHUaAw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jm4gtc2n0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 09:16:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NRWdta/QGOEjqX3zAvrb6Dn9hZ/ZkACHPEw17HWAWFw97a9R/GoxQiZ0yWrgdd+rY6/E+mevMFa1TMhmCQ3B2/uh6ZszrNI/93pDTZjvfMmaLrHXubDPEOe0KzOZ6KuXqcx46qTGiiWBy4hYMwtDH+alXbXM31iOW96FqPp6Vyg//PbhwgL3muhuGL535IPh3657aeNLvDvXJIcyggw3ligNfv6Wz/ifgzUt7gABgWPTCVcwDKPDNesFBgXnQ+zxlJ+VKyFfD2beqEJBGVL34WRbFTdvKDKNDmWHehi7HtpUPSyO7W3MjDaLXcqXukhf7VsTQcQXaromFOtuatddSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IiUgM0rWu0JxeSsfBzLSfOwU4csGrncNU8JVmcwofVg=;
 b=bc32W7Gx126KKwtmRC7X0cF6YFmyKGfEFRJdCk9myAb9QFgx8ylI2nziwujr9SXScv3AhwJlTiFaPTaI8/2ZsTB4TYc/EulFj0MTPpEfqRMiZMkH1G2yebuVWA6h4OAFflfUAHcwss3YXvqfGI0P+0STX+GonpXpdUdBGDloDJKQvlrRx66nhkfQtKmdudefatfIRfQ99qjZ/aatypCRmSt5BkmMMyT05uvaQ2pFXEdqND25NXqkssfCQY7gQRwcWIFd5qXQe64g+4QDEziZ9ecGMRJuvdBW+WdbxQ76fxKazVewUErbOlCGvXmJpv5UjrYcVALyryfXhLJov6v0GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IiUgM0rWu0JxeSsfBzLSfOwU4csGrncNU8JVmcwofVg=;
 b=YfrcLv32PKm3XQvsOWoIdlOsloYf46/qt2Wymk17yDL5l8wi3A+Qmvnn4eKyZCqClDgdKosYZFOczfBVUVMaHajBZSrnSpC81sB3OVa3H3vMvS8rZH4eZnqZgBShy+QHbt7OZzDj4UgiElsKYoYLLz/R4gUAz5Z0jva1aIZ0nj0=
Received: from CY5PR22CA0062.namprd22.prod.outlook.com (2603:10b6:930:80::7)
 by CH0PR10MB7440.namprd10.prod.outlook.com (2603:10b6:610:18c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 15:16:50 +0000
Received: from CY5PEPF00000E75.namprd02.prod.outlook.com (2603:10b6:930:80::4)
 by CY5PR22CA0062.outlook.office365.com (2603:10b6:930:80::7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Thu, 17 Dec 2026 15:16:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY5PEPF00000E75.mail.protection.outlook.com (10.167.247.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 15:16:50 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 09:16:05 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 09:16:05 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 09:16:05 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHFG5CM2637608;
	Thu, 17 Dec 2026 09:16:05 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xeDDA-00000008lN0-4997;
	Thu, 17 Dec 2026 09:16:04 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] mtd-utils: Remove SRC_URI changes
Date: Thu, 17 Dec 2026 09:16:04 -0600
Message-ID: <20261217151604.2088707-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E75:EE_|CH0PR10MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: a1353715-9126-4d27-080a-08df5c50c645
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|56012099006|6133799003|3023799007|18002099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: iUaal6Gq7y97hq3XRdItDx5+vgrvyxSb49yBoHGBzKZeLyIHrB64f0DfZSnL6ecU9BBEhGoJrwGhRw966ClCr4O9x+75k38SjROvRWtgDHtJt9tvlC/KiIrMEoC+27wQFKl4adjArQypQD7GcHWkrZOq51zmGclkCISrvC4gXENDYG1tO5TS7lPyS6YGiGYk3eeMsZ0lFBtbfTu8mC/5nBJLJGopv25OkpJhkhmK1xUw9rT9m8swrJUEZOinq99zvyHatwd7SOk8C+AqdiGnlx68fw3SmlW3aFnbYCNUESmG/BDJwSi+NKDR3vGwProCTEIDqlJHkEevVWNpdchmHQ6RGcZdIo6AvJSmbVR+ih6PBh8JI1Ni06xwIvK1wYMh/wunkIdphZA0I6ggiZ1CjSpTV5ypW9PfTAofhN/PVkodYd6T4Z+ALGLarMeM3j6uNxfznuICFCXbCcsa+EPjtPjIFJ/hFiROQGAqdTO4F1Z3Yg7LU2fX5XII9TeVQA5cOPo1R/6oRpibWH2RsWuNGKz9D9i1Lszx6+Fbo+si5Nhh08xYAHfWkQacy2x1i6v108wOOGF+JGiqF2UE3r4KE/14Z0rFVr523cO1A2DKJi5Pnd90/+3inHnkXLsMAvXHjfjp5GWn1imHR4i0sOUgPRwqAerzbeVYUbB4Wwb+kVY=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(56012099006)(6133799003)(3023799007)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /UXHowvQoLeghD6BqKNWpRsXr6hsFbTsJ7xIydayU2LQZlLL7KOZJZ8O8RXDYCiFctACapduWx1Ht8XgUfBRNLXnax/P5cwrKt8nXBwepexNd2aFG3fjkggSJDxkZXQWBEh3yadF4wXTtmJxv0A+Ae3Nbx6l5u2vRhlrhAhE6FuadN0rb8vMwHkeSCHkwCaQgMV95GPpiU45AqfAqrWWALt8Z9XE3ebP9KMYg3V7TYyM8sr2UyDUcZok2v8psy5vFsTZIjU+/MT3VUNmaQW8JzwpyrL5hX8aw6zmTKUYudnE0XMQjIhFguV/nHSaY5EB9vEK3sR4hKSXNOeDwBxWbHpJ7+H95N5hSdpzmxyeyjuDYbR5fULAlrpF38FBi0iBoIJPsju7+CQ2aY75lvUjmtZ8vd/9i31OlOcQ4OuPG2XTYnG9TnZYgxza8EYMxbJu
X-Exchange-RoutingPolicyChecked: HWOynrm4B/S8NlibuCjZUw7ddYcU4dZvvk3pjwDmHOhdU49I05vcUiOunGZmXXPhWr9p/5/taxxvNWAyPocpR5EApxGa3gnwxJsuqr7URVBXcfWh0EdVXLRemDld0lTEbQwVS2MP+OY98RpSKt6IjvVYQcmowwH0BmujdX+vF8qFIwDG132Q0DXXiHnFTBEd1U35gH9GGnLmx7K3j6xv5aO1FEuQK35MZ74fCLsbKTCz6cKQsf01pYHFAqVm2SczSuzN1PGHeHZ/QqvdG9oOo3jz0jGJwYNZJjkYb1hw+2NzAd5qfG/aMCK95hVyz3TUweUIAjBCudZ/3RYxamP9UA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:16:50.2563
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1353715-9126-4d27-080a-08df5c50c645
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E75.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB7440
X-Proofpoint-ORIG-GUID: 4BUIjUlpnGRk_Y1kj6K-jHJfstVfD-__
X-Proofpoint-GUID: 4BUIjUlpnGRk_Y1kj6K-jHJfstVfD-__
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfXzvdbsz8S2xX+
 xGJ3A6rJFTasZbY2oepUUjCgOfh+TfelqUe+zMATy2XaJIkcsznmMx5BZ2CWDw55uxwduiwoXW6
 g4ohagbmwLTUdV+2Q31kcc/+ZOVxUNpIEdYP5FdZSCn+HDvqEcVVfrrXK3BjuBZ5NdPxxKESLFe
 dQnnAbjk9LaRyr8EUlKmMyBVhxsHQ7cWhIqfAjMgy7jp1yF+60yYczCd8lf6mRDDwbu3VtExq6g
 IBk1DzxyxCQLRZF0t2j2ahmIWR6h7/Xu4ydLOOkoZ2uppUpLEyOl8AKaZKvNJR54uYUlUq00Tqs
 PCLRiFBMJjdAiXX6sgRwtf3yNWhQirJ3FQo/PqV97bzeamA662Idcrm6RdZ/FJmgG6Bf1SBDO7D
 Nj8ONyaPAd9K0o0isHgh4Y9IIoM2L+NTR/C1S4q6nR6AK/ciF+o4JO0mwoEWnyGa/aur5UiBfg9
 3o/Hx77LKlhZGlTI4og==
X-Authority-Analysis: v=2.4 cv=ANlVMUku c=1 sm=1 tr=0 ts=6b23fce5 cx=c_pps
 a=BPguv+Q8Nj9xbNSzergmQw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8 a=JfrnYn6hAAAA:8
 a=_8CGTrpb5ylhazxMcbEA:9 a=9H3Qd4_ONW2Ztcrla5EB:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfXwIxJv99TGQLz
 361Ho9qjlBgte9jMgKElcDPaFXjSDuV2L7++gOXlxPllecRz3kU/Q1CHCxj83hjD8IQ+6doptqE
 ZJFgLQPxQqgd4JQ6kgcOTsF5L/TR8KE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 15:16:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20651
Content-Type: text/plain; charset="utf-8"

A recent change [1] in oe-core makes this part redundant.

[1] https://git.openembedded.org/openembedded-core/commit/?id=6c563aafc483c4568e7cfea8e6b09c90d53143c1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-test/recipes-devtools/mtd/mtd-utils-ti.inc | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/meta-ti-test/recipes-devtools/mtd/mtd-utils-ti.inc b/meta-ti-test/recipes-devtools/mtd/mtd-utils-ti.inc
index af1a6dc3..7c408697 100644
--- a/meta-ti-test/recipes-devtools/mtd/mtd-utils-ti.inc
+++ b/meta-ti-test/recipes-devtools/mtd/mtd-utils-ti.inc
@@ -1,11 +1,5 @@
 PR:append = ".ti2"
 
-SRC_URI:remove = "git://git.infradead.org/mtd-utils.git;branch=master;tag=v${PV} \
-"
-
-SRC_URI:prepend = "git://git.infraroot.at/mtd-utils.git;branch=master;tag=v${PV};protocol=https \
-"
-
 EXTRA_OEMAKE = "'CC=${CC} ${CFLAGS} ${@bb.utils.contains('PACKAGECONFIG', 'xattr', '', '-DWITHOUT_XATTR', d)} -I${S}/include' 'RANLIB=${RANLIB}' 'AR=${AR}' 'BUILDDIR=${S}'"
 
 do_compile:append() {
-- 
2.43.0

