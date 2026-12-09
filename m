Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13555.1796832858200388807
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:14:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=j5CG3VFH;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=DI3S4gce;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FfcNF786582;
	Wed, 9 Dec 2026 10:14:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=RxV09+zN13rhbK3gd0OYCIq1NB9rnV+nvNOMXTjU7
	YE=; b=j5CG3VFHf1n+hjIxAOpaxfbnu6yD1MMbgyO7XzMYpg5jyDv5HfA1tHZ9X
	cHoU7+dT/jGSRlqjE5UIC8SSLG8x7ray3Q5sNtXoT1wUiQCkoZO+ogRv1Sq9sPjp
	qHtwak0OhVlhz/b36rRhMoRQLZNWYxD8KnQxhM/6xOkDnKFoi286EZCSlk7yFJfm
	aTCEdzSDZ6ARQahnP37sEn4zblHzy/MT1CibpIaqB/8kwEgAG2xwSOK/d75b9HEZ
	0cHjiLGokIZSUd/2kVVzwMTgQL8epIS3vBFdoVBnL1ME/KTOox3A7MyGWuHBU9sG
	NYUcHO8f13nAKqcZjDFNM64XbtO8A==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jeur7vrrh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z/jFZe0kcGvBn6TlQF7c+to5GMeiTTRYztvsV4HPlhw2M6YiVWNiv0/dPc50ZMO/gGP6mqVPfko+cT5QzTnYlgxqklDXgmeJfezyHyPsDj9KtmarvppErvw7IzNxPr0/HLZCKu9w8mdt8PIolVogZYckN8qu3637QhcePAuwOWmj1zo3mhuceBU5X5liujLVnPVKiLjTpNjyxGS0W1AiF8+FHFHJdU5JxMjS6PX0MOdtxcSfJdlPStahmW7Ky5wcmDL0BMhNPEGkLV2OGVM8g4EaM4vYUBkWw9FyfyhrXG3vgC+U2PfMAVNEA0yfZIwzUXUSBJ0fpRndILRNtajCbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RxV09+zN13rhbK3gd0OYCIq1NB9rnV+nvNOMXTjU7YE=;
 b=Y7fZTpECYHGaxky2+MdZeDEa60RtsUBPsRiEvA2bCx3TNYp7IVqW0/ZVtUluQKI2gP3JN1Rxt1gN22iCaXdFP+TzW40Bxh0WTPr41+45wvqryxx8bIJSqRUKj8sel6PJeb2jc/eZyZ73L2tg2c48kVr9xapzWJ32yhsO65oly4fMNvAwKPJPTBLVr0s6EFOn+xwW4odYpF8XnCUTcuq2pacLUfp/C6guSZHIYiww3CrF27KmnYwhjVtpk/XyzK4bi4+QrvDge73bnRZwYucTiLP3bZpQhYfPJ7XMIAGfF+6ih8VbqjQIx64iVnHV5nZ1nFzhvt5l8tQwgK0mxhcZug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RxV09+zN13rhbK3gd0OYCIq1NB9rnV+nvNOMXTjU7YE=;
 b=DI3S4gceMIscSgIV3iO4aoScdsyfp/pnk48uKwwUo/tPTFUlL1b2R+VmCp+qB1Mww0cNDg2fJpOrXRVXRQ+6eWcH93bEc5ZGKy80Cjoa/VnIG3JpnViazqiJ/wSOfhXurUn0C4skT6DKADew4vjDsyvqFk2YF3QNw1ObwPi/FfY=
