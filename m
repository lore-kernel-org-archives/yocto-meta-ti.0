Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4711.1796377515295358498
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 01:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=D8Z+UIKU;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=ZryiXoos;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B45LASD3085365
	for <meta-ti@lists.yoctoproject.org>; Fri, 4 Dec 2026 03:45:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zLa1p2XatrzPwjDsx0EdHARm7a4QDF6KkjCC5SAWo
	Ak=; b=D8Z+UIKUCDVemr2Fi9FsglsxwVy3BF9LlpXPklvnYbJK2qMIma0a/3TFh
	iM2PR/gFqzdfB+3b80n2+3CUyMls0xqRWoCtwCP8swbVyvy3/rYRVJjMPw6owZ6A
	0nZSotvADc4TyCTqVHmFQVr8qPPxzEFF16GM9azIqKLcdmDARJ4Ev3FVGdT9pNPb
	8rc4cYG5fp0G/vb492W4nj/IH1GosjA8O2qzaVuxveyaIgVxasr4bZM3+lWeyn8w
	2Bb0LjhCwo0reeMbOiaBcOeChCSx2X1jQeCePzK0g5Tr1c0yVHiZ3ww1jkXDjBRP
	S0EgMd44tKY4eL9LiZRulrWH7Dz3w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa114bt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 03:45:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Av6ZCP7PUF4UeeriyOSw1R9ntZtLYra4JTUe1iiezj8mgy4+rPlscWVfOccnKTbWC/ysXMlWCI/73GqtD7Ui9wM9zZq2gx93PYqWfWzm8j8SMOAHzzuGxESiMAmbAbwq0TZwKfDg2tdWWTNsZeiRYk/P15GUSjyyJE7wi7xTjhdp+od71jDRFV4NxhunUseeDprPJo/HD8zG73Ji6EOhMDNEbztT73bYNhixGVSCBqBL3lLbfqWvBlRIkHvbG+MmTuYFOOabq3REGj4Vt6HOeMWt7SbdD2pf16GGyeSWI9DpPRIbsGKQxScuGWrhriKU4E3eKfrf7v7kzifE3YRWhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zLa1p2XatrzPwjDsx0EdHARm7a4QDF6KkjCC5SAWoAk=;
 b=imUM3MHEFWSipixCMcszKxx13S2CYT5965YQ2tilXC2h7U/WpIyN5g0a6HcLk4MNf5yr7UjU1iyPDNFipVzhXad+HF5Ju0BvI4FJ0zIW4ncQPRbokOlDwZXWv6HMs0KZGVNBHNmdKR7TtrWq7fJLdhc3ZNMtMzEDxDh9GfEJuUhGYahBSbauEOV3Tw9lRyDhsk7TXqYAK6F+sVqcHo1kCrkRSYwyV3DdFUcVQZFeSI+FN7SW3WLFadCuDp/6LnvfRlwjSlRfQxlv12fwrwfIevk+GcQb3LHa+n9Nrc14rsOjxDzy6bHpuw7LlEs0/7wv8UeoPZ+NNasYOzcSFtPkow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zLa1p2XatrzPwjDsx0EdHARm7a4QDF6KkjCC5SAWoAk=;
 b=ZryiXoosE4BSS9g+LuHQzfCvo4QEbXqhdOkSaX48GsF2sTQcXEgar3CX/St9PfOg7rDEP+Fpfzyn7vif1hsdQ4/pE3jLGH/DB5jnVoTDGnZvyN+c6dr39gcg8/S+O3OvT5zzU1SAiuucXMn5t8iTa7ZaQuLtiy/3ViKpTo5mFLZv1I435YKi6QhY7ZPOA4CjOcwFzNqiu6qWW6P6+02+K1aJwK57V3akvByI16T11rN7QjViU6d24MAXa9K2V0z8ZDlouSmGwxAFt+v4ZJT8Zr6Co6XeqpzzI1NvjE7nQWdJs7/8kW5/nepTOHe2Wx8GYvHj5bV0hnY7XkNcmmZKxw==
