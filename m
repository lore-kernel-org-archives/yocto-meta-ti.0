Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4461.1796376911608144198
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 01:35:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Y+1+r8i8;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=YTRxpI6f;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: danishanwar@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B45LC4m3085523
	for <meta-ti@lists.yoctoproject.org>; Fri, 4 Dec 2026 03:35:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=47bmi2PI4HKD0
	iLkf0m7L/122EmJ7XUxt8D8M3n5rJk=; b=Y+1+r8i8VbpGoAjlFu0KNmdU0p2Lo
	iDbGAh4ows/4o52xWz8kaiHCQFf0Ml5yZuUS0aAVBH6pFZOjRQHoA0w/ZFdGW4sh
	mk2MK3Q2DJY17G1MiV5t8XISr0d5RbJo6fCPkmST8C6mdWqXiJsaBIUWIPxb2mOK
	8yaAT+ElwEK8g6GzQZM9jbZInsglDM2K6IpPo8g0jnAThHOxN2Qih+7+C/d2FkAx
	TB0wLp9wE/Upst+LwjP6V67lcSSXQnTPIcKyjoaJCtTs2AnFvO4rEpxigzU3P6WF
	o5djfyADy/mrgayL8X78ELuHUw9yJSvDobqMYet3cCUYmdBPdAAXhxjUg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa1130u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 03:35:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5YhXhuDzzBZySr+J1M4PsMTJt7Q2eqvMhc3njj930DvpBI+Q7XgQXHN0UUQRersx2cvNbNZPgzMjlh8y1wpmH10eqakPcJRifeaBiqIYBPKUdrGReX3UmQBy8FpcNlEuAwWBkNQuvEPnA0EPb9XnD+oL1Cqye1UuIl6TdL+J7o7KtKwGbOAXq/vqf1df3bH+0QdSkYiDzZ7h5untfS301QB9Ll3Z+n1dCZJ4qpUHIkHiMzDeYh6Q9lPXsXumU6ggzFxRIcOih40O97b+y5EoX2PI8ZT4JvIwAiPksDIdB+rkfH9pZ+UrxWNrjsiDtI25taM8FL3+/v5gbmqQYX4/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47bmi2PI4HKD0iLkf0m7L/122EmJ7XUxt8D8M3n5rJk=;
 b=cfFraHaihHhsJAMeNyFrajFy16w1vcKUOlHn1BQLmfMl1h0mbSj6kAiMJ2MHqvkYkCBqWteqplKz6ZUNKyBS8lslgfo9YvKGm40ENcO35vVAYJJzHCvWT2/dB54dOAONjHd/G8xMOyEK5hmkbvRY/X7pnJVUdbv4RGEDRFfVSgxHSuuJFO1CahhLEJ/4Ird6iOfxn2fG+bX0JxjL6imVlc6qtl5Py1wbK/u5GN2Vfp1GY3HqRxhg0rNFxcqTwLFryMrH1eheSqhYxeI8iYQgwcP24w/QXKev3zrce9Pzd9tucNrMBhYgBbuZ/YFw2lnpiEqgJtBHTN+KjiZhCMQJKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=47bmi2PI4HKD0iLkf0m7L/122EmJ7XUxt8D8M3n5rJk=;
 b=YTRxpI6fBxXfKk4R5oePVTjSTrrbmGyC1D9vQAGD605qBAY1iBbXb4JAy56kDjTMmrfLFTt/mgCJdAu8KstnsPdofCmixWTd2twy5xDhI8dykvPKUIpmz3wt78e+MuEupkOJQ5ndWaedswYLdSVFnaSE28DbCW2wEZg0hEYQ1Uw=
