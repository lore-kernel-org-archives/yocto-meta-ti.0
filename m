Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2084.1797540141090775306
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 12:42:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=mbzZE9/C;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=SvrYXmo3;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJauUv3776672;
	Thu, 17 Dec 2026 14:42:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=fVwoG8imPqidYeHjoStKPJY8XKLO8GNCQePCP8MHk
	sA=; b=mbzZE9/CN18yYbW0msv/pODqk/JHxFaHyOWn0b3uSesoi/4EnSEmiQpMq
	BtAKq1fSgsq+nAsYBOmC9s9hgmuZuzmDuIVURcZhGmxlsSj6NahxHJD6JlrXfy9y
	zdWeF6mjz8Af8he0AO7Dk0+aTr1I3OuCl6z6fqvJiOpSJ/7eASejGFDAp9SZOW/k
	xuvL/2ssL4TTmA3ymfmJ3pGiSAEWah5xFETc1G7T9G9Pl9tt1NbNLSUlmOq5W/LM
	YPWlMdbCBw+sS5G/+ybw/PHNNCcTZTQzhNPFvH2ys3xAFGTKnMaR++XTigu+6eNC
	D4e1i1A/h4WpCUe2gpjcJIUCRtPnA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htnqsr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 14:42:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SDzGRbbYPHfixTpP+5mJZNSTuuNpnMZTJgsd8XPL0CvS+kIcGPgHoYQ64GmYcR6kHsPoWjb2mU4fy1Zx20QrDwbGs8jowA400rhEjpdLK2DhutG+FKWI6P/u+9zgyS2nLXHm4giXG5214JmDn7bwx2RGc9vSx+pDs+e/mq4o8rA5rHelZBwB1wbqUBSCaYtXI/zOouSHm7LOgFdRkk6fjTINx7kZgDAIUaRnekSWQ0bVlkkcNZriQFSE5jvgEyyPZEZH2137/172kll/TSYnHM+4P5j3Lr2YGD55rR9Y+vWiHcPJhyg8SM3gcAVflAcKyaKUqaamCgxL2fBbkY0PUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fVwoG8imPqidYeHjoStKPJY8XKLO8GNCQePCP8MHksA=;
 b=ckGrPQ6GN2qOtbglC+8P31L9MRIohhhQ02HBWD5cpj+zPXuwMaDQKBmaKcI0AQtr2tkZV9GS+Q16Ht0UjHC05xSjOhIbPIxFCH5ZlKp4TlWZZSM6nbU5hcLoR55oZ8fiTXaxAcM/TG2HzFP5t/sQcAhziV+M7HXruZGorI665cMkFlPwHVdVNzse8Y8dGUp4KtPg2usVCd+YAlHdxTDNge5Z2qAGKYVFZ75nS66nL2tGt9r16AwB/kzy063d3MlcMOh5J6hcmM93qdFFX7my2Er1M1oz/3MfVkui61TF3drAjqk6CQP3dh99wWtof+MG0YRAGYmZB1PuO6n1PceA0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fVwoG8imPqidYeHjoStKPJY8XKLO8GNCQePCP8MHksA=;
 b=SvrYXmo3KwZF7zdo7a5zTKu4JKWnwpi/V3h4kotolczsOPTqspIwmIIJfhc1b2wVq+98jsh8wdSUcA6QROfCqBZhgL/kQLumAVyPhkblDYegk0UImE7Gvlf2qfWhkE/cuennqoDLeXDSz5o6+eVwd4gtOr2DlFs3bPl0wBkzyfrufZmHVBzGfJ/8y8yo4abeL3LjU1aFpNv8K5CF15wPoAfgfyq82Al78zQ+JawsSSo+1rDjCBMAXQjFQFim3nNVunXTYfUgk/2tpofAKSNRiJEXgf2nnT6M2uG5on6kRGXghWAnPC0vrC8mFWjlcvmPmfonq7Ssy2Jz1lysRfZ31Q==
Received: from DS3PEPF0001D2D4.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:f:fc00::552) by IA1PR10MB6121.namprd10.prod.outlook.com
 (2603:10b6:208:3ab::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 20:42:03 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:f:fc00::204) by DS3PEPF0001D2D4.outlook.office365.com
 (2603:10b6:f:fc00::552) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 20:42:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:42:02 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:41:28 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:41:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 14:41:28 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHKfRPO2193254;
	Thu, 17 Dec 2026 14:41:27 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 40B7B9A9C3; Thu, 17 Dec 2026 14:41:27 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] ltp-ddt: Remove zip-native and unzip dependencies