Received: from PH7P220CA0178.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::17)
 by BLAPR10MB4899.namprd10.prod.outlook.com (2603:10b6:208:323::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:45:11 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:33b:cafe::ab) by PH7P220CA0178.outlook.office365.com
 (2603:10b6:510:33b::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:45:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 09:45:10 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 03:44:47 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 03:44:47 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 03:44:47 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B49il1T320070;
	Fri, 4 Dec 2026 03:44:47 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 825EF9A9C2; Fri,  4 Dec 2026 03:44:46 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: MD Danish Anwar <danishanwar@ti.com>
CC: <meta-ti@lists.yoctoproject.org>, <reatmon@ti.com>
Subject: Re: [meta-ti][wrynose][PATCH] conf: k3: Add ethboot tie-test-builds configs
Date: Fri, 4 Dec 2026 03:44:46 -0600
Message-ID: <20261204094446.2891969-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204093423.3309136-1-danishanwar@ti.com>
References: <20261204093423.3309136-1-danishanwar@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|BLAPR10MB4899:EE_
X-MS-Office365-Filtering-Correlation-Id: e9d82d9a-b651-4176-1d83-08df51eb49bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: 4Gze5x3+MOz+TO3auSzRS/Pg4dJ9zdb7UXX1tc6PPyFw4YjZTvkgBs5gk7cNgZ/5MvEdSHg5UhZLo+517ZwlLlLk6IXune+81/erxW6FAFXB4DV3DX0U3xRUuAKLcImEzY96vZd3g0+afcNFUSTdVNTejpRJOuOhQXZOeP0gP+WODdQZ6w7tFDf94lMzXlmvNjqObspCoWwVh++krVlAhiO0ML1okjeddP9hlltO9eaO9YpaRSaokMhWBNm4M8uGAHyUaCC54vf5GeQtMWJ3kOfEXtnj7e1KSdVIAPpH/CLxFha6pUI+bVJOvSDNDH/brgx6w41XjXZnhWB9LHBZa882yxzL9O+aGcKqKt+NpcweiRHLpQy1NOFKFSkj3NnH7+GnxXnuE7thXPjV07vkqAy0MS6bxMTa38+akNzS5n8bY2V0W7upIrShjGzpxx1BqFH1FYmFssCwVHODhIpIdk8Z13B31xYRkyTqUac0UPJEo03gxfwpTlzU0NGX6SUjh2It6wNg/p1fZNj/KSSy4bS2LzW/kfv+RqC+RXOcDYRGLpzEQZgr03+GVj5XJkWFEBJF4NE+JLCSug+Bcv57nLUmnhrAc9zit73keBYZyGRZ8RaRJtnGvX+IIKSbe3NclpllI2r2+IYkLQQPR4HeMw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6BZKwfTRCncrpqk1xgOlTCp0yEUn8I9t5hWrq0Tg9G+uc/vs6QAfY8U7THjpmr2kzf/JIJaknb1U3BXtybnIggrs7s47NKWQmKbCS7zQjDBjfCaw3fBmLNAB3XqyE0LdrojWhUCKbeEFsYF3Ven503a/itI/iscpPHGBq+eak5OE2n1TrRq0K8uA8SxdzD1ehS88Xp69NtlFbrvOYy9LfOtbZ5b3wTubAZ/DNkTNDyMYhqkczmWc7gniShEBOsGeY7VnZWWuYC34nlYh/vHLN0f7BTdFGTKhb41acfKAo+jJ9MpGeVxp9nhy8VrpB1F43eA6IbGZXIpShqPSO35tsXEWz/Jg9KRweesHeDLii9YtvlGboFhQSXyVEP9HaK+Eqis/CVZWjz0UEn5e6XgMggL2CbWzAC88aGjac4QqyaduZBbWjPSXB/gHjIpyqjvu
X-Exchange-RoutingPolicyChecked: fWq5M4K662TSoj5vjj+iZP9MjQ2huRSYDjl/RAoYnrBlEXem0zCUf6WErYbAmOiBMatuTPy0QXiVvh+NXA14PCxTVj7LRoNTU8fvnrpDWPmtHu0/VStznKdv9jzMgp9dPq+/UaYIM5a8Bv4uCKQJEKJVKu8i0FuTnllkDNInAe2LWtAVjcDwkKiB79pTRqWJbPweMidlDXPGoScaRzOkk2yuci/IPHoscCp2tmjbQxtJQ4IaYevhHBUs2nPI+3Po+hSOhc6v+4gE9WUCpxg/qhaBiFY7pe3c5JiwnYII62U+N036/QVBRr8YQyb8kkiX/gWo46IpKNuzKRhao5dWUw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:45:10.4747
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9d82d9a-b651-4176-1d83-08df51eb49bc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4899
X-Proofpoint-GUID: RkK5Ub117VdaBXd5aJV1-TTvoDMGjfth
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b128baa cx=c_pps
 a=Ess5LnjAiV6zB+80YbJDlg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=1rCWP7SDI1Gjwa5AatIA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-ORIG-GUID: RkK5Ub117VdaBXd5aJV1-TTvoDMGjfth
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX7mBQG8Oqsefa
 ZsFOZP7vJixEcKleswZ7v84MOkKFAPG9K9odFWebH/ruHQfpmj5p4xMelKypjLVDJihfTbwxz0y
 Q4b+gR/Rcw8sM3MmdcQnoSnVXAZm2bcNIbCNNTfG+wz9jZkeUIjjUZNzKr+qJ7+fiKKq+g/OemQ
 Itkv4On6nwqvklKcZIHZRDekM73HrfEmPgH0XBZPVKvYHO0zlYr4RDBPHA4MGrdFUDJLpJ7k0Wa
 P8hy8w2m+bfk+whGycC7hNT5vovFGAw8vUeG782bIWK+qhuS/QptI0fRSKrudBwp40iImWuBBT6
 o2e8//CbLKNgReFRt+UTq67O/N3fqiUhMPoovaj9MNhNaikohT/3W+KNhkkNvmitBhRfrn0XtX1
 SvkmK8sibO2iYs0djH7ZAsIsszPT55acUFzs36cakjawu4j1gkFIWZ02VzFQD9wu4mo35xLZjiN
 fnzsuPF4tmBRViIkaeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfX72A2WAB78xxU
 p2Rqb2/l3Jml4IdlhyDqs24dOsTQdNOdX7nKs+pBppxw3/Kdj9V2WYI8VKcWlRrMQMIJlYgnOMh
 JvCJ2igcLFr7B1fzhpRlwMRO8do1Bac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040038
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 09:45:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20604
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261204093423.3309136-1-danishanwar

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][wrynose][PATCH] conf: k3: Add ethboot tie-test-builds configs
    WARN: Commit message does not include file/recipe name: conf: k3: Add ethboot tie-test-builds configs. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Commit message should not include directory path to recipe: conf: k3: Add ethboot tie-test-builds configs.
              conf (COMMIT-MESSAGE-3)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH] conf: k3: Add ethboot tie-test-builds configs
- Submitter: From: MD Danish Anwar <danishanwar@ti.com>
- Date: Date: Fri, 4 Dec 2026 15:04:23 +0530
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: be90ef96ff0422d578f770ee964488b7d0194afa

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: ti-bsp: Add initial ti-7_3 support
- Commit SHA: 2dcff088c86e72a6110bf0e99eaa182f5849a8e3

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
wrynose
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
wrynose - PASS
=====================
All checks passed



