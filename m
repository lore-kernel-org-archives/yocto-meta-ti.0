Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20369.1796155799387510291
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:09:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=R5cSOvxX;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=RAxp4f52;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0XNx599879;
	Tue, 1 Dec 2026 14:09:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=oer1Noj9Jvk11
	Zu+Ui5Gp1QdZy3Dm8avFY6/5AF6LBA=; b=R5cSOvxXPMINCo1k1y7iZzWGtOphX
	6mRnaWLVN770a7h/BoWOQIofl3f6Lq7Oc3ZhY3S2YWPy4Yp5IyIIie9udeqzSF2A
	ufiwSPPEzQobVrcIymeXFcOavxO04F9pLcFiaPc9K0a1LqLyXw3M/tiGCobynkM1
	Ir0/GDaSWQi8AtougisF+z+kTzj9CvhSad5NfjfLsVQdWWkP7Ggw/KABB9sNmZZc
	LwSbiXUNgHtfX83QU8QxprKJmsoYrwAmhPTGqbpeAVs+HUtR8ftn+AERfLxaA0Dy
	Qd5OdtrK8guV9qOOVcaRCDH8mQPWSLEviGIsQVyV1o+JYHR/vNBFQlGKw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010030.outbound.protection.outlook.com [40.93.198.30])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfmb3ms-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:09:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UXxGekq4mms9e8l2iuAm/q0GUTx6ihJ2bY2f5YXsYCSJ6p5NggI9268JWX9TxHRfKbqxSM2NWNJmrJBtF/6CiKObbe4wC5WYHrRML8MbsHR4dPDcihrbLfq/I+KgGUKp7tMF84mLEM49+pE6jaMjNtZUaIoGxdVWyKohyzWlnw4mEtQEyZ0czzg9NQYwrryv6WZink0J/UVdu58ShD90gtnKs6jKBZd25jTtLfjaK3kjAuG9dhBkJfi7SUm3XZFEc8R9DSN+cCuYhEMnD/N9EhCaCZ7CzfFkBZ0LZzgfChEOAxkhYbkMsQVj5ypELR9CmTCYl55HaExjYbjYCEVgNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oer1Noj9Jvk11Zu+Ui5Gp1QdZy3Dm8avFY6/5AF6LBA=;
 b=AJKrZ0q/RV4E4KTKPmIZkR7WxbsNt0LT6sagMM6iE2fOiwEILafGcj4rMIYH6PshEvyk69mS5eU1uJ878Lzdx5E4A86dwEPUBurDMJ6z8fDguEnYRKn4rmPoWsTvVOGKKqP3cUn7Yb2Wpos/nGKJB1tvAX0NBqp1NmYQvBsD5Nt8GvADmpDW86g0fO8KVtsv4owrx/uqcOoTJfdsIoQLjRRxZ51bgwBemdTFQPfbvm0hG3n8afGwwNzrhg/IKSEbozxFDet5IregtuB6aW9uIFxuSSpOzkWGFrjdN1Pi0fLnHtnJR5xNBX+Q71MPQoHlMzZPmDQ4UPMPq+lWtTFSzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oer1Noj9Jvk11Zu+Ui5Gp1QdZy3Dm8avFY6/5AF6LBA=;
 b=RAxp4f52BPyjC0VvT9NbvgspGQpi6/L6qKMIb4xEMcH/lb7sltmc8pei4D9IprQVnLkwh61WJV+NVpU0pJV4n9JD+nLMfoB/9Z9+Ul35GzBEdfMAI7bVXHKUN9EWOQbUKdy/Uy99RnCFDDhtQcnovaLuMfX6JS45aAXeL8xxzv0=
