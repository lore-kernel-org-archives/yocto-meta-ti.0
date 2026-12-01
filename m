Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20628.1796155608093504294
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:06:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=oLuxnK2l;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=lFG6LjKc;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0DIK1005735;
	Tue, 1 Dec 2026 14:06:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=z0zU1DvMXCTwF
	6atqgDuehQywJFxJ4iqU5yjsvrHWDU=; b=oLuxnK2lHw6fmezCBNeKT2oIqu8hW
	yqRXrn0NzWELRTJh+Q1VeauXcp4/IXTc4Syx4JsdQMCVVf3Ga+Dv8QQ/93YihO1K
	IkB3KH9SxxG00Yib3Vh23GPTYpNE/0J2M6VTmGPCAodA2JJZyomb9MhybfDyY7kF
	aoUH40n+nSQrAuTfucNhGdDybm93yRXQmvyz+CV6qGVnvt7ZghEjHRVfc4f8Zf4y
	ji8ywinpHJydVQZKSz7dMj2SNrl3UpSjZfMJVsAFsMXcIcbWezy34Q8O357bEMJi
	CtO6YJyLorHv4+DlGWce9MvDspstA2YnoxM0UsPDxaLG8dtfHnZDu32HA==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010063.outbound.protection.outlook.com [40.93.198.63])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j9tcvky8p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:06:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cgfSltL47RgUz9IzQdodruqXgrH+FkOza0962tMidWnLA/IH8bvT0eZXmZnH0S/86nUKCHbKpAZhEGiolky/dakbC49W+zxte6D2MXz1DQmdXNxwQK02TenJl9TL//qYllx1HXNl3OZrrIIOseNe6QOlTM09ayVJiPMvBWa6Qo8rRCa4glJpiKjDoMabMHGINP61vKx5yDXcpj2SwN9C40IeRKIstY/uo096+AoQIdkkss14y0u2Z5YWgCR8U1XmhTHz1/+FvqOf4AE7SQ2kMYEQMMo4SS/UrHYa5jEHUn9sR00VGh9Gf86corUAbHXKWc6MnWWX+SNUHcREXjSLEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0zU1DvMXCTwF6atqgDuehQywJFxJ4iqU5yjsvrHWDU=;
 b=ho/KrjhidslJZTEa6dp/JeO9uTlNv/Ut3zvjVRr4zuQiDmaQ6ygsyJc9s08MqH75v6fhOqNZGhL1NFIk7bCaeDykIhYx+KN0KsgW21GQHBNyZdF+epekDvZ5ThveSoLAWmjmIpmRNOEdDFw7URAaoXRLYvKwp9wN86gqI4op+Pmt4ysTiW7xes7LSUauulWKpzo+OOn9L5uIwBJtDy3n6IC9vL3yLReCRlmmauk0lEmfICrjwgq6QZZbHtaUPUe74vMCWeFvHAWYNGWe+OxVyaNn4Ixnz2HO87ORTBBxm1yM9Q5ex2c3nCnTNd4n5QdgvRiedlMCtn+2eeia21976A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0zU1DvMXCTwF6atqgDuehQywJFxJ4iqU5yjsvrHWDU=;
 b=lFG6LjKcSLZ8SkjhfGKXNT1Sm85e3bSHP6ARWzs4d3GbHkO3ybOQAOtW/cZRPnX/t/LpMsG9SISReKo/7yoTRL52SsfNnSJQcKFu7s7f103qG41kKyeKYHRzUCwHqfHGfQc4Rwpjoh5kdqeAq1QZhdc+ZUrQXxZy8tXxoXQuLBU=
