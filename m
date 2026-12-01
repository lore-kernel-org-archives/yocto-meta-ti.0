Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12408.1796136743058254329
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:52:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=mQiZalCW;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=hsNJzel5;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1D15Wj4100134;
	Tue, 1 Dec 2026 08:52:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=mQiZalCWyqfdFm53nFEziVBei9JNv2DQrvyS+sAZrn0UG0iGFWh3lCP+M
	z9s9IJw4hMG+iMfjJ0XR+Y9jfo3gqh69/vVXQHjRUF6vRyhDD5tz45jSJwEo1GOO
	RhoqsRqxjIF0TNawCLKw0MowxlEeWzg4UWUeYxW5tJt+OtgPg1Rf9akonC+HtAvz
	mKou3cjsCfpF5cJ9cgRk5JXyVLB4romOZNhittfI92d5Fbn28UhjYx6T2V2go3hj
	7AoalnwvqRESDYTkDIRlGBpeZf1A37rUrSUu/Mg+AhpFCDwj+F30OJvv12Cjzie1
	4SBRuUyCcYLJ3RtA5Nzz7YhDoim7w==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010003.outbound.protection.outlook.com [52.101.201.3])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm93dm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:52:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDwXIGxw9k8AK07Jy7aYE0QoIA1v624hZxp+XBtNb7v/0vrDFad/JVItgh7fQGoaDCKnr5OAN+6dGbl/sxzpPN4MTBaGsld5uPazazEDhwGB4Pzhb1dMUgPIWgPgz5ms3UM3PbJ9hbI3keGCH3CsbjXTPzNWYEuUnISzVShlO9oNPzqhH11ho6u2kjOljjPlXUbGHaO1VCxsbNZ1F7QNEu7V8gMZNrPrO26RZhp+3PDYOw8ub6H7G40lUVS3KhYM1hAlYKEVc4Cl6pXebplaDxUix1cc6juSIZqZ4fvkkAFOpJ0drHa1tDcOMV06GPs32u5iL6eAsb/3TprHrn2PJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=yWnhcWZUViGZREmYbSlPiwLm9bjtq0qu6eEeszwLoh+IyqWXyXRE1DNQThCniOgq8UeeD8cycS9C3sGNywFKXl23d2l+vOgYElXo07Y89hYmzID6OmLHLT0ejNAU0L8ILIQA/OqMIqScVWLsDhHoo+l7ReXgWOPnquwo/sYQpflouDgKfILBdT+Ch1+Mlvv7cUC4kBfuoGIP6QZGjZJ+MmbANomATzn74DicoiHITLQinlnLSL1BOyAumtdhj+3Bg24JTBRM97Fk/NHTV5eWMeFSkb+ZHXSroEVT7Wsxo2C0whi2u5JBUtdXriIfROprOFkjpjjlaK1EeCGvpumsmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=hsNJzel5NfufiVNe6hIaS4S6K+MQsMtYdXeia2TYBZ09RcQ4O5p4uoIWYg33xD3EFayLUQSdY5+hWLakcDFGtV+KuorlQHzBOKZ9Dx+2mfll5pGgxrI+6CmF2J8eYtpVtBH2i1CV75Mf3M+HihHNvEQlCtjDkIqMpzAQqY/Mflo=
