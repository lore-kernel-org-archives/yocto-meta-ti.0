Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13544.1796832832880437022
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:13:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=P4+D7jso;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=hgVAV3RJ;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FdtkP786808;
	Wed, 9 Dec 2026 10:13:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=9wgWAykmkgd0Bxq7dUEOUIQS0dRzq84eOsmd5BHJl
	NM=; b=P4+D7jsoYYI/c40hApVLi5CmeTr131XNKRb0qJPL4QkldVatx91BcYx6F
	iAI3Orw72GY5MobjxyufTNbmwe1/G36RQInb2zJj7gINd9+u9rzY534sce8y0D56
	7ruS5AgghYcp7SrJVXou0Pnlt3UBFHUIwCnDzFauwia4acXOd1P48Xozp6oWMaCS
	t39ls4z7qblH5rasQpV6c2Ec4W+/JcZu6ARwJRY3QBGLV8LAitF6ZwzKjq9/MxDe
	Rhyj80ROBL+KFBW4rJlBeWM9SWUbyXSbS6+OsCC8igyQu0l940q+l+/qpqoUQfQy
	QJa1+SUvNSVB/Z6p1hDwTvJKV+/gA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012007.outbound.protection.outlook.com [40.93.195.7])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jeur7vrm6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:13:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcX1qXqR0XWRd53bofTY3CCcqvx7dCQXJ3UylK/HEsr7COEmjxKnszIbX+WKLOpLOW04bG64IsthLGgQCeVZIaBH/akRfvsYSyJatkRKQo98SvhGw3RZ2fAeWfcIvOFwWBjRpOS7Uyc2YtRcU6KCprrxpdfVw92BP4HKI0UtQCDhVko8OxlIwKK/UzikhCOiIaOX49cQ1NLiP8BAWKoS2N/OmbGn/LagkiMnBrDtjVKMTC+j9bbEqLLkIAxpQOpWZwgk1ddxKj9RiwoJOOZYZttaVMfkXsJNb3aBfwoWCYeeEuhkVkmowNpqv/WqTBosAodi20uCesRVsCHCc50khA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9wgWAykmkgd0Bxq7dUEOUIQS0dRzq84eOsmd5BHJlNM=;
 b=DPpkiJek2L0w/T3jhtS8exaDQllAJSMQZuHL4KXEeKyXJuV0VpEL7fwoxh0fCfKBbpZgLz2XISnPwsILAL+QPHrBeXbG6lfUdaQz579yauZr24/me/rIEPtXDIiXcECz1ltQ3WLSzwN27IyxfPKmzaofbSLLvzkIr68IBvsxMMyPdIMLAbudM8oYoKaoHJA6z0X6o212b5c0xhXXRC7ERFWM3585MmchTLExpYbJpgZQ8igeY3kn8Cvb1VVhokH6Yammcp09+t7szs17C+JwHIPVgBiXs8/qhhR9vYbRLDUjZ261adCQZ2zDb1QJUMQcVONn0UQ8G68CecMr6tBbpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9wgWAykmkgd0Bxq7dUEOUIQS0dRzq84eOsmd5BHJlNM=;
 b=hgVAV3RJn1o6XFlu2Pq6ByXS2MguN28ieLQjqjB7tqd9sKEK2vir4BXZmuUWuzwKIGphrMS/+bwI9xjLQVsK8bTQcfvhJoAoFeM7H24czYLB1OPln+PISCPotCny2zSEZjw4TYeHxAJc6T8yo04f3le4289mgvOlNiOvhkiU7YU=
