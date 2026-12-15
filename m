Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2592.1797360121551131508
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:42:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=NcaaX5KN;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=av/m/hCV;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICepI248932;
	Tue, 15 Dec 2026 12:42:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=vNiMZy+kmNU78TXZGvU9ItZWAVvF99b/AzoydH4ru
	Vc=; b=NcaaX5KN/fL5Hcr6sakx7dIYMsOaw+3DoKTSpXMZ9s1RjNI4ZgB79dfEi
	4l69No6VVmh8XKXth4tsINR07DM0p8nsDglMCywXJdfJDPS+lztoKOTf/Txt5qFG
	jvex8RmprQpA5ChNaQGhmMyJfKJ4PAsOYAJnKiZRkTrZbwAPrA9rG+Tvtoovd9QX
	UVYkwOMlxBMmf4Ps7fwUQn/6oNYU1l8Ez8gPHcwtdarszf7H5pVMcoMdHybkhH64
	/Sk4ofaxcwR9QN7Ww3YS9FTBySZdnxOkwg1B/Q9DFniS+nPFKUB53k6AM3iqD2Gd
	nlnO+r4QJX0g3vSSX+9KdIW2wM2eg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfk8q9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:41:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gys9qm/SG/0/leU8kUoYQcnsv48DXRakOgEr2Z0nTVYc9kh5BKXk4k+6n4THyYonJtAsrqZOgwp4255+SvfKvaVLmTf7Ki1sT9MqrXxFWr+zspfGnQuYOhqEfz8nNcFbx2Jhy4O52sPBMxIMK24rtgOGXP9w+G1nsdS5/Tzd8B9eUGYptU+A4YaMCxFQ+pPfO349yGLzcJeNfHMSZa4a8CnGCiSoKqjzohhgMhc+dnEwwhHy01FFkthkWGouOdqR5GRodtenF9OntGG6xNRefTfesge1PCd2V0qKRfByeMxoOEJmMWBmVOvvwuOefPRbVx7qBWz+ABHPTGtya+tcgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vNiMZy+kmNU78TXZGvU9ItZWAVvF99b/AzoydH4ruVc=;
 b=EkjING1U/Eh0/BqfP7px6LaOuZIyDDbZPhoG5ORPWMp4DRX4mI5IrPp5Qmd/kJdP/CSaU/Q2LYrERveGo5zNNnTztNDceaXdnCyUyC/exsCGQpRS1O7JarjKQNE0TG1zCdgv6w63YEllMzE2QfL21ShJerkRlWewEfe0jSk0CqENseAsh/LhbpDmi4lTH+QSW+Y39EZjQC0kv05ThSBaQXEfbZfIW12g00nmcM51QcM7rTAbjN0R2s28lQovLdotOSugpy1jK8wo9KpKbBtuNpp0SzKZOuXoZIQTP0hU3cTNKmQx0AeGtAobJ2W1xvnwEOwLhtOoX82Tkj9826pQLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vNiMZy+kmNU78TXZGvU9ItZWAVvF99b/AzoydH4ruVc=;
 b=av/m/hCVcDFS6MvB6q80DWXNIfQdhx+vBOfL22F3vZXaFQY4erT6Oos7CTXOCfodKvBfyQ+4+Bd+TswRL1hUHUW3qTx2LRARaWMd24lryn2cbs7h3IIrgGGlqgskgf4UsiNkVKt7Fn001Tb8za79dKrIqtvtv4sqGjQB5Ak8yKx3/OrL7T+Z23Y2i0FWgKZbxx1cLaggbzknkjEC/8PQZupdZFdJfwRhovwgeyekw+eM54V7k1WHqdENs6iW2LLH7H+Hrf1Rmj60k4Lvz/EuSe3PUyKGLyUyAqlLZ3PRffWKhNpU6cwcvhPpbp0S1vc5hmI4jtIwC/718ACk3YpHVw==
