Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12398.1796136725150602445
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:52:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=S5bf01si;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=cnR9UU+G;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2BC5666575;
	Tue, 1 Dec 2026 08:52:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=8xOJHOQ/kSgf1
	sXfxnpxjOF5Is/zOeN5Zn6K9ZTbxEc=; b=S5bf01siT2MVLNtdgUtq8dU5jScXB
	+S0mk5hmqftf/Fi+0U85IvFld/3cMWiGBpOXMbc6G0ubL1WgSzLyrm0p5/qTlg07
	1wAa8+TP324SfGhr124pfHrOmt9LS9PFry09tUW3BhJqo8eyddZdJ8hlufRTKSE8
	m7o1kZFG+PeqHej1S7xsITrg/uqRba9Y04UIumZ7Yi/oLlvtDcnO3dLF87vQl4Te
	iT4IZjaIPrSTh1tqfYBzLQITIEctMUwEXTXwuznzJJEF4UtrfUxXNjkQ4i91zh68
	alWwgE6r4niFmt+JHDG3caC0+3K8iw33Ck5Ve5fDCt3oTZ054KG6TPElA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9jy3c9xu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:52:03 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPMpfk8nJYUViGce1/k8lC0p/x5bwhBuAKC/SiP/7DbRZDGk+DraukvcDmuHuInSPfbJSzExX/DXhsxPGCzhCdzmwUhXCGTQj+/EZMqq4WMyA0um+Y3ipK33AFiT1/bX3Uj7LYVXu40esJTQkZoHElm1hM2vzg5MyYN1YLFpuLPs/UDywd0MD8UMNuq0oFYZ6WAwQCH3Jo5AW7TGYrI+xj3W/vpLeem3SHjX5GGa7vemXBnrw2t5Dhwu6sVF6Geb3phIaqDGzUq/3tFAEigQ/7ZisJ1gVvHUhKP5vSvsOV5VKMBf//IdrTn1Vo9QelrzWKkyOsyEi9pvVMl1KiCa6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8xOJHOQ/kSgf1sXfxnpxjOF5Is/zOeN5Zn6K9ZTbxEc=;
 b=mjfuxukRSgxafyMsg6sqJ6ow9qhGv9vZ6+VbVUNAUMwq/zoKnunqbnzEbzFM+Xi4fayjSad5KtAXT6dsIHR+DCRkRVcg5UbOMJ4MQfJE3fW1kh/sF/OgmYGY1uDT3OkLaT4m1fh903dZXl2z/4OpN2GzFne7SYH+BA2E64F2dTJep1OIatKhuObJa7EBPq9tlDcTDV9laQmADUwjnM60zbw7LICboMvZ7iAtUB2KWNVgSkgKuCDByRwHbLhhtTFKf+VkTv0MkOsde8taJWyJUxOeasBo8LMe3u74S8G6HN87rpSDGVdkoHr+vP/cUwOSGWWjN/t9j2u1PHPYqvKQPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8xOJHOQ/kSgf1sXfxnpxjOF5Is/zOeN5Zn6K9ZTbxEc=;
 b=cnR9UU+GemdhXWjB1PzM0diVjXv0vHR4D/UUa8Wcaq5tdKWZprubcOoDPwsF8/le1Ag4RGij3nREuBpY/FUsfzv5QThYWn0OTMQDsLUACP8dbSeBYk7h+WOsmUDE/3oAN9BENMpyHKEdE1L5ORXsYhL96xrv8rxrmnD0qqRsCmw=
