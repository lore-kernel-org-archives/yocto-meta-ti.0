Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14907.1796141542500176431
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:12:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=h2HiReCQ;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=b4leKqhn;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6YvE270499;
	Tue, 1 Dec 2026 10:12:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=3ap4Kq9X1OWxj
	/cYeAAocbRA9mDRpBG0joafukedkNc=; b=h2HiReCQzOPbngFcd4znAuQ2Yl/QJ
	Mnm+1CPpQ6jAl9fS63DZPeN1EWbkoraANzlx7/f15/Mz/4OokUKU0JFMQrfaw6l1
	sE4L0gEzjvxjsQEHlAGRmQZffOZlTfmFUToZv1uLQ0Y6f5IubAi3URB0MIdkctYT
	q+yZrWQd5Puk47pRBcu93iO8KwCuiDitiMLozGpoAiQMyK/qc6K2p99hLM6iuJ5y
	y67AOCd/5XTiVnODjSVy4BP9LC/z8rUkIbN77qGkqBVSsSITWaeFla/dFAqW4ZxD
	VabRY1fUOsBjPP+soO3rFzEtttsvsfeYGc1RjARY7fJEiGMb3xBXokeFA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011061.outbound.protection.outlook.com [40.93.194.61])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm9q0r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:12:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnePrSsa9ETfWQ0yfw8kKDajqK8LZFQ4AzspDl5yY9shuha+XsM/+7y3fnbHdQ27ku1+3fS0pGcO3IhSaiJkEi7v9Q3SxLrcl7PNkEadK5EWxMgczsddC5dSgL1bxq0as94WjYR/rvAhlg/xbbkKUlzJ56jnA0EP29ukGurYNbtB7p9gowsXZbdX/MeMfw6Q4jA1UBdBDDzk9GS9j9VzMoQXJS4vvvqkGuE2KmuMDLrZvkGTMrMe2PZ0TK7ScrBDk7vBg7zZJHX5z+BZc2bz6jFqxOnuuvSUYnwG2thB4QFAiBxJC9v6ha3oodCvksdFcLkjw94MOGHdYjgCnqe2Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ap4Kq9X1OWxj/cYeAAocbRA9mDRpBG0joafukedkNc=;
 b=VyWaGyjKFJPJP3XITSHT14C+YffTg21SXiZAVSXUrJIIt5bLfLu+oOkMHE9lGLMuwaIpebTWiiASExyXcYMfFTG1fq92/wRLlRJrMkEFCgNMFVOdGaoJyQnrROj57VISYg59aw744ET6yK5CYeaRZ8goXs5wMddPZKe9yNdXgGYhb8IACxlXsK8LVXc5uTBk7f45MUvpMUZd+UeSrzmlMsWgujuD/Hm37TSqKTzUUl/GYfNoOAugzm2ONs/qhpC5VE7upXqw7CT1R8xQnrABtGhNH2d9u94iNmZa7KqBolrpb7J+Htg7IsGNYmIXK46Jq31CyeTXRq1PVY8rMvejqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ap4Kq9X1OWxj/cYeAAocbRA9mDRpBG0joafukedkNc=;
 b=b4leKqhnZuWEQHylME0vei5XadCKAy1PT0NTMnIlevl0Mh/u8cgWdXHZUlnN5Zaec8uK9cTyFpug/VUkP50RCq3VyEcDQubnHr8Ui9R0KvPV9Thmz2zEzPctbmaqBn0FdPOo2nln0EzvbJjADnLTyyDBI3rPEMN2UUoNEARN0+c=