Received: from BN9PR03CA0623.namprd03.prod.outlook.com (2603:10b6:408:106::28)
 by SJ0PR10MB4415.namprd10.prod.outlook.com (2603:10b6:a03:2dc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 18:41:55 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::1c) by BN9PR03CA0623.outlook.office365.com
 (2603:10b6:408:106::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 18:41:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 IA0PEPF0000003C.mail.protection.outlook.com (10.167.249.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 18:41:54 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:41:20 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:41:20 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 12:41:20 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFIfK5u2008130;
	Tue, 15 Dec 2026 12:41:20 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 61C689ADAD; Tue, 15 Dec 2026 12:41:19 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 12:41:19 -0600
Message-ID: <20261215184119.3404250-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215183856.2604829-1-reatmon@ti.com>
References: <20261215183856.2604829-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|SJ0PR10MB4415:EE_
X-MS-Office365-Filtering-Correlation-Id: fa2fe65b-b0ff-401e-5c2b-08df5adb171a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|56012099006|13003099007|22082099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /sgYE9NPkWJdLxx+lW2u7bUEYB+1K8vhQNkKZLx6h25HCYhp/ufxxUDTNBtpNj3V1uX85zWyE3sFdkqFX3ftDLc8I8o8lDI9P/gxmDLcbk8WvcSK6ZpOD2V9DvZcn6W4eTkJuoXAmf/t8GYda+J0HO6Wi/nBfgxasUYW7TfMxbx30YZ7sbxvnJNhZiJjIRbl91EK1sG4lPLoHcU4OkKxlGx9JluHI9Ilj9kzkp32P8CCAewJ58nYg8OM6NW8Nkj5LvztLqxBflEi4YINlJLjPrN8LTX59FwUG74z96YP/u8S/m1HWQYngM9o8dOzjNQGEi66uAH5+MwKv0oTDflUn+gJFY4c+Ru3E1g1OyYDBgiHUzP6W10Ux/qSL15AXlsCK/M/aJOCmocW9lPJYAx2lkxik7LyNoYLoktT+8VpvE7n+Qiph81WJPwrPxyGwARZMqcCj3mtcs1F1l/G7qaOBZIUE+HnCz+q++X9wgKuiGIURZCp6z3wBtF2NVy8OsRQrJHDpNm0ekJIX4hAv1UQKvJjqFq+sPEgEqs9aAPPVL/bOX2xiMv9YkzI45YrNccYhA8qWd9ZqVGP7n5Cn/pPA4XNVXLB1wDurIHZxPFcw5IgKd0Gm4vaPNn7dUaBvjVj5iRAPGxVEMuME3+nLiUtVtBS7gG7FcgKNsI2ZFMB4JU=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(56012099006)(13003099007)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qOBGdB4OMzytyqFg11cufB9mX0dm9W0QugvKkydNsO3zlAWJHKiXxJBLMTO1xVctKQDxGawy23pZJc1vrKaxTdnU39uome+F+BjWxqleYq+7VErfyi14SeL4sS4lDpN2ineZUYObSAEY7qb7IutES/JCQd2cN1sxnAZjAFu8dPioQHf608657LPufmrR6RMg1p/tTJt5pdXBs42PP5rIcxN5MP/1JTifXNsulrMc3q6u7uoMr/vFonPSA2xVnftp3w63hNvI5k1jGj5E/pvLn1Cr9uMdReFgt3LdvN5bAm6soNY5q8V9HCfZDdV1LyZCWuUYXYsTNNeHjSw2p8+ktJExkJ1NmeluqSPuIhVPx9ahDIV8u3f431LBfcZfXKcNe63zNXyeyqV6WXxWahwcVF48fV3R+GO1xkIinCqLFO6HRtxy2lUBo5tC0k9vu8qa
X-Exchange-RoutingPolicyChecked: Wh+pbTwEVPp1az4YwrXe6Bpj92JrH0L5H180I0S37P1dMi0PTfITC8GN9pVAY9b3x9luUd2DaTxcbDSkxzNPXztMW3tvfpMzMMT17rXBQ31eXCAo3jAJYahLSriQbg406eAYMRYVSHU834C480Gnxz+5kmbdt+Wlz4SIn+cT0tFmpLVnyyaoV9mJtj0+Tjc4WEkcfc6rO03ovvnMI2nW/xXTU/mjvXeeDRm4p2Ok21fFoFgpIq1CuEe2y5MABCSi/96ztcoebnSUxXkB+CDqW+QXKDVTGTnYTZjoyV3IRxZ5QDI0eDoaHWi9OHBbLEhnABP1lx7syP59zAuqI2+FIw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:41:54.0590
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa2fe65b-b0ff-401e-5c2b-08df5adb171a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4415
X-Proofpoint-GUID: oHFd4LcQMGEvD4lQ92Oekout6BItFDlJ
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b2189f7 cx=c_pps
 a=TofqhMGnQVwdh0HkHXulOg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=gzrfrlubQ6JTaFSVItoA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/dvciYS9famM
 OtQz2dM9tMNDZ/48WSmVDYNc6gDPxgdXnrZJdmIPqxzmJ8Z2/19nCSipy3m+ddFy2EqLXNuVt7S
 4Kok7IGe4438ELTAvvmJgv0bw3GUGACbvMYTopuRx4FJ9QIKPuI243Km8wk/h02drLEQWl3U0+H
 FU7wE8Vl993dChhQD3U+QCX72SLGGXlXAvIb/O+yIOgV/KAoe2d2hAFl9s9scGQ/sA05J3o6zzK
 5TQlVu9DY4Ldn4tZvzs8CBcU+s4wuDT/Tqmh2REFDMSs8G8tAeUL0/8Oj1kKsKF5PDtk5p8tLB8
 3u8GSlBGyAn0+Bi1ROJRcgwOWjWmrJiOwYKCGkN0kh0JblAARIEMUtcyY/xVR0McaLWqow4bv9g
 KbTP9iiK/dmU1LYib8T9QwFQPFMY1IlIxQB9uJzKQA7ViRDC6HVbforA1j6xAQs+FGglibZSKuC
 nCmcvb5ZZ/kpZlipLZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwd3S4HhGsSch
 q7BTazPfeoEvfhI+ugMiX6Fo3tdO3ASLBlUFrwgPQSqehsAFGyh+QzEdoo+n4DJ7kOe2z3Jf1AS
 qUizJQhiSPSbT5eEtKDgasM/l6bRXwU=
X-Proofpoint-ORIG-GUID: oHFd4LcQMGEvD4lQ92Oekout6BItFDlJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:42:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20633
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215183856.2604829-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 15 Dec 2026 12:38:56 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: cc064a7a18b0e7ff83d988c34ec9f6f155518ec1

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables
- Commit SHA: 75ac0b1a73a06714900558d3f26ef965fdc0bcf1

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