Received: from BN1PR13CA0004.namprd13.prod.outlook.com (2603:10b6:408:e2::9)
 by IA0PR10MB7273.namprd10.prod.outlook.com (2603:10b6:208:40b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:09:51 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:e2:cafe::4) by BN1PR13CA0004.outlook.office365.com
 (2603:10b6:408:e2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:09:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:09:51 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:09:26 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K9Q4n3124798;
	Tue, 1 Dec 2026 14:09:26 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYUAI-00000002zvb-3Nm0;
	Tue, 01 Dec 2026 14:09:26 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 14:09:24 -0600
Message-ID: <20261201200926.714696-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|IA0PR10MB7273:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eddce24-c274-4138-d1b1-08df4fe70eb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|56012099006|261026121527099003|261102123227099003|261022075727099003|261021123027099003|10067099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: X+dsd/bEWdHACUpuUU/fYcuKWyBX+SPeteYccJkaYtHXhzWlc5OIG7UdKIwZ3voougn8dwoPBhB/wz9D0P7WkI3y3ba2ODU/w28wf3WWk7pjXsO/QxOgIqzcHiPnYteIZ7AnCR7nh+gDFN37IeMnsuuScfKc5WQkTI8QQPUS+cxg6abzvsyOvwENXG/CbOUYTyKghi3z4bA1lNV9YY6GLmQfULI6f+doYGCGvJk+8gOPVdQ1SJIzPTgmk/CsgUVG5FiGWwRrUz1R1EkTJnAdlWZiLe0prxfCl5mQvaYpO/0FX01wCzhB89bwSI9qkmTP8FAVZl+CY+F6YicoUCmTFdnZDk2ql0UhFduEMnxx2GIst8BDlzeOUQ6t13h5IWA4oQQ3jSevrvRq5RWxztY7Mgr1H1WPswRndVRgi88xVWyGdw8vkCt1yvNuuF/Ww38QWGnEWuwrEP+feLvZE4NEAs8rfvCFjymNfdXEUo+0LIf3x6J0s5pMw6xJzN7fQOvLI+jHFh88PV7mTzpFDqlALyHdihloKAc7tu91gNJZDr7+edLACUveVn9/ruifecxLDvgMVqvVhESQWlCRLOnP3YdOB/19QoX7zkPpKaE6p2b7EpX/w7ZHqWDrRCT7SEWJg00u5DhpMYGlwS3jL9JFpixDh+c+kOVnmWuIgIJ0gEEcbk6J5bxu1UNdofLklsLKqNkm86VJnkdIdSeEWS0/FQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(10067099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LgvBKgAsEhrSbTn+2HpXOmKDLdPCP9/+hkmqIMkAKXnWFoExlJd0G2dig7RVitFV6q2Pm8Oi4gIpxI8jbc9oo4JRez8AYXX06f71d8TRMgKJI62yGr8MgVu1G069WU4ALzRD7CCJf6/ejPwHn1w8dGz6D+f0UNkgqrVrSUQKQH64YdtnbI4YkJAsuvEoI+YcSWxCS/hP0iAWYWZvE41vwl21aetORz5RC0K6xcObqLWHp4gB3IqV5lCRQPX00yIwsJdxLZsWDeKSS5VgZn1sfW9jGcpwh/ZcywExE1GYSDUfeyUHSwluzITJDzJCrYU3ZmvHMnp6iVw7NEXIrm1Fm+MOdETQZ+cKerjF5xtj3VpjBvrUolObNn83OgKYjm+eYSnsZ7sUodNq4ymycGI78BWLVG1e8xmSO56kJYWer+hoeSiMrnHNRtkhMvjmzrjS
X-Exchange-RoutingPolicyChecked: d2OwEedeclV8Gc3mc0OsRgxukWntgzLCfTD2EJrjAucBsXIdb1ACNmS0qduDoGpnfo6EpzGlhucqVANEEHyzbOdwx11SSgn/Tuz0y8brVj+IQjSZ87NweK0rIUdZw8NCatAjA+/PaIIDkMMtF6W7ywNose61M+F4iPNfnTlDv+BaZkqiE19yyMMS6A3YVFG6SdtG5EDy284Dcy2HmXNC9h58DLgCJ+9ETpJCS/Kt4za3KgNavxNXE5QgjFK2ifRlYgsujjHCOLWxiFcYDJ59Qyg6h5oeQHOkwY/vH7jpMvZTIb34XA/zgYQtP44TsA/IOQU6tJzHPyy0Z9L7zzI9jQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:09:51.1337
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eddce24-c274-4138-d1b1-08df4fe70eb4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7273
X-Proofpoint-ORIG-GUID: 8zjCqud5AsYpcUkx9ObcCUsdeFm36YCs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX8E8XazT9EJIt
 ZVYfRc440Hz2Gxp4Z5w63rzntm8QUrVrWUWscjsVSzkXKNnPi1xzp4UkWEOWRk4z13ObuQVjNdL
 qDqI7hQF2HJFDvRKRz6YQFpcyeOu28k=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f2996 cx=c_pps
 a=RshLvFd9jIxZgmNOnSXiNQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=DGLvavrkCpSNKidogjIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX9mS9B9Dmwxsc
 FXw0fSwo1+pyuCOKj+/RcqoL/tlm+zcAEkwNfcS18XGe34RSdJ965PqFdeKLJsBo8mQo3/vKy4g
 0pLKnKX4fG1FyA280KqeNgAs1NpZMpJvtPOZh61F0pkPhK9ns/lsC1YhTA+KDA1ldUDSVkJ/Gd5
 GdG7liXnDHhcwS9H8FlHlRd1bOWvd5Y0ni0YAJ8SVvsu0DE3AP1KRbHnK+UCcNL4IkcPXY5WDos
 Hz+76udomDecEg3xPq2RlBqAUCKWAFhMMqI8mPtamGShO6SK5ynat/pN9F5cWS2uWLn4jII7vFO
 idigQKgHknT1D5r9sD1/LzfEot9TqvAmhX3Ntc881LI8OTC9iPqSapKzqJWaKv49tdGQ/QskAnk
 ML6WF62iFROyQmcUv1NNFa6z39gt3en4XFn7YWMtbGkaRpWE3sfFsJpOL1gXMgPABFMe2wK6zGb
 jCUi2kqAflyq9okQfuw==
X-Proofpoint-GUID: 8zjCqud5AsYpcUkx9ObcCUsdeFm36YCs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:10:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20595
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v3: Add mising rt recipe and remove patch that does not apply.
v2: Add mising defconfig files.

 .../defconfig                                         |  0
 .../k3/defconfig                                      |  0
 .../luks-ftpm.cfg                                     |  0
 .../omapl138/defconfig                                |  0
 .../ti33x}/defconfig                                  |  0
 .../ti43x}/defconfig                                  |  0
 .../defconfig                                         |  0
 .../k3/defconfig                                      |  0
 .../omapl138/defconfig                                |  0
 .../ti33x}/defconfig                                  |  0
 .../ti43x}/defconfig                                  |  0
 ...i-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} | 10 ++--------
 ...nux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} | 11 ++++++-----
 13 files changed, 8 insertions(+), 13 deletions(-)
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
index 00593460..a598cf85 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -3,6 +3,8 @@ SUMMARY = "Linux kernel for TI devices"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
+DEFAULT_PREFERENCE = "-1"
+
 require recipes-kernel/linux/ti-kernel.inc
 
 # CVE exclusions
@@ -16,20 +18,19 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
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

