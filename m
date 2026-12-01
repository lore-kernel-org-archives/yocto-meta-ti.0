Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14499.1796141648595261622
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:14:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=KB7jlrxD;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=I9vTXN1v;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6ban281887;
	Tue, 1 Dec 2026 10:14:07 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=lZ52ux+ccYcOs
	vHvWpTxRfZnr68yP16T8tVgD0EwDok=; b=KB7jlrxD4MSWVkhE+VNQFBEvFo5eY
	nj65v8Zcy6GwMqiHTcC2WxmiwU3ZCxGde1X4T9svpbCXEQFNnYPYjkfX3ikzg50x
	+dui1Q2h3RIGNttsfdTe0nohNwmxCZC26flrysn40hTsKwWnbCvx4ydjNkjIuNcU
	gjwP698rh2OHqDkLK2eT6zv3y9lCsezD1dxN6tCaguQVbZz0AKgpRMipAQVUkkqm
	qFqZNH9s/lee2pokOVfQWEm6WWg3YDDAG4yD7DFH1wuahECwEAkdr8Kv0tyeMqJ6
	NI6aYp9T/n0u3j2uIgGSQGxD/XGfiuxJCAFMsi21bgrnOVnB33ifVxtRw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011061.outbound.protection.outlook.com [40.93.194.61])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36bqpu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:14:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wHtehc9MRtRLqwQ725nPpql/gSwtFwgq4BTYe0DZcmIMRx0ZFW/eh59+CCfTPxDd48fYG80UeSJFVGdn/IEmqd/Ruuy75Rq6n4hf5GKY2rcphZ2rNfdyA7aOZDIclaBBojzITBAATaTtUtJ1yPG1mLtNF+fxLcbn+xmliq3qgK6wJ/Bwaf1ItOFeYfu52bTy9UYjpOcmqG1+jEZMrF5oBM6NJyHZS6tTQDXa4tp4mYCOexv/gdCdPjTb9aWYNoT2Gaoi/Z/Ej07IPN/mPXo3+MzOIgqpnvv11t/UePVpAJ2vMjIvErYTJYjJlVotfC9lDcQeRxG5VxmKn7PxjA5Qiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lZ52ux+ccYcOsvHvWpTxRfZnr68yP16T8tVgD0EwDok=;
 b=GIUNK4ZjhK8obBrT/QGBSScaAKbt0i+N5o2snZWV2Fif1313QdRKiAQmVANU8pFBTWAlOD/Xwt3LJ8P3/naeeIPHmC7rqrfQpQU8wRW+vsckY2wazmFvKrayrtbOv3nXFhyo8SRAVGlLc12mnBmnUoFR7s+3Q5PodZlNE0ck7s/aq7iUGfeREwsSKp6Hz3kOn2Vu1+QDlFkj19yg5hR1OPkxcCVwby/AoQRkJHGerzFVDKrBcQxdJPKx0pIpt6HORPLDn9AFX8z3Y/A2X9Fg8IemoH74SHQR6vclqnW5c7JDVbnbFP9Kys+V1qm9LSjHP+9Rk5yoFFp5twuS7r+XHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lZ52ux+ccYcOsvHvWpTxRfZnr68yP16T8tVgD0EwDok=;
 b=I9vTXN1vEOXK4E/HnYB2C9cKRaqprWIjrmrMtqoC4ZYp7VjHv9UkUMg4X8hcJyCazUo7qei0+qu53TCfsom974sH5RroYI4XsaHCOshrXmjzeU9rIaWSx0NBv+fJo53sBkcOxRfyYKXtsUY35BPvcEVpg4g/Pm1V76Mzf1Eb2qs=