Date: Thu, 17 Dec 2026 14:41:27 -0600
Message-ID: <20261217204127.3456180-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261217203828.288793-1-reatmon@ti.com>
References: <20261217203828.288793-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|IA1PR10MB6121:EE_
X-MS-Office365-Filtering-Correlation-Id: 47ae9ff9-d90a-4fb7-9968-08df5c7e347e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|18002099003|22082099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: uSSvaHMKaQlrcgGqW5mTEbfAnyjIcbFoU9G17EXWKzmgpg811WaJ+JnDREavkyd9ExsVPriYs9fFmsp+q76g4R6KgkfOZXThHb1efyQ9WVtLmSDGDcVQwkDeEr1Pazr1JreYvdDgDStF7L0yaqXUzY5s9bWAZvdBRH2t1MJBv+w09QO0IM1zhm0Nz5C5h2ucqvGfiFkXT7YZdM8lS8RtAMjrwIbzhUkrgB40QVzP/YLC53uN3vE2sVK6mmZfQ/DeUX8eEbQM9j5vdhuPND8qyprpiYP6HkmuiimuAIky2C1BiOAiA6vfyW7rQaTEPmgvSoVNTJeQwLGrbO1FCG7JtOyviblPJhxdsFHxuiRMPZGkzWZ/+D8Cu8frGREH/yJOOLehMxriKTzKpinPb3FYW2G5GxW1/WKG7q7uWHSZ1/sEd2lpJ0J76UGyzTZ8MeBh0AE2YTbZbzIBTIg/Z2MCyrZU1xJjt3WTUXWaOx2rOGYJTSxEzXXECbD5mFiWbOaoh33SXjN438jj/tUmQd036xoSAg6CfSXGYJ4Xy0QF2y9ZeOk62q0kYEona+m/KawB378Q7QUrZrIZ0hyVWlyTO4ueci8QbN0h8Hw8uaSe+CyZwCBIoNF1GACngH33AetfhVVf6awS7QZuXsufptz8zjTVc4iuX0HqNSLwDkVjFok8UT6tRgvgQ0s1ZlYBfLYjSHTr/+WOFpqcJ/2nQsXiBg==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b4Pr6pvnc2cP3aXulKkRr44GAluQcoysJDyrP2AMdC1yAJ4wKikYvnH5vEOUTvONizMprTnujS3ifm+MWEmvBJUC5/VepeCtJ4ghM9dBLuSJHchi777b1J4YMHDyXriEOX5Q8BdG/03tblztihhImQGcVgdpqqItXgKereIM8cKrogoPJYl5/8pkBOXPpIrMy11CxtzVh+0aeWOgQzQz5uhdKIwUQ9JCvYULXVcj+J+kGmnEn1fluj/Iqm1hYNhghCaRi/3ZbTzLuMRHBWNPmWD5UQciChmaJdJ7CBKvawg4T5fnedv+hlMGNpRh5yITbwxn6dNSg9JB/QVetBoVo/HZhLJGneY66xsYZBY7wkeHV94L8GyUa2HWwI6uRPq2tRJN9D9sSpVOy20zwD4PabwWIHQsueojpkI8kZQEvAphEVscF+0EoQ4NiStijDH9
X-Exchange-RoutingPolicyChecked: Fmvi9RshttHC1sAF6VHyZlR1K+kOv7oBkv0FqSEzXxduHf70cc2GwSwyamUpN3uikGPoj8fsEil9yH2PpCDjEnYsnuWS3P3I9OSd6ArVq/32OZIu3duV+Pbd4GbaKteMM8dFieg2Ncc/QJAIY8sAqo/49FhMNodk+3wf0gDLTeAuoHhQRkbIzSTp/gam7UetMEU5RqxTNYBncQf4myWznEoxs60QfQvq7rSxCoW6X0DHyqM2GBEtab3wKML8aX0ajmY4OlU9Rp6LFHvhxfwfXBOdotCYnm/PciXO2J5bHy5OiTiJc+hJvKLirbmKdiTNpmz59iM/b4r1KUi1vvXnzQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:42:02.5248
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47ae9ff9-d90a-4fb7-9968-08df5c7e347e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6121
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX0SCL+Ffg9gt/
 zzRIGnnFpPxaKL5XVm7Q8zZo373gc0m1OmW01pfffg/QPFXkjm7aoe1NlLwhwaW9EKcemLLnfw1
 R74KVh7uWkdUGqC0FUTy5h+BK+eYt6M=
X-Proofpoint-ORIG-GUID: OfifeMOh0G6qGTi2rdy0LSxV97nVXvsA
X-Proofpoint-GUID: OfifeMOh0G6qGTi2rdy0LSxV97nVXvsA
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b244920 cx=c_pps
 a=QmrQXVULtgJTkzLS4HxzTg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=JV7xWFsh0xCrnMud6kYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX5+8M/+J8qE/o
 UC8tKq/9u3XCyEA+q/rm/jdO9cnRIiMLL8uNyQluUf0tOpokaC1LI6n8RHYwzt61QtZ6jId1Ezf
 rg5v4g1HXhUsQ6nuR5nxOcZ5FJ6GJxNoT3KwTkFS81QKIbCt+87uu1LSY2vXiKteVsKLUiLje6x
 r3Izi1gErCFTCx+vcOS8RguoixjZ8Tf9VruBw5RRfgSjzAH3+Z1cwhBPTSQrZ7G3K1K8jGla0X6
 KFTFwCljH5SsOM293cJlsfki45d5skTeO3Z2RKQcoHfFR1MaN0ZUMRVClQFKLk2Htnx8BoE0iuM
 WJzMe9yI/SNER0XVR083Bz7GUi33jKz0wZHE+vE/w/oCResTFrIAXe5lJyp2UgIUBE+ONgoYK/k
 sGT7pilkHtA6mhsCmhKYSU8ryBHqbHeC+ePAJDl57MjsvxsLarD66zIvzAA3B5VU12XntqJuq/0
 gk3SgRUtTVlOoZZP9kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 20:42:29 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20656
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261217203828.288793-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
All patches passed



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH] ltp-ddt: Remove zip-native and unzip dependencies
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Thu, 17 Dec 2026 14:38:28 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 14f7f2a3c89dc2e2e69a1c25ce39b2a73b34ad26

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 7608a058364065c00e7c6de40b99fa1413c290b2

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
master
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
master - PASS
=====================
All checks passed