Received: from BL1PR13CA0073.namprd13.prod.outlook.com (2603:10b6:208:2b8::18)
 by CH4PR10MB8145.namprd10.prod.outlook.com (2603:10b6:610:235::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:14:12 +0000
Received: from BN3PEPF00022BBD.namprd04.prod.outlook.com
 (2603:10b6:208:2b8:cafe::73) by BL1PR13CA0073.outlook.office365.com
 (2603:10b6:208:2b8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:14:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BBD.mail.protection.outlook.com (10.167.248.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:14:10 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:13:13 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GDD2E3564221;
	Wed, 9 Dec 2026 10:13:13 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbKI5-0000000B01B-2HSO;
	Wed, 09 Dec 2026 10:13:13 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v4 5/5] am62xxsip-evm: Fix default uboot config
Date: Wed, 9 Dec 2026 10:13:13 -0600
Message-ID: <20261209161313.2621647-5-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161313.2621647-1-reatmon@ti.com>
References: <20261209161313.2621647-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBD:EE_|CH4PR10MB8145:EE_
X-MS-Office365-Filtering-Correlation-Id: 1882f583-2b6e-445c-d79d-08df560f757f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261026140227099003|261102123227099003|10067099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|18002099003|22082099003|56012099006;
X-Microsoft-Antispam-Message-Info: OQHpxdsyTkJuPpuP0Evj7pJYDZ+oMKea0PJa4loA61+OMoi7P00RYzvnH8BXZFxke7BtENxRpxfNmfKAUPquSiiFyHuLNyNyIjciId2ydnNgt6Pc7J5yVdPY3C6v/rPCxt98GmSvqWi9WPnt/yMpJDl3USh8Aw8MibhxC1fjTRZkXiAngMwSnj5R0ep/r4xHtLsNyim55FotbwygnOlX6RG0SL9UvYcluhJ/8cwUdrOMGcSuD5DKJuqsQ8rvdW6tvdRtyTPeCjGcv1A+4S+FhJChKnVGX07rO9y39HlAG6Cdv0hNQOKfsoQNMcoiE2G8YmOZh9zXuoacIQepMjGocf/eM425uXqmebzaEMGoUwkSrIzImmfmTqqHw0yExnkUgNGKONa0tfuCEwWK9dmcHlxYkhNRuBV+8/3zFQUcwbwZEDAkDPKVaJHKKO4gHaDU3IH/QaduZ+b17+6812rSVr1Ash0d7/Cvam3tOYlGzEpy4hxH6Jh/spUbMwvsJRHDPozAl+Cs+v7tvJCyIXfxkFh1vu8dH7qayzyuO7+113OjNQzcy8IbCIWIcT7vpBRUdpyNQq1BhKJ46yYYD0oOnWhFoFljx25nXrK2pPgCABB6bGXkZNxcehacOGwl81Oh3Lp8YyCHo7G6Mp/59/+aJ0Wh3aE3awZzztKS9DBL76LpLYg9KJW2aLwsXDk8RJz3BANSHqTbqnrb/yLgK6J0Ig==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(18002099003)(22082099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: td89hD41zArdaZ/+D173DKS86lmMk6z4Pvm/EKo7EkFoCKp4/5eAbCZM20jn1f7o4xYHq6TN0jdYZTSUhyxEzXyoQjWRzJkuAu4t2SA/1B9CJ9is107RtcY8c8yeZeGh0JbwbH9eBvKtIYZIs9REZTyBentq0O7pIPbVUxfeAZIBxBPm0q7Tx60gmPB5QetbwiIiF+73jDEaSNN3eS7qyPm4aV6TpxGIUB6EXagGF+u2WXFQ1wWidI+vP5owMkrI6wH6I5cHM6GI7mmZK801QXFCaHlddFf2EdRatAeUT817DHnm6Dsv8Y4Ppg/zKgHi5ahXgVms5xy5uMOp8nBIfmxJVOrJvnikM/aFbqiew411YNUUJdBtMbSdz2J4ZSEhAA2Xhf++gFto4DOLnBvQpB4T9gIR6SjBpnTQg/xnq3/TwGK4Ir1jbrJeSCrkTNam
X-Exchange-RoutingPolicyChecked: ZeTZ7pF3JA8aFhlZH0W/JkawueTPK15Zj0z3zuPtAZk4J9Sx2pdC+s0iM+ciG8zdvGW+0TyOkVDy8BQ3fA0Bx/jVbKrSUNfFl9bQSm8CsgF1hhr2h6CKvqf65ETHP6nxG/YgTM4jgPhLltyBk+eTs9l9oKpFBNNCTydZ2IVrk2JD58rdnUcO+qidYefDz9/SsBfbMo8LOx62WfDE65eF8DyKOaD04smzq4AhiNkUoZCfB0lbCik8MYYa7BLg+v4gCePVBnFIvP2D/ajVeJGQT2XQbCK28kZCCW6uDN9v6NPBooC4xHx6pQn5V0EXpjn2shY9uB0eEC6B0LIgHVXMKw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:14:10.4580
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1882f583-2b6e-445c-d79d-08df560f757f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8145
X-Proofpoint-GUID: LxFXCqEKaY79MTGG5hVUKc0mKkUZPwWa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX8qZZ6U9h9AKk
 zXc7V34mc2idbPsoYMYNr/LOJBJpv4loF+odJNwMvCxFgRQD5A2iC0baOsuZas1GtanF8rhlkTy
 wJ7dNLsEcD6G2hsZMQkPzpMoNScGMvo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX39GnaMRaD7z7
 ea+0EQfzxYa2IoLWgxto9tjBMmiNCgK58w2yotFH8XoEFEc+FfeeWvd0WqDqlnPRicFRK2Ba0hN
 HO50rJJC2NP7djf3MRjysOcT9QSqPG4uPpeKS8346n+wnUga+ckjVg5Ds4hGdzQfLyj/PKRM5EN
 OEnMdcJSQwpAyA5gydxssBBCvGi7S5fkhX9HDrbNjh+nlTYi9PSMk96OCK3+UynEUZNa9cWe2n3
 rVJS0aSdxEDY6ygicYRIaB3gNUEb5o+Vs9eJlj67mWrO6i0+2VRDWa/LXz8nU3DsBfOutX6PySc
 t7v/ox7lAg/U0JWkCRfSQVa3lvveEstB8+uC5G7l8bVa9OsAwDfcLmq9QjGsgX2+YG2fMEOfdyM
 nxBQHvJRTc2jKiRP3tnmt6mlclmvSDcNhV8+JpE2RHIAlbZqtthV7sAAod9Gn7+Aytm1aaAdkVl
 ZaScJUfc404t3s08i1g==
X-Proofpoint-ORIG-GUID: LxFXCqEKaY79MTGG5hVUKc0mKkUZPwWa
X-Authority-Analysis: v=2.4 cv=IesSymqa c=1 sm=1 tr=0 ts=6b197e58 cx=c_pps
 a=yMiMM/zaslgybVO5xx/4Yg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=iLJNcfKMly5EzqG5wk8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:14:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20615
Content-Type: text/plain; charset="utf-8"

The default config for this machine changed and we failed to update the
default to align with the new name.  Make the new name the default and
add the old names to the older BSP version.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-ti-bsp/conf/machine/am62xxsip-evm-k3r5.conf | 4 ++--
 meta-ti-bsp/conf/machine/am62xxsip-evm.conf      | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/meta-ti-bsp/conf/machine/am62xxsip-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xxsip-evm-k3r5.conf
index 39d63817..ad7a6f44 100644
--- a/meta-ti-bsp/conf/machine/am62xxsip-evm-k3r5.conf
+++ b/meta-ti-bsp/conf/machine/am62xxsip-evm-k3r5.conf
@@ -4,6 +4,6 @@
 
 require conf/machine/include/k3r5.inc
 
-UBOOT_MACHINE = "am6254xxl_evm_r5_defconfig"
+UBOOT_MACHINE = "am6254atl_evm_r5_defconfig"
 UBOOT_MACHINE:bsp-ti-6_6 = "am62xsip_evm_r5_defconfig"
-UBOOT_MACHINE:bsp-ti-6_18 = "am6254atl_evm_r5_defconfig"
+UBOOT_MACHINE:bsp-ti-6_12 = "am6254xxl_evm_r5_defconfig"
diff --git a/meta-ti-bsp/conf/machine/am62xxsip-evm.conf b/meta-ti-bsp/conf/machine/am62xxsip-evm.conf
index 8c5e59de..3ef6fd81 100644
--- a/meta-ti-bsp/conf/machine/am62xxsip-evm.conf
+++ b/meta-ti-bsp/conf/machine/am62xxsip-evm.conf
@@ -22,10 +22,10 @@ KERNEL_DEVICETREE = " \
     ti/k3-am625-sk.dtb \
 "
 
-FIT_CONF_DEFAULT_DTB = "ti/k3-am6254xxl-sk.dtb"
+FIT_CONF_DEFAULT_DTB = "ti/k3-am6254atl-sk.dtb"
 FIT_CONF_DEFAULT_DTB:bsp-ti-6_6 = "ti/k3-am625-sk.dtb"
-FIT_CONF_DEFAULT_DTB:bsp-ti-6_18 = "ti/k3-am6254atl-sk.dtb"
+FIT_CONF_DEFAULT_DTB:bsp-ti-6_12 = "ti/k3-am6254xxl-sk.dtb"
 
-UBOOT_MACHINE = "am6254xxl_evm_a53_defconfig"
+UBOOT_MACHINE = "am6254atl_evm_a53_defconfig"
 UBOOT_MACHINE:bsp-ti-6_6 = "am62xsip_evm_a53_defconfig"
-UBOOT_MACHINE:bsp-ti-6_18 = "am6254atl_evm_a53_defconfig"
+UBOOT_MACHINE:bsp-ti-6_12 = "am6254xxl_evm_a53_defconfig"
-- 
2.43.0

