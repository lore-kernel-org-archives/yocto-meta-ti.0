Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3786.1797363424375980318
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:37:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=IdF+XDO8;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=tOsapI+v;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgD51373299;
	Tue, 15 Dec 2026 13:37:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1wToN7nUmPssHX7yjgwyTG1AXXqnECkCVqU1XQsTz
	ro=; b=IdF+XDO8vIRz+GQmhsX+Ol3a42QVitHN1geJWTTuu/7YFXHe7nCh8QFV5
	sXdF6KCwTlRBKWV7xSGWj/bfhbOpge5JJpEo6Qyyfzkv5I+A5g+ZD48FWlH30RvW
	TK5TpK9pKsBdbN0nVOMIU5WR7HBc8Je4merpCCIWeawZ5etIi8SozO31IsNBK6S2
	DS4L+Eb8yhO9GQB9MKf8Un6bpmUWTf01qbKzlqLlA9qQ4QCRsrnPhJja7HUPlcM2
	0mMPQF9gYHnu84AgevSsC6GqAwVBlJ++uTtPupcHQptg4/QpT3V5zw6103LegUoZ
	YXAleGiLQJk56SWMetVywKn1n1McA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7vgb7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:37:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dxey8v5oFsnkDy8cmS42dYj85Zfm4WB86oimARws58x4ZUhjw1HtBw09CDd+O3V93ELGZjB5baCKIp1MIzu/jbSzhslxeWN3/4u5zA13x+NKvRWAY9WYDQE0EveHzGGu4hrxQ+5XyqUDVabyChATB1Dr76mY5wDIabD/iriF22t/nFa+m7wX6SVKb4RDsjBQRLXjOoiPM+G6G+8mkaOZU2zGRyctyXT1YkfLdL+RDUbAAdcbgfqjOxBYgWpta40zDk0hfNSp95EWYA/eMMFkjyKy0X8lz6/w19taNIyp8n1uJB8PWWD1o9VKxxHT4sMaWSruWOAFziv/vy9Zaar4GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1wToN7nUmPssHX7yjgwyTG1AXXqnECkCVqU1XQsTzro=;
 b=iDhAKLpDHmEAZJ+DIc9rdzN+Om1qI+JI92jyl2EoHB5cmbi6BXHwHoE+29UsQY3tf0WJisgb/KcCtoPPCFUnppLeo2u+xM6b5x7ZBIQ7XGinfMwfzupoKiTf4zEEouEyG6NhDqq7Bfi8sdYgvP+EqxMA1CsKz571HJj8teg6Lc6qvTdwpKQ6V0jN7csucDphzOLcjhQS3gXThu6m8gTAg2uuNeqjJ10pNychRHBWaSNucuF1ysm0Oa8GtsoX1o9k4c5VwSTem/fwEbyY1RaPdAZD0roYqM3igUJHteAkrvrYRmqsst4vBFTy0tloTcHO1Bx3rIk3TE3zY3YMD6kLXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1wToN7nUmPssHX7yjgwyTG1AXXqnECkCVqU1XQsTzro=;
 b=tOsapI+vQx/bm8Z5d0OSqMbg1q4YSfNvPTTgVNa4NIb6dQvACjKHiH9IdXcnJx2vT0r1X7dynP4+XHZRTojyWAdyXFeF74fKMwgtBZXj+JRXVliA7/sXrevCA3Tmu/byNLyKnSMcRYq7MjLHwGpuuon4Cx4Emn6gScC64i+me1ey/5ukxXTAmIXL6NUlgUeruAJ1IQcWgxlPA/+gJ3vCetXC9ayRjNiyqwtXo2reO6jMIP3uV4SZMw3L8iug7mjBGy79DszUjcBGMboG+rGAzVGloKVcSNq4JNXc/08r3FNSKE30rBAUul0kzLKDAzEc4ByU+wTXRIFN4vAzRI2qQg==