Received: from CH5PR05CA0019.namprd05.prod.outlook.com (2603:10b6:610:1f0::27)
 by DSVPR10MB997960.namprd10.prod.outlook.com (2603:10b6:8:3ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:52:19 +0000
Received: from BL2PEPF000352D6.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::8) by CH5PR05CA0019.outlook.office365.com
 (2603:10b6:610:1f0::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BL2PEPF000352D6.mail.protection.outlook.com (10.167.254.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:52:17 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:18 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:18 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpIcP2633442;
	Tue, 1 Dec 2026 08:51:18 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCQ-0000000HSfu-0YwP;
	Tue, 01 Dec 2026 08:51:18 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 08:51:17 -0600
Message-ID: <20261201145118.4161788-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201145118.4161788-1-reatmon@ti.com>
References: <20261201145118.4161788-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D6:EE_|DSVPR10MB997960:EE_
X-MS-Office365-Filtering-Correlation-Id: fb88666d-74ec-4327-b2e2-08df4fbab1bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: wMCr1ca2UOH53RDnzYcLbtmg1U6V6eR2sKoxQmD31ud93ZLFseYhSeuuL2jTza1o9im6MYovjOzWGpKfEi6vn1zeL7dHS0WPcsbGx57PRdEoiG9Plox+CEm4MLlE5gcuDLkvEi5SLhl1Di5+/Kf+P0CR3jC5+iW6y6x8rpX9BHIYxBgJbaSglY5ozXeFnPfDSu0gGJbMwXTVzOriij8rPMQV+JBJcXsnGNb3duZTQESFibtbZqKnChAJFAJxKOBQVZmrMfH/6m2i4KME1iREoC7xXKi/tr9M3GizrM1DH1yUd9bLrRVFkahWMK2kiyduLUmm3ngXPpx/Ii4u0+jUbiwVgp7jOXCa+WCCn74QbxVyzxbiX37FdBC5nNoxOXOZiLF7i5PVKliOr6gy+GYPA2cXtGrtFaSXKcapukYEpfyAWcJPvwTkIp0HT353wE5zfAlAVdgy1T9+2SL6D+V0iAWCYjKo5bN6yhAhmebrQgHbM7HLjZztpvgMnN1p1KsSRo+XX4grPTcBon35REeULTGIzxU5HYsZ7dMiQquwf4VZOiX849zQh2waxcJVNznBtfRbZ3RPyyiuJzusVDgX8M/ISwi37IHrO5sBvpeVDIn3oGFXc1gDVmx1aiACZBFCGZzcUmeR25tI01cNcqEM915UUal2R1EELoVY+RHdRwHTdILuFJ1wfeNbWXgD549v4oDgUyU9OzmqdwnTSs9/2w==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d1Cq8gG5G/V8kpxCkwqtszJYGmJeuCrqciToWU2vG+zID2DoHlmsddjptnR6CInXaXhmegJPbuWXNECSJAqz20y+k02DNVsMEdnSyGd1ElpFFd3mnbA7ToFWxXVrBd8S3QT+UqZitlx5qjLeNxGuV2YBiK2w/YpHW83IyAf5SGd+8OfMUXF3TlHWWpp50wD3gIwd0X4GL5DmPvXkHGi+4GmstYhJ1cL9uAqirnbsaMEHaaP5ZE8DPJCWOxOIp6cwkRKNa6YONocSbjnWK6bi80KsXGid0kvhtyXJQtS1P7KaTUMUcUbXEKH0r2fUs/TUgKtJ2xV4LPqhhitv8DLOGRz767ZbQuZ/xvigBZnYdseihyNwmDFxdz1t41uxD94mJyZQBzS4OnbAQ7cBaPACX//WhY2hDLS2q7lBfEic8zQsrF2kqBfqL28NP1aGjBa5
X-Exchange-RoutingPolicyChecked: B5oYAtRL0dAwqtU8VxmFeex9DVOZjKdXVAa7Lk4jFfBIDPeg3dS8Xa834N01QhdcAjkRztgiZ9fx+NHmxlPYEXrMzG1+A4PnuROrphgotEL1ZxU8OjnmRYQRK1togcrKhsFiQhy3RLmPvn0hFMG5loz7rubXCeSsvPGZ1XHVsf369el0hm9/bbXk69fO+naGVaFRuz3eZ/QdbFNMySyIF1qQOJw1a1c7r9t4bAfaB+l9BXvMDhsdCpB9kc5u1Dr8nTw/vi87p/R2vrpX+upGn6C9iX3NgtYASGrFFuN5b3oYtO8r+dUW9iyi7ioQdkPAwqy2RaP0lvLrL2eBK7YTaA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:52:17.3322
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb88666d-74ec-4327-b2e2-08df4fbab1bf
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR10MB997960
X-Proofpoint-ORIG-GUID: f8e3MhXXpUAQbfeFVe8ZtnE5WVKQW-hA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX8/IqKnq2LX5z
 erP/sOXtNnVXgwGiDzFJSkFLAo5EjOYTiJnezKddkE0cupiQsTzQ0dPyEod5prUiydEcANgHjJ5
 blZC8TevpA0CLseznjgMdgN1VF6goxM=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0edf25 cx=c_pps
 a=LQDsqUhXq6x2TIKBD9Oruw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX4iaMcZj1dUjT
 arzNqRdaLQ72wvJJa047WOWe0KAe8sHUyHxm0ctvLcHHVTg/T+vh8DwFk69TACufcvDDeYqnpua
 rLYDZXqLZsKCRGWML1TKK+sV2MUcg2NWsOamcZasjWVSTxuztSWATB3gv5j6t6lnp2HbTHZhWPQ
 tCwWS5oJrqV+fikw1XCqBfnr6818bFpqHZw5Solwvxj+RiKASy257/+BBwJ7+PvrH8EJVMY2OGJ
 yWciK+OiZqV16VGw32aW55keSpC8wFDyZxkH/gjX46+jYwLXOj8pQuEvNI3uzk6JzyPA3fEN1io
 WbamUwUAW3zu26x9XEeta4fWy0SCL1exijEY4vVjO7mG++XUS/YVtrXrtTUxV3aiTUTEvWPx1LO
 Zu2wOiBd525enxnS32ZHmxs/4eBgkNWARy7io0dwg/Iil6/hd6NNIBOk/0A0CQGR3e9NZzBJWdY
 uSfj2dWVN3Q9f1r+gCw==
X-Proofpoint-GUID: f8e3MhXXpUAQbfeFVe8ZtnE5WVKQW-hA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:30 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20578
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