Received: from BL1PR13CA0206.namprd13.prod.outlook.com (2603:10b6:208:2be::31)
 by SA2PR10MB4476.namprd10.prod.outlook.com (2603:10b6:806:f9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:35:06 +0000
Received: from IA0PEPF0000003E.namprd03.prod.outlook.com
 (2603:10b6:208:2be:cafe::2a) by BL1PR13CA0206.outlook.office365.com
 (2603:10b6:208:2be::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Fri, 4
 Dec 2026 09:35:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 IA0PEPF0000003E.mail.protection.outlook.com (10.167.249.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:35:05 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 03:34:26 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 03:34:26 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 03:34:26 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B49YQQr3845583;
	Fri, 4 Dec 2026 03:34:26 -0600
Received: from localhost (danish-tpc.dhcp.ti.com [10.24.73.69])
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B49YPh1005253;
	Fri, 4 Dec 2026 03:34:26 -0600
From: MD Danish Anwar <danishanwar@ti.com>
To: <meta-ti@lists.yoctoproject.org>
CC: <reatmon@ti.com>, MD Danish Anwar <danishanwar@ti.com>
Subject: [meta-ti][wrynose][PATCH] conf: k3: Add ethboot tie-test-builds configs
Date: Fri, 4 Dec 2026 15:04:23 +0530
Message-ID: <20261204093423.3309136-1-danishanwar@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003E:EE_|SA2PR10MB4476:EE_
X-MS-Office365-Filtering-Correlation-Id: d0b571d0-2e78-40a7-a315-08df51e9e159
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|18002099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0C2e4/UDr+nX5n8ITkT9sP7Uyf2572B/Kh1dwYZqVUOg5lT7LQohM9xjv7YxZK1c8bD+hwjWenAjO9Au0pvHkmDJww13XRim+gc3mtsHC2qyre5Sj8dqAIba36NBvfSKsCaCWxgDAJKRrOYevS8aCtRQQVXAp5TywqtjXr66U0+LemIWg3HZEOMYlZII0T7pDrFk4hqNnrjfnpUnDiJ/jaG4quxJ27yT0wKq8GGWDkJTLSzaO2JA/12lTFWron0QCYUNKS5/D549AUG+tSnVyNhl9wjkUiQoAnqucfeRgmiAMk0PnlMiPLQygm/d5qm9CGLHsUCdcAeMJzO+IJqC2CIVprnnuz0MK/gBMtgM+ZsVCHzlkKZNKJFSELJxRsKMrWjUmu0AlwMlt+wFYVMTpGTC0n8W2s297TF1NsAMWaNYMZNIJUODth5buRDEQSIxgDV8ARPb3hTT1E0VfULAsyPepnDcGxx/LvQkfo1jX9KG2cvoRDWeeYTf7+xmNgNuaCmfZCQ/5GUwIWvU6bjuDpsrJfdTGQA+ikZ9lARYDrjN53OEYg6aEcI8M8muF/SrOaXZ2Ek+uOHcHUkA92J/TMc2O29G55qX45YCZH6Ep7TNejGAoJgzHreYZcRJx7nqY++0zVr7RNURq1Pk4jwFBnSG+XZfgPW0x+ewi+v0OXJdIJ1etxnByHI6/vPtJ0/eFbzuN1MQE/DcsiJqVuQSLw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C7cAJJNOPRyOqZsCux7E59kLHr5FR6krzdyFpQjNX5WZjue++adbEkwbxjk5Qa8SOdWqZnpVb+IghPsLym+PoXmBWvzuYoaI2QB3lT828PkzA41MakcMMeFrUi4nrleaZrqSepYyVxJayOBSOKWIYhkAv7XlIUe9xePXZYO1JolGwSGjAClKKxakItmu8mME0L4QM/A/wpxdScgMUo8ewqqzOnm+FWoA8563AoVqIyzin1VYAvVLpma7qUoflH5ATm9cHC3L17rf/yOIzQIU6Jr9nedA4WocSryqBQ2WnMnk+ZWEDtXt0eqqcQSca6uQd38wAUB7kOuLVc7r9ZDn5UB4gQZgvcQL/ec0LqR6Vjy+kKPavrOIlYgEDCFRnH31UvIi4FOTYIkuW9auvSPJGSnEHncFMRKLHHp3nvrf0KtbgBAxWyH+tiVzuFTE3oKt
X-Exchange-RoutingPolicyChecked: mh0O2YIpRNHIci49GoYPh2DD7y5Zeg24aZXQeg/+w90gqStBoRNJw78sIOf19u1VPfsJAxr+k6G4Cp4IE1n5yyldG8UpIRhgJFUqP94xe8Da1GQsE8oB9SZ+NeoHHs9fS2oi5dWOkGe9Ttzp/vqxSPby+n17DjHQrBDBPOxmE0JCT34/9VUfHGEpmA0bNBDclTZc56Q3urZPintr8LyEadk0a2kTDlCOVADK1UGskcIPpC5MqB4YrRPM7KJuvEvqUKfjJVR5YAcDg32NL+VSUycQB7enaIFdBg22KyHTmZdEU7Ra7VMBsXsO8MMHyO3w7R8hDTIksevMlCTUxxCZFg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:35:05.8656
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d0b571d0-2e78-40a7-a315-08df51e9e159
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4476
X-Proofpoint-GUID: PhR4431YWo8IbRuy1UMGRUPJO5gyDOnW
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b12894f cx=c_pps
 a=1t1hxDBgkqdAqWWjFE2LMw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=tajRQIKl8qO2-rp7ZUQA:9
X-Proofpoint-ORIG-GUID: PhR4431YWo8IbRuy1UMGRUPJO5gyDOnW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfXwftSqvtvGD+p
 v1LBpf1ZLddh0Wc/JC8wm6czylWlBVFnoo+C0YnmycMMXusiBM3ZcfdradpCVjBGHTCco3xgLXi
 VyMLMgYCqXU01RUC8vl0AqzW9MXv57PMC4iODn/A3HHirJ+uxImSLWEQeo7/jjtshddvK6JatBC
 VUkXz6Xc1B71ppaJbzPO/+GcosprCV37jEb/wLBsq1fGth+cMs6avFhuewR6M+FqLfkDqA4RzUF
 1VPMg8JmOqMMJFo5W0BV20VGJk5Z+DjE8wHecQUSFdB8pLQLRSuBpckgGiWhBVLAbOOjTTZZhij
 25lzqBmzmR6ve2iKtAJqJsAmvr8ROMQFUezWrA446um814ma/acF5SnWqV1iDLZxn0c6Tp8EPfd
 8Uen9v9bFcFLPujZelZImZiKcuWkn/KKt0CbMjFUvBClyw50bXOOE6y8eOQxdMfY/XJvp4jqJBG
 VQSg2OjW/sfhK2R3Ftw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfXzR0JhZIGy3AJ
 zRDOUCEwSfuKEdCVl3K2I3dhivHWPhadM0f7VeuG+ZpGpO2K7z8QhkuSvxEFrAYIgdD+e/2RkiH
 DAfV4mWPAY9fry+Wmf0+/ZmhXeK+Hvk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1011 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040038
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 09:35:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20603
Content-Type: text/plain; charset="utf-8"

Using the UBOOT_CONFIG flow, build the Ethernet boot variants of the
R5 (tiboot3.bin) and A53/A72 (tispl.bin, u-boot.img) U-Boot alongside
the main config when tie-test-builds is enabled, the same way usbdfu
is handled on the R5 side.

Covers am62x, am62x-lp, am62ax, am62px, j722s, am68 and am69.

Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
---
 meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf   | 3 ++-
 meta-ti-bsp/conf/machine/am62axx-evm.conf        | 6 ++++++
 meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf   | 3 ++-
 meta-ti-bsp/conf/machine/am62pxx-evm.conf        | 2 ++
 meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf    | 3 ++-
 meta-ti-bsp/conf/machine/am62xx-evm.conf         | 6 ++++++
 meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf | 3 ++-
 meta-ti-bsp/conf/machine/am62xx-lp-evm.conf      | 6 ++++++
 meta-ti-bsp/conf/machine/am68-sk-k3r5.conf       | 6 ++++++
 meta-ti-bsp/conf/machine/am68-sk.conf            | 6 ++++++
 meta-ti-bsp/conf/machine/am69-sk-k3r5.conf       | 6 ++++++
 meta-ti-bsp/conf/machine/am69-sk.conf            | 6 ++++++
 meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf     | 3 ++-
 meta-ti-bsp/conf/machine/j722s-evm.conf          | 6 ++++++
 14 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
index fb2fa7cf..e3d1769a 100644
--- a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62ax_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62ax_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62ax_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62ax_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62axx-evm.conf b/meta-ti-bsp/conf/machine/am62axx-evm.conf
index db409e5b..3679966f 100644
--- a/meta-ti-bsp/conf/machine/am62axx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62axx-evm.conf
@@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am62a7-sk.dtb"
 
 UBOOT_MACHINE = "am62ax_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62ax_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62ax_evm_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
index 292b658b..79472e0c 100644
--- a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
@@ -12,11 +12,12 @@ UBOOT_ECDSA_SIGN_CONFIG:bsp-next = ""
 UBOOT_ECDSA_SIGN_CONFIG:bsp-mainline = ""
 
 UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
-UBOOT_CONFIG:prepend:tie-test-builds = "usbdfu "
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot ${UBOOT_ECDSA_SIGN_CONFIG} main"
 
 UBOOT_CONFIG[main] = "am62px_evm_r5_defconfig"
 UBOOT_CONFIG[ecdsa] = "am62px_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62px_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62px_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
 
diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm.conf b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
index cbae21c4..c9b563e5 100644
--- a/meta-ti-bsp/conf/machine/am62pxx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
@@ -35,8 +35,10 @@ ECDSA_BOOT_FILES:bsp-mainline = ""
 
 UBOOT_MACHINE = ""
 UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
+UBOOT_CONFIG:tie-test-builds = "ethboot ${UBOOT_ECDSA_SIGN_CONFIG} main"
 UBOOT_CONFIG[main] = "am62px_evm_a53_defconfig"
 UBOOT_CONFIG[ecdsa] = "am62px_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62px_evm_a53_ethboot_defconfig"
 
 UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
index 9c8147e8..6b707007 100644
--- a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62x_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62x_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-evm.conf b/meta-ti-bsp/conf/machine/am62xx-evm.conf
index 5f75943c..9eaf1a99 100644
--- a/meta-ti-bsp/conf/machine/am62xx-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-evm.conf
@@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am625-sk.dtb"
 
 UBOOT_MACHINE = "am62x_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62x_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_evm_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
index c65c624c..46a13e3a 100644
--- a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
@@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_lpsk_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "am62x_lpsk_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "am62x_lpsk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_lpsk_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
 
diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
index 44fc82ff..10f5e01c 100644
--- a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
@@ -27,3 +27,9 @@ KERNEL_DEVICETREE = " \
 FIT_CONF_DEFAULT_DTB = "ti/k3-am62-lp-sk.dtb"
 
 UBOOT_MACHINE = "am62x_lpsk_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am62x_lpsk_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "am62x_lpsk_a53_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
index 4637f7a5..4cfa6d56 100644
--- a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
@@ -5,3 +5,9 @@
 require conf/machine/include/k3r5.inc
 
 UBOOT_MACHINE = "am68_sk_r5_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am68_sk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am68_sk_r5_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am68-sk.conf b/meta-ti-bsp/conf/machine/am68-sk.conf
index feabbfd1..59e9c0cf 100644
--- a/meta-ti-bsp/conf/machine/am68-sk.conf
+++ b/meta-ti-bsp/conf/machine/am68-sk.conf
@@ -21,3 +21,9 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "am68_sk_a72_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am68_sk_a72_defconfig"
+UBOOT_CONFIG[ethboot] = "am68_sk_a72_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
index b989cf98..3d653592 100644
--- a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
@@ -5,3 +5,9 @@
 require conf/machine/include/k3r5.inc
 
 UBOOT_MACHINE = "am69_sk_r5_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am69_sk_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "am69_sk_r5_ethboot_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am69-sk.conf b/meta-ti-bsp/conf/machine/am69-sk.conf
index 3785dca6..64758b51 100644
--- a/meta-ti-bsp/conf/machine/am69-sk.conf
+++ b/meta-ti-bsp/conf/machine/am69-sk.conf
@@ -22,5 +22,11 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "am69_sk_a72_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "am69_sk_a72_defconfig"
+UBOOT_CONFIG[ethboot] = "am69_sk_a72_ethboot_defconfig"
 
 MACHINE_ESSENTIAL_EXTRA_RRECOMMENDS += "ti-eth-fw-j784s4"
diff --git a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
index 3cb95142..b3ab772b 100644
--- a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
@@ -8,8 +8,9 @@ UBOOT_MACHINE = "j722s_evm_r5_defconfig"
 UBOOT_MACHINE:tie-test-builds = ""
 
 UBOOT_CONFIG = ""
-UBOOT_CONFIG:tie-test-builds = "usbdfu main"
+UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
 UBOOT_CONFIG[main] = "j722s_evm_r5_defconfig"
 UBOOT_CONFIG[usbdfu] = "j722s_evm_r5_defconfig"
+UBOOT_CONFIG[ethboot] = "j722s_evm_r5_ethboot_defconfig"
 
 UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
diff --git a/meta-ti-bsp/conf/machine/j722s-evm.conf b/meta-ti-bsp/conf/machine/j722s-evm.conf
index 8d69a23e..6df44eae 100644
--- a/meta-ti-bsp/conf/machine/j722s-evm.conf
+++ b/meta-ti-bsp/conf/machine/j722s-evm.conf
@@ -16,3 +16,9 @@ KERNEL_DEVICETREE = " \
 "
 
 UBOOT_MACHINE = "j722s_evm_a53_defconfig"
+UBOOT_MACHINE:tie-test-builds = ""
+
+UBOOT_CONFIG = ""
+UBOOT_CONFIG:tie-test-builds = "ethboot main"
+UBOOT_CONFIG[main] = "j722s_evm_a53_defconfig"
+UBOOT_CONFIG[ethboot] = "j722s_evm_a53_ethboot_defconfig"

base-commit: 4b52aeb056d58286dd9291be026634b8de134377
-- 
2.34.1