Received: from MN0P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:52e::31)
 by SN4PR10MB998062.namprd10.prod.outlook.com (2603:10b6:806:1ec::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:06:42 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:208:52e:cafe::9f) by MN0P220CA0002.outlook.office365.com
 (2603:10b6:208:52e::31) with Microsoft SMTP Server (version=TLS1_3,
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
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:06:09 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:06:09 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K69Ub3120453;
	Tue, 1 Dec 2026 14:06:09 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYU77-00000002zmj-0KCg;
	Tue, 01 Dec 2026 14:06:09 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 14:06:06 -0600
Message-ID: <20261201200609.714145-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|SN4PR10MB998062:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bfca1f5-7409-4008-5ae5-08df4fe69de3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: SoUegfNkW+GE1jM8RlzuXIRLDYSIDM1h+FC6xBFd4rkpyMjbnZMNJUO9H3PkSUeGOxb6OZ/6NFiNfMf2vEjgiU1vQtULRI0eWBDyqAvvaXVhhpbz2tbhyA58UZm+b9GVU4fCEZ6gtH2jTqyl2mlygon/uuIMQpZkUs60UUKBJbl6IEPT1W1ZrdwtLoT93Mu3HZC6NxDWcattu6r0N2H0hQPj+cVJpE6NQIXekNOBDWlnUv91TgC3s0qmIMMm0GIlZLx5faG9z7le84J0eAoUCQT/UM9kGTIkzPovk1uG2nFUPmuSBbNCXoNBVEalX64E9xxJVAg307EaF2q4cY1j1iheLEJAfG3o9UEVU47vW0RW+VpgLRu8ChdzHqBi5UfEX5DOTZwV3gWcuEGmjk5rxYxhoAdCaCBtOpLTDk/sOwMBImOgpqdchoYt00Y8xOpjYzfgsR+Stk31ZVhwlEV2koMk235AVvveCwk8cXzPtzHQQagnD3lOKtXTghJqGfp+gSprk6glIl1whMqBIFLBrdKKS/vC2ikW6doC0mFVlvQqdMaRP9EsSLlPUpVq83euFqdWwftNbjSBegHFsyAT8whsVMAeW52DFEJA3j+VpZIg5+kWUV0eYtbQynx1AEsstHuANthzPyxb4aTzc3QPAqXx5dRrVjk7EiMD4icWR1jsl46PHf9e4PY7qAeUFVO+hCOsX6Sxp73bZB+AKKss9A==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ysyzRI0WhIB7tcrRYAWGgtmBYqo0guh0j+We72RhjhVVR0Pt+9Yf82YClbXWVOd1Kg7OXRau300Nn1IZM7PsTCgzYI+rAP+kY38E7HANJ4zx6Hk7pugKNSJ0W9M5e75lvMsBN6mjn5exjfWVHa8Cogfl3/R77RsP5elyVc+03rAz4Q1BF1+MZffHdMxKb7e5tLi32OzYy8Qh4sJwCtJf7ExWR/X4qBadVwFu9EWWyqSAHlNWPkPufwMq+J51vKk5Ww6gMt9RT4/uoEo09bvB2IxmJcqwm/hZfyIoQo4AyOPg4oLKb8vVBLRbKKO7cOkaqSJleihVUNxEVUgt82ZFjsEOiioBfJ4cKYK2OPvUgpSzj+vIC5nXuCFbnagR6s1qJhUL1sFdxomKOyZutRqZeA7BQY9qFcm9jUMbbghWFeSd0TiKqOk/FeWOtaEZzlGp
X-Exchange-RoutingPolicyChecked: UboLV9CwQjzLLFp2NxrNepYBXtEjXgOJxCpD7d01U0cXRcLG4QBuzdktDCxxkJL+GIr8OQRjeFe0vO9w5ycUKHqbEtgtpZAdvuG8rwAtvmwooc2NAzRqoINEYsPG0Nk0utmWfAKOklLwEn7ZSs5CTaCB8u+joYS0p5I17rQq20ncL81TjJj9f+Jiq1K92CrCtqZlkzoR1wqigBalEa5Gz0MA75r2msd63DRtl2lE/nOWKfNQCSs3G+j3jg1MUSlnvhjqkQmkRABKRgsWEu81/m+TcW93+nnv7xHRCymRHNNlZtaJxnF2gM/u2UVES76vNU2/IcVNOPMU34alj4TrNA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:06:41.8667
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bfca1f5-7409-4008-5ae5-08df4fe69de3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB998062
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b0f28d6 cx=c_pps
 a=nBoeifw3k4y6eW1CqgP3Vw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=DGLvavrkCpSNKidogjIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX24yWMpw5UGwV
 UdZ2Y/oK6anQsHJLzu+LJarzUyfUjLDg29QjFWBzkbo3TnyR0kDJVqshdw3EvE0IS+YxYtpJbFq
 rWEMAB1VCHVDon8W7vUQyVroAArsUVA=
X-Proofpoint-ORIG-GUID: ktSlVvoGD6yWjS2oyzdKh4E5gV_2DC18
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX7aBacCCyCRf4
 qqiJuJTII2ZfXnDE2A5NzpSbFs8an0w9a+UbfLUQbUZNLjd9IAgBD1DSCGv7nEZhtvQmb2vl4KD
 O86d5AzRxQdnVIHySRkABTLO1XuwnQ1w/5uXPdg7V54WWpGrlnpfHSaDcARf+dqj2I0ffJkPla9
 1OvyOisvO59oyGjofX96ZrVdz272PV9PFfqw3QGEKYPRoFCzw0moD8AZ4dNJIjdPgW3Z5hr1yrH
 RXNcy2zs3F/gHmrc4eSEUCMzGV3xWKEvJrow+cr67FJserIn2D9GHRi2GiJBNzQWZSK7i1x9WS7
 WpEftDJHzQbwIEx1GxvBVkU2pYz8un/9TuiOfartnTmayy8pgGFx7ajbK/5FZATFoUaeeUUkF56
 5uzc/T71BY+VNU8hJs7MyYrpwgXGqxNbzaYPM7rgCs/y0BbaVji0lh4yAT4+1bSJ7IJG9ag55SZ
 3RX+eLm7V96gA+A0+dw==
X-Proofpoint-GUID: ktSlVvoGD6yWjS2oyzdKh4E5gV_2DC18
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 clxscore=1015 spamscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:06:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20592
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v3: Add mising rt recipe and remove patch that does not apply.
v2: Add mising defconfig files.

 .../defconfig                                          |  0
 .../k3/defconfig                                       |  0
 .../luks-ftpm.cfg                                      |  0
 .../omapl138/defconfig                                 |  0
 .../ti33x}/defconfig                                   |  0
 .../ti43x}/defconfig                                   |  0
 .../defconfig                                          |  0
 .../k3/defconfig                                       |  0
 .../omapl138/defconfig                                 |  0
 .../ti33x}/defconfig                                   |  0
 .../ti43x}/defconfig                                   |  0
 ...ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} | 10 ++--------
 ...inux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} |  9 ++++-----
 13 files changed, 6 insertions(+), 13 deletions(-)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/k3/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.18 => linux-ti-staging-7.3}/luks-ftpm.cfg (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/omapl138/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3/ti33x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3/ti43x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/k3/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/omapl138/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3/ti33x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3/ti43x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} (55%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (86%)

diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/k3/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/k3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/k3/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/k3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.18/luks-ftpm.cfg b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/luks-ftpm.cfg
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.18/luks-ftpm.cfg
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/luks-ftpm.cfg
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/omapl138/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/omapl138/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/omapl138/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/omapl138/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti33x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti33x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti43x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti43x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/k3/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/k3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/k3/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/k3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/omapl138/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/omapl138/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/omapl138/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/omapl138/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti33x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti33x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti43x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti43x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
similarity index 55%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
index e817b530..e5c3ed7a 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
@@ -1,15 +1,9 @@
-require linux-ti-staging_6.6.bb
+require linux-ti-staging_7.3.bb
 
 KERNEL_LOCALVERSION:append = "-rt"
 
 # Look in the generic major.minor directory for files
 # This will have priority over generic non-rt path
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.6:"
-
-BRANCH = "ti-rt-linux-6.6.y"
-
-SRCREV = "c79d7ef3a56ff61dd83d5527520b419a4f0e32e2"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 include ${@ 'recipes-kernel/linux/ti-extras-rt.inc' if d.getVar('TI_EXTRAS') else ''}
-
-PV = "6.6.58+git"
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
similarity index 86%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index 3597110c..43793090 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -13,20 +13,19 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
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
-    file://0001-perf-python-Fix-compile-for-32bit-platforms.patch \
     file://0001-arm-Remove-build-path-from-generated-mach-types.h.patch \
 "
 
-- 
2.43.0