Received: from SJ2P221CA0013.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::8)
 by SAWPR10MB998087.namprd10.prod.outlook.com (2603:10b6:806:55e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:52:01 +0000
Received: from SJ1PEPF000023CD.namprd02.prod.outlook.com
 (2603:10b6:a03:5db:cafe::3e) by SJ2P221CA0013.outlook.office365.com
 (2603:10b6:a03:5db::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:52:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ1PEPF000023CD.mail.protection.outlook.com (10.167.244.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:52:00 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:51:32 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:51:32 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EpWBU3612881;
	Tue, 1 Dec 2026 08:51:32 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYPCe-0000000HSgj-1mrq;
	Tue, 01 Dec 2026 08:51:32 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 08:51:30 -0600
Message-ID: <20261201145132.4161842-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000023CD:EE_|SAWPR10MB998087:EE_
X-MS-Office365-Filtering-Correlation-Id: 484df3af-d481-440d-b115-08df4fbaa78c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|56012099006|10067099003|261022075727099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: veZy3feDwNFV91JpsqddH26317cHb7Gowd9Tk7M1D3aOpGcj2LCmQV69+odFy6X0GIzFrFExDO8n1dcdSD1asHH64GTUOzpKm19OjxFRjPwqhupPB6bOz6Izv8jij5EwMSVLotmrazNS1MWdY6RVlpWdBPfj1YftldXZ7aLOrMT167LYLH+XaXQf3RcXH+k5bbnImn+L0tid9LUvM6I8YHmIDluU69IVDp39yIgjJuy3KhcuZk5zOXsbSH1YgMpxc1Eidh9XSEg2Y1WEtgSsrW9JCxPGyX9lChDrJp9nDilA+A5lMbxekG9HlmWethbzRWbMTkFYATK5ee390yxlvv5OIkDrvM62O70o/VYNfQWbCkrY17H5yN9jWeOVIZ/Lj1c6YeNRd7bqPSYXQib0zdjBzGtTtpNVwLkZxrpRuFFAngfrge80+hGVZyV3XBm9f9eXGnzZK5+cbcbzkp4wgknjMyPY5s2xbnpVWPGmSCFE2G2SROKyO8cs8NFrJRu1gcRq1nRkFeLvqRZmcSEjH7bYdQS6zxIyHUM9WE0OFN8R1Frm+seEd9ajMY/XqpL0eBJPKmUTLbzn+eQTaen50RkzLoNS2mEr6ZZN+rhlhsHq5tQKr0WehE7DWIUzt03fyHhvdscGSbw6tVa2USaxuwWmONFjz2Cwk1zw0d7ERsVVEUsoRrW0rrp/utKEXvU7PEyFtWtpyWw7akMYaDjeVQ==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(56012099006)(10067099003)(261022075727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DCGyAiQ5aSMd/E8lTTwpaTIDiDPfz3EnZRJuIOL+J6/CcD7p1dQ1Nc+IiHogx2FI78CoJkDxNtJ7yawGvMFFXwt/Pl3MoaJVWW/75jmn+5PcmmJ6tilLcZSFSf5U2fq8aMXAdo1KPMFAKQCLL2G9IJo41xZ+jI6xAWQikl5Hr3Gzx/ZJR2s+VJovVH01yXRGEX2aOcq7cgtzyJ0KMt8pyUFrvcLIwYcWIAd0sqwt4PJ/CJAAY/DvJt/UwcSZf8mjK23l28fSc5wRPKSRPtJWunli66rdSoP+SjUOGcqBnrFpLdDECfH2bbYX3EMCN+jf/twOI2zUAC8InuSw/RUd0UWT+pKWi3AMfkEFNvS2RW1gerPYr3U1lTyGmFEQU5uG2ZHL+o+1aM9CorrHpYFTl41wklsAURhzRvo6+Vms6vmrXyo9GUDY+6+wFuhiYzKG
X-Exchange-RoutingPolicyChecked: cAvv/ghqP9YWxtfzEMI/+jVYlUl2ruttMAokM0Tu5Mlv7h7YhhUCl8/E86WURXXSikRODM1XKorBols91coEE60EkopGDhfioPizxbCVKa6+Hi0KkGAgGcOezjF9lBcKU5H/uKeI+s5RZUDCRFZEIhBWNVFetkB5GaEiD//Tol4s2Oe4ATLlmgbLa+iKEVnaksm3k11Gk7xJQvBfvMJDZIN+doru/vrWt2ye+7D5YRttX37qgo5MDo8tR8TDomT3I4+DKyVlld5tNXMRjQkMuopiS+Iepdef7t9PHSGadx8rNtQ1EEL00OucSANpjt3erXd790RNw79YWK7oCyY2xA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:52:00.2115
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 484df3af-d481-440d-b115-08df4fbaa78c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000023CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR10MB998087
X-Authority-Analysis: v=2.4 cv=S59MU4sP c=1 sm=1 tr=0 ts=6b0edf13 cx=c_pps
 a=XYu8HXWfxIrayFrXgJv6cg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=ha0agbebZCSGbBvbWegA:9
X-Proofpoint-ORIG-GUID: twOx21xL49FxuAJeMB8WK4_uHqrBmLXw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfXy/G2re6/+pIr
 ye72w6a8WsB4D3Nc1Zt9hVhTHtoOhqRJlienLD3zw6EIkrToj0FmuCo9QVDk40oaa0aH/QtvnEf
 9+lorpgG4VAc7uLtZ6g14qYEU3ldA/kMNboQidPjOBRZ7AfVP732eKF0RAVp+hFyCEOtC+nn4gS
 KRpy7MkXQxIfGGXOO1paornKQn4jxzdJXTFSZ7ayFYuUcbmSIAeE9lSLKRnhQHLBTRqpw4Z6orS
 5EvfNNgKJcUWwEyybt2Bw5mj88yZ6q3v27bUg8c2gUhfEwO+1rsDYQlOLLZD1J4/D+ShCfDT7uS
 9mFCbuDVFaczV628nYG7R6dRGvdKxbhvR857cAXCf673XDmC4xzfl1+zMeug511kNdtlPfq0kZi
 E8M9LW17QPBM4m8jaUBW4HPanKTkkghmC7Qsk1z3Z68laBXnT9jn66V0HGMWJn6vkQSoSHmDskA
 i4JgqdL3EJJNWkVKfWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX9VSfYnTfPZRB
 ukOd8kCeZO+6hE6U8hWISIgGJ9BdTt3M8chMqrxBOwLV2UScLt2YsUWbBHZKGEaAf8+fQsrEGNK
 ElIvcHyf7ao/r3ebpzk8u1TqhAgN7iw=
X-Proofpoint-GUID: twOx21xL49FxuAJeMB8WK4_uHqrBmLXw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:52:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20575
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 .../{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (90%)

diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
similarity index 90%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index 3597110c..64beffbc 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -13,17 +13,17 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
 DEPENDS += "gmp-native libmpc-native"
 
 # Look in the generic major.minor directory for files
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.18:"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 KERNEL_EXTRA_ARGS += "LOADADDR=${UBOOT_ENTRYPOINT} \
 		      ${EXTRA_DTC_ARGS}"
 
 S = "${UNPACKDIR}/${BB_GIT_DEFAULT_DESTSUFFIX}"
 
-BRANCH ?= "ti-linux-6.18.y"
+BRANCH ?= "ti-linux-7.3.y"
 
-SRCREV ?= "63ef7e2f5df9b37eb96b346335c01a11d90f7b7d"
-PV = "6.18.63+git"
+SRCREV ?= "7bd96b217efb4bd1b17a8e053dacae92b0621179"
+PV = "7.3.5+git"
 
 KERNEL_REPRODUCIBILITY_PATCHES = " \
     file://0001-perf-python-Fix-compile-for-32bit-platforms.patch \
-- 
2.43.0