Received: from BY5PR13CA0032.namprd13.prod.outlook.com (2603:10b6:a03:180::17)
 by IA6PR10MB401760.namprd10.prod.outlook.com (2603:10b6:208:5f8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 19:36:57 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:a03:180:cafe::6a) by BY5PR13CA0032.outlook.office365.com
 (2603:10b6:a03:180::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 19:36:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:36:56 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:36:20 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:36:20 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:36:20 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJaKXp1007751;
	Tue, 15 Dec 2026 13:36:20 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B1D879A9C4; Tue, 15 Dec 2026 13:36:19 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko (TI)" <denys@konsulko.com>
Subject: Re: [master][PATCH] classes,conf: convert FIT image signing vars to boolean
Date: Tue, 15 Dec 2026 13:36:19 -0600
Message-ID: <20261215193619.3418655-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215193023.1612635-1-denis@denix.org>
References: <20261215193023.1612635-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|IA6PR10MB401760:EE_
X-MS-Office365-Filtering-Correlation-Id: b654ee55-6d8a-4fde-2525-08df5ae2c7bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261022115727099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|261026135527099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: 8ydsOXSB0REWUdBx04MMLnkRo+0LmprmrbLHCQyRZly06JUf6BRAA9ChXKWBzQ/3qhKwE9ATovSIi9C+/hIzoXWhj8/ymkHAd8KV+cwz5xQZ6bLhDf5WROuDWpWbfQYGFfHpl6ta5MrmwY007+ynKXLJ3ngV2zKCKf2WWi+ntyyI+JBqg5tyPRKhUz8j4UWrGmJgX8XGPZiyYJkVv6pCbAW7o8/YYe/ZVfyZoJc0G3qPnnL3E0xKqAhPeZm7Vp+GLQz6QnLZO11mz3DQrAArzsjX/cVn+G16j1qQaKSJhuncbJ5PS/vJ+ud1nRL7yZy5VLInvzy0AJH1/R9BTgGTtPPoRaoCiXYn/uYeMJQYgHME+jVnlPJqe2zCXMbhpl2jSXsxw2ch8dm4LokyyiS+nU43+KHcD+gbwKT249DKMIf/Oz+Z8X1vPZHbBxwobSoUmgBn2b7ATf0fifnrZFsrUdEkistMK0N3N8y1ghAa+5gph/uTzSdDfbdV124ZiyS2kLQIq9sudIbTHAEo9aiXNMRIh1s6HVlsbwHJW8R8fYYVPmsKe5VYaxeVaVJf6cC+ZZIHPg5Zld0+ZTgAwubQYeFg+/io1ghxnOd/Hz7g/00eOSz0btg4kgh1SlGnu88WrjPTlxV2HzANvdcD7H206UdlqLhbLsVYSB4aoUXoLMM=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022115727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026135527099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KJiyvbENB95tirQByk7ymwYu2exJPUKBO3Q3sLloD9Gun5Kh/ZMMSfonp5dqIWrmUqb+xEfWNu4SLv9AK7yvU+iHV3BMYgwFk97G4rpVkuQzKwHkSe3qbDhjT/gxTgS1QyplJBeWKOUhfgWOj3769i5zoD7jlviAkJ04ZEwzg2grkfB+Qwd0uNMSJclxhYf3lu96hCX3iZpka7F/VPkOebpEoey8miQEMYd79ca2mtGaJSsup2PeExDAEGoO3XrWF/ZcFVlXnibG45Ul72fn81GWJGdq8eTreojtysEbGv7PXb86sqLlNPStJLinfKjjeuzACeqfR7H78A+yk9gl2nl4YPDxQF8hrC/qWr7YE8mtCn+wM+8KC2b6wJ01U5NfNmSdWyUx7j5Bau/HkeVnDpo4/QZUPC8kwEQZCNfcA/ymaKFet3KhV2HCovgpVg6g
X-Exchange-RoutingPolicyChecked: Tf2ftC8p8ZeQW2u1p6Mw6Uy0Rs2KK4u+7/c6GHyNoG6bkd/Q7YUi4K/sbDppyyynwwYNjVu7o/M7zCwY7zxAgB+gvdl+6WnF2JezjUKhDHsvE+6au2tQQ0Ffn+8WHw0gBg1jPyOkN0qAgvKlAQh7F8pDKqL1Y4zkUWhSg0Jjosu/WzVY7TXhLPUX7wOavB890jWqIpa+xcRpm7PNCOaCb+K69DNjpsvDN5j7l+bIIPkxnleaAS+6AShQNnXJwHGF7hfA8xyNCyIgNRxoEriRR2OyKJwHc+X+Xdauvi7ElAZta6LBZ7XLp4zc+ZZ5OubTMGketHyMnUPsf5CnefSiYw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:36:56.9094
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b654ee55-6d8a-4fde-2525-08df5ae2c7bf
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR10MB401760
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX2N1tXpAFhxgk
 GDNuJm5NEKgqehdKaYYABis+pPb7WcSpAigiiSh03MJ8z3o0n7cMfHx9BMbxXLZXhXQ8wwYHjlA
 6fyc6hvJXFBvrlhKGRVRP4F2lun7E8ao5w8PLdCJ+p2FMONokGC2vK1EYV3YyIO82444B8pTyhd
 lu2WtC9kwNJeqY+OC7m3T1UyrddcDMtLu9UFAzwwgG3tMVzcrPeUMQDPpkAIgxNgZuZnmI95e3Y
 tgFWq4lZU2DngXr1leWYV6zJOe3YEWCBKdvc9S5LbHj5IQelP6PfVgatWqSne1xldD6WXd1ZAzQ
 n6aZ9yNo2OZlVjFVlUUDVibFaeUb+WeffihdloCukJeZjYA+3b/Q+3ABliNPMNlieOJSxEzQkdi
 jniRlvzw0v3X7xnq5UwalfelhyomVWqEPXASXqDjRkjGNzdYaqcYiSgtlocUOPBnz9fahlDsq8N
 rn4yyC6dCPPi1Auz21Q==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b2196dd cx=c_pps
 a=NuF0lfjhaYRYFIRzorixyA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=IQ6o6S40CdW5um2hDKcA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-GUID: 8KMC4HCRNJwyngO32n7FEGE-EopvwJ3O
X-Proofpoint-ORIG-GUID: 8KMC4HCRNJwyngO32n7FEGE-EopvwJ3O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX8PkFoUui+xNT
 mKCfilUEcaozserLZYc9/nuzqhC7Dznc2X3iMHFDYEg0fC5hjzdq+5dTGDSgNl1iGFjq2Zj3dOW
 hV6Vig2SWVvRXTUxCJP5fvZoUiFj2qI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150078
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:37:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20642
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215193023.1612635-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] classes,conf: convert FIT image signing vars to boolean
    WARN: Commit message does not include file/recipe name: classes,conf: convert FIT image signing vars to boolean. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] classes,conf: convert FIT image signing vars to boolean
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 14:30:23 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 5a4e34430cb34c54edb2a405c29023ca507a968c

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables
- Commit SHA: b606403a59f1ef44a37fd60baaba3b8c9fc406d4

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