Received: from CH2PR11CA0021.namprd11.prod.outlook.com (2603:10b6:610:54::31)
 by DS5PR10MB110490.namprd10.prod.outlook.com (2603:10b6:8:47e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:14:02 +0000
Received: from CH2PEPF000166C7.namprd04.prod.outlook.com
 (2603:10b6:610:54:cafe::5d) by CH2PR11CA0021.outlook.office365.com
 (2603:10b6:610:54::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:14:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C7.mail.protection.outlook.com (10.167.244.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:14:01 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:40 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:39 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:13:39 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GDddZ2758704;
	Tue, 1 Dec 2026 10:13:39 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQU7-0000000HTxJ-2tnf;
	Tue, 01 Dec 2026 10:13:39 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 10:13:37 -0600
Message-ID: <20261201161339.4166714-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C7:EE_|DS5PR10MB110490:EE_
X-MS-Office365-Filtering-Correlation-Id: d3a5170c-36bb-4d51-d1c4-08df4fc61d10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: hunrwENS4VzIct5JXUeArsbI95kmm1MlsGTqgWobRXb4THfiebSKEspkSmOC74nMY6ySZvoSU2eeGFS4ZeAF2oVFcQuwXWN0yeRl2xng4a9R3OlhEUVqUOABPR3qBfWSElfA4dpARCo4qzwM93A2Ka2Ru6JVwuF2s37AK+BGqoQQLlvL3OgGnOxXf9susUHQKRSaXXDHHtvGWAJF/VBhQ0wJxSk58t4YWMmC9A0/VDlGo6kNs9aualvtG8JvQDr1+uArg1WcqvKtQlDBmyRdAJtReWd8BmfT748ZEGXWRC8yIWKKZuy+SoFvWeCCOQaX7QxdN6oXpkv+mNz9vxZAOWb0PHtrNEJc1gl4wE0Qm1wqI4ZotL5jaWKox7sy5fvOywDR/Duw13HMuW0meuR31DaI0mKR9Miq0y/oCE7mdmKI2i9MBkqSXg0Q+bfLMXDMYhoEeoS6le69aTCwPQsRGYksbKQTsWkVWTPNQYVtrXDf4hdhHH4JaRSFi1RtmMpKSKz8oZxeFZ7YpnLpnbQZEBda5khxoQx0hzQJj0upLP/XBhSNbPbTUWkI76T8Php2zBt47ZcrFFgg6P1bLzJ6UYYi/IzJ3DfKfIn7mVo2/FnK2cpSNtCEGNUwS1FmTUMBxAWsRXKahHLcq+4HgNzd/fA/K7Z66BUPIwIYeEUVa4MvDKrvaQ0LNzs6UrDLj8XHJidy48qQZliOsvqx6p5rHA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DHb3SuJPFCaHZ5COGgq3TvL7nlVR/GQ+/TdHOtRmyjZrT3qLS6XkNZ7S5PaRRLS4nXc8o0rOCc4VUB2YQaVQVvXtYNpzQ7hfruvTDO2+dTsMP7zn/nX9R9SNhVtyzmb7ce9ms9q0R/u1Eqm5mCc9+FNiKQvWYpt7dcTBJGqJFgcIhjcLwEBnRzAeAgO7+Ro9WrHK6LL8kc1azGBqGikpdlM1YSInT4FLC/n8FxHkW1FWboQWMMv1BMw6NeHu1acMU/GW+/1AD4CQyLn1+C1TqNZrV3C6/PVhvZlYiJdsUAj1ScHVmP0MB5x2ZnLuTvXoUzeqEYuXZgBPKcdv7qTpSw5G7eQpxzDhl9NGuMQO8aB4qDWN81iSTpqYeKXRE39Dc1EbTuXrtaCPYq3J+WMRd6HgqeGy3khBKqDCz1alP2aHsCA9nyxtCMquZUYUEASW
X-Exchange-RoutingPolicyChecked: g6j9b51SZY69zDZVL2lYbWY865SFhLl7Bpudrz8b+F4heevRX9uE0g021Mpe0kMHETudozLVn1imsGk1OgDRR4xSiXv7WX7fe1PsctCEPsdjU39d09eq7DwI9ozgZCR1OZqw4sSVrQQqjwt9U1NNo9ucIsKEZMftsgVjgDm9enpP5jrwwoIFdN0gZU8C1c3eCvKAWOdCM+HDrYSKHzhyiaZKuZJOVbcxmKTbanmIxfTzBHyn60Oif/PXHZTLoObMa+1bbzetdIW5dLFAHj3NvD26DQETRvlh0mV6lbPQzpdh0PqfnMzAPRLN6DEN5iJcNTubGExENt1h0Mv8nETgtQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:14:01.8703
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d3a5170c-36bb-4d51-d1c4-08df4fc61d10
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR10MB110490
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX6wcA/pWl8sCg
 hTqVFG8PLAZwFnCxWoUaovmJ4nQ5vSwxAq3E4BjreGmQChFt2NEIJXBqy8nEAGQW3wkKcfWkMsf
 cdrbGEN6IdX7mhklnDAUpsCrFdJw+QIU3K58OnacOc+PWRkE/cM/lB2ew7BgydJp2ZbUKubagiW
 5ljVNezTMA4bS31t1Kem4dnpNK4Uk3KcW+UuuXpJc/viKaZfjym6036CTGQPY/87j0PF5MsuyNK
 sC2Zy9DrE9RkJOOdCdMETaWC2nbjoFnbWmnXNik1NoKh00Oc68/AtHXTVpCZty0iFSWiUIBhDnN
 Jw9rhqAuENghX7Vckv44g+gGG+miIS2u9WNc/rgVyyMjYT2HNvZe9SYZU7qci21fCk3he2MpiZP
 u6I5Js0rY2IT4IWDo4qXJp/KRhSBXFuuihg3Z0CUvi/cXFdspoKuGnXhgFrGLBj/PxT6+OjTEYs
 So215AwN6rEs729HFfQ==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0ef24f cx=c_pps
 a=k4cRz1n5LqTufC1gTxF42g==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=IU33DywvQZjiyPZwpUUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX0dlw6TIYZyYh
 x+U8v7JrXy2a/2cxfarJnWnEWbo0fk/KyGnMxlJsfXpCBUggOjIUdQwsW1mEKOVWVsSJaySM+t2
 s9xv6H4bABz44uM34pC0/QudUIY+cbY=
X-Proofpoint-ORIG-GUID: Y-q0HmdibxLr0wr7cCAyvF2dYzV__-a8
X-Proofpoint-GUID: Y-q0HmdibxLr0wr7cCAyvF2dYzV__-a8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:14:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20584
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v2: Add mising defconfig files.

 .../defconfig                                             | 0
 .../k3/defconfig                                          | 0
 .../luks-ftpm.cfg                                         | 0
 .../omapl138/defconfig                                    | 0
 .../ti33x}/defconfig                                      | 0
 .../ti43x}/defconfig                                      | 0
 .../defconfig                                             | 0
 .../k3/defconfig                                          | 0
 .../omapl138/defconfig                                    | 0
 .../ti33x}/defconfig                                      | 0
 .../ti43x}/defconfig                                      | 0
 .../{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} | 8 ++++----
 12 files changed, 4 insertions(+), 4 deletions(-)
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
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (90%)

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

