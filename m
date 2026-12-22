Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73664.1797940284555730812
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 03:51:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=c8wTUeEu;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=iJulbaKO;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ArqM1164481
	for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 05:51:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1BINWp6VU8AYYAB0XAX4yssRdIej6fqoFW6G3pVP+
	Nw=; b=c8wTUeEuXe5g2a+uNX9Kz4JavjtFSrj+NX5M4iN7I/7HKoPilM/619QgS
	BFw7+0+071V5jCGYoSqI+3/y+KLk0ZrzUksPZ6ha9XvEAuWEx0l4m0Hg+iI3GLdA
	qt6PyWAp1zkQX1cNellYHaA3uWEsh6PaGmFBEKGkk2u0P3GJ+LpyUlGUinHmolr8
	/+nu0ORqF5s6q0my7dwObW78B1yswLRQYjvP0TU/MQ8ET48qc8ZtfWsm9ZO7MKaY
	mt+bsMMEUKaEkQ15SbTkFd6k4oh3vYcAPHMzG/VPKZEj5zjvGmu6q+6tX6NHGd/B
	rRtUIqkNdfVJr+CI/C+wB6U2hh+pA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012040.outbound.protection.outlook.com [40.93.195.40])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd61p0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 05:51:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KnsHEm1uqAve+a8Pq/ckUpAxFz4+35+g/sTchpxSG10sYwZMvrhgsHWV0uqvnKFmLOXPLAzxsNYsxxklIUVSHUjSWL08yu+g8RNnY6LJRGMJmEzZka+YN2U2TDiehzve9VkcJZx3vd8xGK4GK83AwO2npzSkJPLJH01jD12A/pLOLHaH2/QMVGB/mVenfCmgrQRsliuAtV0UL/ofFKcwlMYZ9CLx1wCOH6aeCD2ugJlxEdB8+C8pJ7PayMUFOj848HZ71aSJPB4t+cFOoW7St7ZX3Dn+yKXzMA2e4QZLJnlleQIeegd2XB5L7W1qxNDgjut/lytN7PGu41YlJmiTmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1BINWp6VU8AYYAB0XAX4yssRdIej6fqoFW6G3pVP+Nw=;
 b=QZx6VNAzUSMjnh7hxbEaKXSw6d2IL4S7Zt4vDrqFgqPnLgmgNfL9kLl1RMQCb+SJNyYiUCgDNmsD70SyhMWclsqpBNmn3vnmHeaE+IfCqIPB5VssTGEzFo9AGe4620PyO80xU9JatYPs+WKtdDI+AyX6YxEjKa++qyqXpsTSfkP1BZtnTu6TS+Z9XBzX+Uy3LW0qIhi9MSwnSnZnsXGAqu/d9fe+rc81eQBY4pbtItBPvsnxHB/BW/z1Zg0t5jh4Cu2Xl5aqBGzgDrysxzZBGxPxNWyFAsuZyRDZn9v1SRPpxJIn8HOcZ+yBN7oPlV2vCdxtWbn9nKGPSmSXPVjBag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1BINWp6VU8AYYAB0XAX4yssRdIej6fqoFW6G3pVP+Nw=;
 b=iJulbaKOXDTJL8KgH1pKfe172UB15Ev5LmNyUUCy0CfFaof7FJw6K46YNsANEnHNgbRUuNnvPaomNgyyVmguNRtFUtMKeXMKanBMkrLoeyK+owvvoxcc3OsBqkxa7SOqS6G9AvrCUKg/nrCf+tp4o21a4HlvvEwXe/En8e0+jjkXqmiUzBXcX5XyO0KM/TIJsl7kkic9u2if4N8sBsZWcdFE8qANoDaVGiKHNv+FbDVvyNSJwh0aRLL+h77D/hxm2SjbMBvKsIMnhJK81G7DBSHhHiJcNGv5bSJW2WRN1Al/Mo+2z24ondjpooTrGS2Wjop4CB25ceFFIE2tuSvP+A==