Received: from BL0PR02CA0048.namprd02.prod.outlook.com (2603:10b6:207:3c::18)
 by DS6PR10MB997850.namprd10.prod.outlook.com (2603:10b6:8:460::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:13:49 +0000
Received: from BL4PEPF000003F2.namprd04.prod.outlook.com
 (2603:10b6:207:3c:cafe::d) by BL0PR02CA0048.outlook.office365.com
 (2603:10b6:207:3c::18) with Microsoft SMTP Server (version=TLS1_3,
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
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:13:13 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GDDMJ2645631;
	Wed, 9 Dec 2026 10:13:13 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbKI5-0000000B017-2C9D;
	Wed, 09 Dec 2026 10:13:13 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v4 4/5] j721e: Disable TI_VXE_VXD_DRIVER except for 6.12
Date: Wed, 9 Dec 2026 10:13:12 -0600
Message-ID: <20261209161313.2621647-4-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161313.2621647-1-reatmon@ti.com>
References: <20261209161313.2621647-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F2:EE_|DS6PR10MB997850:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f77b105-a7c8-468d-1986-08df560f6841
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8CIU2jPGR+DmZnbjob8la2LWbL95oTErWHNhmVh1ZRRrc7O9yL5lEg6kSygPQiFdRNbReZNeGU0PDwL83Rd+btEUiQaMtQMz64OU2RWzjCeywC0AtAihcRk+XhGlSKG0q6Xk1vstRO4clHSdaU6OaogWSIj30KPg685JWw4vWN2mD32Et9p1Lnu781nP7aS1ObZlQ6KDS0wNI3JDxWZYt57idp47siR99yyiZc6yE3zRYrubdc30fVMKa3N3Zz/BCAhMYgQUhJwloekSUdhuiHVqLhJmq9aNdVw7yZR99hOY/FkHpZdZcn5kVNAsB4Ar+KnxetpCWisNrcBaG2AsOwNBXAvYB12Rizy1YtPloaGP7ZihSFZCEx6UXeKsl88y06KGxB3/dUtsdRGxFaLxmUJCyiOPs8/9n7gh+5S+dSFnxrsNHs3Q20xjKP7zek9vGOZpitBgA3Q9nsaJR+2wB3MA3oAp9lrHUaZlhJ6dGimKvHkvi3saQpenC+SccbGXkhIn5hiNPtH04577rmsomwA/U/rKRgveEOM+FFzPiJ6thxNOI1VGXmpsQqqpVJ4yr+jcp6bpL05dMBzFows2nj5IrHhnBB/MxjSY7yZ4/P4mmWUiEW/BL0I6si98Om7/033ssyXGYWH8vie1FirPUix15mu/FJizp0Nr6kFWcpxrETirEWXl/GntQHTqRhMVxFM10/buLx5fWAtzu/4aEQ==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FwsyvcmDdzMuMmGJJDSKwpgmB0aLZWrG+JKxA0RGaIu6DSBtUHgI8A8WWK8SA6+sms5oLGKHNuwnSPrtGUvCwoItGMgT2iK7X851ni61z7WQMPKxuppOsWXd/zz8a9nxMA6eZmfodxAFESmPTPRn3r8tNoBc+EgOTIQuw7WH0jFWdDzu960BgB+ZOjOCu8IHtFa3InH4IR0T5C7ldabHqzGJsbmt191kVr/wMvg1fl0yyJaDx6WkEVqYTepuhIZButsI83qvr+Ck9CDkuyCyw4q6V9sWLaJxovUhUNaNNvn7gTrEJtaYd0los9LdbbQqmYjtN3Oh4uHuqPzg+CmSNeEo+3tAkr3cmlf6AlyM3e3Ga2zQuEGrwEPyERG9zqDvNV7hJlrWISlvjwkZoi1Cs+yXqmMGnX9AQ3ZJjiFq1LZ8bW/gdRfWiCpw0zVl95gt
X-Exchange-RoutingPolicyChecked: Cb9w4z8FeaW02s4QkANxB13cViYxb2EnJeAYc7UW+ETzbuWKl149IhSnR4lKl7p3w83FHGOVc4+pi75/YGB8P/h+3Hi6cMR++ouTP5VN35PNsBGS07MGCJrCF9ST2qf7U2gTIEzfbbiiw0TdJ4lvee4WVmFwAeJWy+zLAanwvQs1HsX9CAVEGA2WPL3nq4NFIYkXG1C5mOt+o080LJ0Ft3NWteX9NkEmh7YRwhD7xPDenbAPx30diV0snwQdS3pxRVKrOb9GqB/evcOyBvy+z/OoCY5aam+9OWv9NYFFdn5yOjDukU8tyrXFMkHj/qk6cJiz9iyWwRAcSIt2rKkqgA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:13:48.2827
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f77b105-a7c8-468d-1986-08df560f6841
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR10MB997850
X-Proofpoint-GUID: pj9FshkuWrZCKYAW_8pWJe-VUuiW5lgN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX2HCRRPi5cN0Z
 ChYJA1UNU4xKqV7kcbQ7c9ZCZ132KbrFv+dwAg/H2fmQ6cL+bu4caoHsq202dTvEIcBhGfE3R0f
 OvYGr3E5QL+4coK8KSFw0uaw0TS+F4A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX2x5N2aimwUHy
 URYvMPqlMegvdQJjEy/DYObCDFbrujU3Ria4EybKQOcYOMfmjbn9GUVfkqJm3NiUqKUmLWQ1Gnv
 HwjDMIOJMa28gFnwko4LX20SMlXr8/YnZox56dXmkuhGiDLUlJmnbjo72za54tloQF5FVyr+GMH
 /bF+wp97f5xySR2FOz3sYypsKPUavqimC47Wjy9uSoN7wCMYHTNTzzXzWT4zN+dsokdBH1LGTqS
 hwZYnNV9W+wI5i3uYFgiKt5Sj2/NaGNFNSwkqCzPBP2eUz19iS6WV1iw2UJt0Y/ZP3pKm/6VuV2
 eJNPa1b01widdCpEclEaQ4pF0wD6nTApXgPVk8pkcd5vJFzfFM3B8aJbLK2DxsRHtcxHnULTwh+
 TelugXo/9qOwdaMX1jtrrvGpImn8LoRVjGoKQ+E4AbdsN+S4z9OpScbupjVTLceASBZhbtdfxoK
 +L7MStwelO3g9x3uAcw==
X-Proofpoint-ORIG-GUID: pj9FshkuWrZCKYAW_8pWJe-VUuiW5lgN
X-Authority-Analysis: v=2.4 cv=IesSymqa c=1 sm=1 tr=0 ts=6b197e3f cx=c_pps
 a=2WNp8eytYxiGqAsAszTi1Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=OoU-BiZFC2xcw4wjBLQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:14:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20613
Content-Type: text/plain; charset="utf-8"

Getting TI_VXE_VXD_DRIVER to work with more recent kernels is turning
out to be harder than expected.  This patch flips the logic of the
variable to only turn on support for kernels that support it and have it
disabled by default.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-bsp/conf/machine/include/j721e.inc | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/meta-ti-bsp/conf/machine/include/j721e.inc b/meta-ti-bsp/conf/machine/include/j721e.inc
index 3e4fbf17..14f10505 100644
--- a/meta-ti-bsp/conf/machine/include/j721e.inc
+++ b/meta-ti-bsp/conf/machine/include/j721e.inc
@@ -15,9 +15,8 @@ TFA_BOARD = "generic"
 
 OPTEEMACHINE = "k3-j721e"
 
-TI_VXE_VXD_DRIVER = "ti-vxe-vxd-driver"
-TI_VXE_VXD_DRIVER:bsp-ti-6_6 = ""
-TI_VXE_VXD_DRIVER:bsp-ti-6_18 = ""
+TI_VXE_VXD_DRIVER ?= ""
+TI_VXE_VXD_DRIVER:bsp-ti-6_12 = "ti-vxe-vxd-driver"
 
 MACHINE_ESSENTIAL_EXTRA_RRECOMMENDS += "cadence-mhdp-fw vxd-dec-fw ti-eth-fw-j721e ${TI_VXE_VXD_DRIVER}"
 
-- 
2.43.0