Received: from BL1PR13CA0102.namprd13.prod.outlook.com (2603:10b6:208:2b9::17)
 by CC6PR10MB760133.namprd10.prod.outlook.com (2603:10b6:170:203::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:12:18 +0000
Received: from BL2PEPF000352D8.namprd02.prod.outlook.com
 (2603:10b6:208:2b9:cafe::a9) by BL1PR13CA0102.outlook.office365.com
 (2603:10b6:208:2b9::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:12:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL2PEPF000352D8.mail.protection.outlook.com (10.167.254.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:12:17 +0000
Received: from DFLE214.ent.ti.com (10.64.6.72) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:11:19 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GBJ012755326;
	Tue, 1 Dec 2026 10:11:19 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQRr-0000000HTqu-1EX8;
	Tue, 01 Dec 2026 10:11:19 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 10:11:17 -0600
Message-ID: <20261201161119.4166317-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D8:EE_|CC6PR10MB760133:EE_
X-MS-Office365-Filtering-Correlation-Id: c9f6775d-b560-4fa1-d42e-08df4fc5decd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Rdx3Kebk7/YSoQtXzb02s/jEijedWEQBJIq+eUeestHB/FMlo0O+/rWwLYtnD7sASRAt+0Nf40FMxaOsJNe6uvICvR936Xvcg/eA0o6xaIKUyTD7ntHDwRGlVHkgFtQJQflMUr1uIIWcyFAMGSVODRzZa0SICCB012oV92KKaajVI1mplpJkqeDL6PLgZRVCtN3fiTn9s42dYoiWfdZYm2KG9XcvKJIGa0WqoKJzC5C42ItadNu7By2ZgyU73x6g1vBcSZ5AH/ARSf0RloC3JzECRfNxjE4tBYp2tPUiUvOwQ5L/WOfgvXh+Jhl+43FI1QkNf0IlPHLcVpESHaPMWd7az1xaLAFCaAZd27bsqC/xJLyoPdIyf/SsaOYNs5dleB0iJZOsVTueiUKYutvo4VosHK79i/x6IHfwKK/vcmvTs0MZkabudddbFE807RztkBMnnI9XTJOnIvl1OAUN3jXiuPgjiniiituhDnLvx0uRYAj18g/dgtF6ZKLWMZmW6qC/rjl2+0IS00hjFIIvkW7WHqnjBCR4G1XE4nHVYnJeqes5uXwmaK/5O4m3CcjXGCnSIdDEx0E5sCSevT4O62fzxH0CW3lAuTRvrTOkV8qhIzJqqPAnkxIB7bC6lFnC92bl/oopPvU0AYzO9lOPObzL2/4t3CIiN9TCym+4tbZQXveU+pwOJS4/hd+qFF8FXJkVPeiCru0TPX+kgZjCdA==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CjDLkUbaSK9W/G7sMelxQNQIFPbq21ZTRdIi2NhbvWq+fZBQH6At6GpnTwDhcBAJ2bUoDFZTUbsAqGTild1C+daXD2EeO0X84kqs7agbENiNZ6jNN8jIpTALaqSyLloBbA0295okbb1ZqG3fI5tj8yKcsP+S7Onha2Wfp8bHUm23yj0juf/an/UBtkAq02oqvlh1R8gdaJEqoMe0kQxrebui4AAqSmqmkWGf2kT5ZSa54LNllnF7IwkRK/+mXHhJFK+eT8C7P0vmyj9c5b1DJRNFedw+EUuLzR9Soe69QDUjSrnDbLnnmsaH3sCzZQfCbZGkK+VUP19vcPTtaIEmNCipxDAHwLkIzrx4YYCIHGfuWpYl8qV8oACukT11AWZHW+Pnq/tI5Jvwi7FhSS7qyTuUczxJ953NBPqSDkUxvoZzV9Zn/EXYQctTUtbCqwo+
X-Exchange-RoutingPolicyChecked: B4Cp89Z2BBqlLatd7L7mYvJvIMPGjqJDhPtRbvUKQQgcCsLrIU5XaLE4iUPZVnYcf7e9G/kE5EWZlfuN35vCUytf/GnZ9LnVUUDtQVpJcxrZWMwhLcAVChnXMBapzZPpW2q3JI8v5eGS8s0l48n7omzZS64aQSljl8ZUsse0SMNk3AZFBQsWtQ7s0Z+1caEF/yduIyYWuBmdRRBRkAu90+14fm/2jyDpjNx8xMcKMOUa1fkOnyDIXdHGyTzvsWhWMFljOPuXYWe1J/UpFZ0nYQdWQOLCwy+RvDtpwcSFBZi2akg6/lvImozYx8qBJ4MgUADZmRyZaYYr2FF3sA/LXQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:12:17.3843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9f6775d-b560-4fa1-d42e-08df4fc5decd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D8.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB760133
X-Proofpoint-ORIG-GUID: vuUOwuW4oGVGrIK53Q4Pcdv4794UaDF2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX6CRIz7kI3P8p
 uPa7ynJFXbBLef50OLQOagNMrfLgej1GqdbkoxCNiOz28a5rttRsWSEnRE3Ds4WGl5Czx9+aHQB
 w5+TZMstz1ZSrYD68KBp1g+4DLynxBw=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0ef1e5 cx=c_pps
 a=k4cRz1n5LqTufC1gTxF42g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=DGLvavrkCpSNKidogjIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX5gCZy/qTMsNa
 jcASeUKc6GiqPwvVeHOVcdFTL0WcKYZnLwQ9HJHxotN49wXYuASyKFh97g2wlIa+kAPMyJ+wO7R
 xCwei7GqRFKDCc9WjR3BDoZM7d/b73t7BajmMQfKq/4FDvkbnu4Xrc4vkFcMJBYs1ry20lF6f45
 HCNLBva0miN3xvENwCrxmIuKWyqgMJG6AkP4VBjMr+nNSqu1Lc5NFKb1OO4b8polyVIfXlH+Gg0
 UO9tfbV2agalcqvPcEF8vQcI6EOpJO+3BCqUhZeMPCF4mtONJfQ9SYUF+rutGKTf/7ZROTNmaWA
 OzmHuCjAF33G5qHMqfG2cIKOyflEd8C4w0x6QNUaRjeD/EjL/gWeWYhIF+ymorOKVPuAHH5wnzB
 TBICdHPMTLqPAJSUkUvMbrTWW9+QNgXyh14LAkd8nXYKahwOwcxeSaMZO5SBxjiB8Z6ASL0OA4x
 OBLIYSsQ32KATxb7thg==
X-Proofpoint-GUID: vuUOwuW4oGVGrIK53Q4Pcdv4794UaDF2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:12:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20582
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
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
 ...inux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} | 10 ++++++----
 13 files changed, 8 insertions(+), 12 deletions(-)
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
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (89%)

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
similarity index 89%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index 00593460..6d378720 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -3,6 +3,8 @@ SUMMARY = "Linux kernel for TI devices"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
+DEFAULT_PREFERENCE = "-1"
+
 require recipes-kernel/linux/ti-kernel.inc
 
 # CVE exclusions
@@ -16,17 +18,17 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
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