Received: from MW4PR04CA0209.namprd04.prod.outlook.com (2603:10b6:303:86::34)
 by IA6PR10MB997632.namprd10.prod.outlook.com (2603:10b6:208:5e3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:51:21 +0000
Received: from MW3PEPF00001659.namprd21.prod.outlook.com
 (2603:10b6:303:86:cafe::6a) by MW4PR04CA0209.outlook.office365.com
 (2603:10b6:303:86::34) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 11:51:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MW3PEPF00001659.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 11:51:19 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 05:50:40 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 05:50:40 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 05:50:40 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMBodZt125866;
	Tue, 22 Dec 2026 05:50:39 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 396FA9A9C3; Tue, 22 Dec 2026 05:50:39 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: MD Danish Anwar <danishanwar@ti.com>
CC: <meta-ti@lists.yoctoproject.org>, <reatmon@ti.com>
Subject: Re: [meta-ti][wrynose][PATCH v2] conf: k3: Add ethboot tie-test-builds configs
Date: Tue, 22 Dec 2026 05:50:39 -0600
Message-ID: <20261222115039.2379943-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261222114653.164514-1-danishanwar@ti.com>
References: <20261222114653.164514-1-danishanwar@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001659:EE_|IA6PR10MB997632:EE_
X-MS-Office365-Filtering-Correlation-Id: c73da7cc-01ff-4583-166c-08df6021e494
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|13003099007|22082099003|18002099003|261026121527099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: iP6ZFJIyzN1pBtHr8JA0n/vzxOl5I8aeeS5H8WsCwH0f2S7gJUrcCERDw9WlPKNGT7rmxZnAe/pP1/Id02GSMsgRWSene5U4MqiWov4zJW4cI0aFJWRw4VeApwyuEHY++QVQVd87QIUhmM8xKypX1VlN6jhc+Fe8uoDDD3P7DBsQDnUAa7VIjqjveQrNdRHmWtCre2Rh42DP2d8P9hedKHfeHd2gLaQU0KF1hU8EBKV6jmDFgWquKnvQPTWy+u86xqIb6QP+gSNAwY0I4DsXdsm902fM1/+O0ge+GDhVJZ5/UZDUiPTDPvPKd+S//SqO6Bpwh7LKcndUClhNuU5NaCumGs7UKIEuTZCeUaXmsQrEfm0mno+T0e4PR+7pPtjjYaXQmxYrTpAHf45XvVjbqvCXYLVaAiPFj6K7kXbkPwRx5pBubXCMQv7fRnUlO2BTm0IEJQm1P09fZh9TF/0Hlgoi6x4jP8tZLOpOLDcGcUMQYl90qWSQDitOGWmftOFpm5GRm95Fr2CVx5/AX1DorQwp+SdjuW//DNcHWPloydsYhyYfcJh0OqWfHmVG+eud/kZuiKy5RQzMh3/jx6f6fqMbKlt5UeslJyITsrsUW95P8gyGWjv9cBsntU2ynStaM1fwYIU4ww4NnxgcDMII2Q==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(13003099007)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ze/mCSc6N/uwoOt8yxJ4+/afHT0rCHCiZ+dwNZC0qNva1SrDcRD0fICn+jydxGxOkKBgfldy1EAezmi+bn3VEcnayiRpn0gH7oKwfL7pXErPtREVo1odJ6Uu5pQST0Y/cM6MAuJ40AaOqJEkzxvDiUpXShP9+myiYLMNUy3cRqdqcshN3UGR1aGU1Ik2Qm/nrBBsh36rxhBVpNkrsymFs+JhsLzQrP8sgjic3YVXZy2I2fRIPHXqusK7lbsbbOVHZNkEm70ev0y1jgjEUWPU+7PXQ5GKCJA8exu/bR47Y683HFz+JbFlapjmYn+6HO/jYakaCTkZyg0xwsA1NZc42ovTgvjCwMIC2NOrsWWn5yH/c9PEdChBamDRIaGcTHAMcwT3ELgxrxSAFg5I6YdT8mHQvQuZj7dIy2f1blksg/1o9j4kVhuhuHUMg3dhN/3Z
X-Exchange-RoutingPolicyChecked: Qg2psh3aJ3S44nw/D5lo8GAJ+x2Ch1Fv15clJdJelna5kFOxBiiNHN2tAJTyYRae4+G3bJDyYuvW9mK/dgdHKPZo8a1n1vganq80l1NAtMNY58RUzWD1SAFdSBE2ybtXtImu+jsCVorOOuycCW9Jb0gMGi4Sm+p0LtkWDi8C8zClpW+UCyqfsiuZcOucnLwpwqwnQAZHt3ODlgB+NZbGsmdt0WDzTD5UJqf5nlc8V222TBHcUBq2LlrROR01Txnwmr+rK3e3KwvRUklg3er7/lRzpglvjyKGYmbL2AWtLvhZLZlmkiuSlMyMFKSpVIi39u3XIh6gkbHdnGDi5XX7CQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:51:19.3747
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c73da7cc-01ff-4583-166c-08df6021e494
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001659.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR10MB997632
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfX9MtSzMQ4TXfI
 3XXV6crTklA+Qv9SBpGhAFjkOGQAu4D71pUc15UeesoAi25Cw8PG+/NtQdRLllnFM+ghYbV01ea
 SFyTNfNao0vLSFo0vlmhyW5WedMP9SpzpoGP7YtoX39vafbXXDb8/f/svVsc43gMOdtcm94u2ZF
 a0uUpeXMGsNePmDVFmGDv7kN4uz37yt3pi5KYeiFl8ISzptGkp2VyUpnC3CKCmVZr1Yo4naakpO
 4l8cB3Cii6pcZz86PKv6X0iL3zvg0pDEGUzGCbqQECjPljcdiHBhAGn+iaV758SKeEtl7r2bqug
 IBkZab9TFZVGNp1Q67+03424W0sIxJPxdMSkgHwbzzX6t1oXYLi/A1xHSanp7GVP63lBVc4ojAq
 YhEalZG9TRiuM2vTy41D/KJ/z41MIqvYyhPHGxFxIH5pBtsfbI1JD9xlHWGPIKDfvo73oiVa67x
 zusk8yhUbYV1YyQxFtw==
X-Proofpoint-ORIG-GUID: Lx_IdcBFDvZT0YMy4p-USRuCrE2kbY2q
X-Proofpoint-GUID: Lx_IdcBFDvZT0YMy4p-USRuCrE2kbY2q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMSBTYWx0ZWRfX6H/uu+4X0GYn
 BxGKt7RvMqh4aJU3d9KudP79fwZux7p8LgMSzNonCpb0lzCYpDzcKbts02BV218xqRcBbJnb2cZ
 TWr4tbH6aKCwIGlEK4etHdMOFsXsUCY=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2a643b cx=c_pps
 a=zWRuVz0++A3eh/KBGeICZg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=k-42gJp3AAAA:8 a=SBhwZG6F_TR7C8Bd0qAA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220031
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 11:51:29 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20660
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261222114653.164514-1-danishanwar

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][wrynose][PATCH v2] conf: k3: Add ethboot tie-test-builds configs
    WARN: Commit message does not include file/recipe name: conf: k3: Add ethboot tie-test-builds configs. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Commit message should not include directory path to recipe: conf: k3: Add ethboot tie-test-builds configs.
              conf (COMMIT-MESSAGE-3)
        patch
    
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH v2] conf: k3: Add ethboot tie-test-builds configs
- Submitter: From: MD Danish Anwar <danishanwar@ti.com>
- Date: Date: Tue, 22 Dec 2026 17:16:53 +0530
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 9d2e77ab7bb57421b0b8604471e39abb27ec032e

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Denys Dmytriyenko (TI) <denys@konsulko.com>
- Commit Subject: layer: prepend github to MIRRORS
- Commit SHA: 43bfedef6eca53f170a3037ed92a4e5c21ef5f7c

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



