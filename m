Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15021.1796141832060315562
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:17:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=MBm6y7s2;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=BW0tHOW/;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6WVq666547;
	Tue, 1 Dec 2026 10:17:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=DlFK13/kQZ7PxT3gkr+9hJJGi9qXyMNHhKm3fK8rx
	Ac=; b=MBm6y7s2Jl9AOL+oQK5bEaDH9IDsHVnYwjeUIjF2tpYEW3241UCOqdc6H
	nEjieLijQrhWYHz0HSG1LqEuLdI3TdPX5A+A0jeBZ0j0SOKirmMWtmKo71nge7NB
	aztL4RFn8JNGAkv+VorUuBt0XkuzxAFv0gvZRwost5o5pnTawDnuJDFq//B4xXEM
	WaCGF1NyNutekRqRG36K9kGXPZiZHUiEK7M15kXOrljymKHcNFeL92XZwv+Sk55S
	t9PixrbGl/WWF6js1hRKOS54KJRwPBEOJtpr9t4VyDM0gqM1D4rhpuzgvntokYaF
	xtqnxXl5wUHH7XE7IKA2s7JYVkhqA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013061.outbound.protection.outlook.com [40.93.201.61])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j9tcvjn92-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:17:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZicR64BLL24sydbqZhH3kSuBZ78IM5ix6qnwIRgAl91iLNAc/+pwHRPTeHAVQ0CUXBHzrfacRC8YequvJJXaXTPafKoT2VAobJjMODnlG/XgZ6iST+ssS27b1ltwUhF2lxvzoxq6ebX9Qmq7uUc9GYic6GKRulDwlnHQQGBdDuxDkJXwImOgyPXEP6mRMK+L769gWRlcm7aAkUJKWD6LXUSosPvTs2T1QQ9FCpHG3I1mPvlNHHANC7W/zQSOctlK9cVQDEB9tFGKtv/P7fLKtG13+5F/iMaJByRGxHkpqsIQUmNv6PiiVn8qLT6Zxnzlym5V77Jc//FsugWyXXYGfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DlFK13/kQZ7PxT3gkr+9hJJGi9qXyMNHhKm3fK8rxAc=;
 b=Wd/bw+TgLhsuuWHz8ZZM1sQgGKr0C3fpUOypkujlPxr0opAcNFAaDlsObwZKOpftmzP6E95F+3T1wlfoM8olbIwHqMM6+kOUWzgLKJ9f521Y2ICh74Sai7FmQygc9pkFUG/Y+cIAQIWKnw8ZptcuE/YrXy8Q/4HlRPrxgJC6Br4nEyZED/tMuLOlsge1wku9bcF3VzjwnNaRb8x2+yQInvuHmsHGzSBCLo0iIhazED70NDDcZnNbeXVxP7DnG80GHFOwaySH/8g3bml85jrVQW/6utu4RYSGmeoEnmg4fnrLUxtvBHmsGmNKZUoVPvXWyKtb8ypQ7rPXlpwrvV4JWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DlFK13/kQZ7PxT3gkr+9hJJGi9qXyMNHhKm3fK8rxAc=;
 b=BW0tHOW/lET+AXACqaTBe/B/jBCV4Cou1aqRb1tcQR8HI8W26YD/GtSbLMnfP/pASbx6owN/TK8TTDBYvDjD4qOBDgl5EB9vD4bK3/n5/tgKv9B4AZHqFZRYts11P1Hav5QGOEQNXfL01AHF5TgSqBPGrocSO1pCSdyGmOVbzHNC85xScjQ1qmFIe7RhVTS3+mpEmlQD3F5Z+/qPdX4m98Sh0RgpgSJa15b8CqPjn+YGzP2Gcu9OMUeMBMYrKucAM/CjX34sUMHeyRcdko7vOaWK1CkbAtAllAUOMaW9+N4UkhHtWgF7WVaDN+rFXnw8iM5QxLFWV0GDX5J4B/jWsg==
Received: from BY5PR03CA0004.namprd03.prod.outlook.com (2603:10b6:a03:1e0::14)
 by SJ2PR10MB7109.namprd10.prod.outlook.com (2603:10b6:a03:4cd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:17:07 +0000
Received: from SJ1PEPF00002326.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::8f) by BY5PR03CA0004.outlook.office365.com
 (2603:10b6:a03:1e0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 16:17:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF00002326.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:17:03 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:16:06 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:16:06 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:16:06 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GG6cw2763510;
	Tue, 1 Dec 2026 10:16:06 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D29FC9A9C4; Tue,  1 Dec 2026 10:16:05 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][wrynose][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 10:16:05 -0600
Message-ID: <20261201161605.3897161-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201161339.4166714-1-reatmon@ti.com>
References: <20261201161339.4166714-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002326:EE_|SJ2PR10MB7109:EE_
X-MS-Office365-Filtering-Correlation-Id: ee3a802c-036c-4ea8-6fff-08df4fc68996
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|18002099003|22082099003|13003099007|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gvnWh9V1TpOElS+EPR/3+YOttC8cki837DUzSH0E7wd1Bsg5WWoxXBa6m95YFgemkv+UoNzO9zQ2fYeZEA5u5Qy/jdD2YrLKfDc+T5Tk1Jm/mRhRqOUd8N07pVfcEmsEgAiTS1F9MeEgyq5698xudhivkUztRI8usnFBL7hiHfvnjJVn+3qx/sqW/HSPcFxU60N104wS3uDI7xqtaBNQI0iq50RZrrhf3q9UHrjpOao16EXk4K4PCP7rA521GoMov+w2wefZXCO5soau1PfzyIKA5XyNDjfUnX3QwQdfVcgu9568xvWaUo3oBYmlhLRIFIHogJ5ccA1rt6yOgfoAHLRoJsA1BZRXoobRZ92W3w+C6zX0u3GKHa0hkXpOifaTZM10GsEMwzxKjoz1SUdp0oDlsSRxbpG2xe0oJZxlHY49G9O7R5f7KFozbd5U7Ism2luGnHXFzLju0+pbAQU1+Dqi+0GAJJuJXvvLkRQ3DBhRBRLtCc20Xy15slBclabXIKnpM6Afjg84wXavTpQxEVNx+cXl3GnlS3Pjgkzag9OyMG1uNLkXJ0wO4ZbQAJeu7EPdlNOZ54WjoN9GXMFrKtFebwO+qYuuTGqC6UU35Dr75QIrer7F4YE/46CCAQRr9NLv0PJfqAHpJokdQgNYLw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UT6GPZogu5SrMhDt8DEmwsFSA0PZltNCRaWnGs00Zclys0He8ma0tSHxnB+JvzbkIXRpW1ZGZ1G8rl9Zcm4FI4wzqppE+LWXUjh8XyVWL6ICnNJzK+mDTUk/xuBWsf4MbeNBvOeC3Tg7A9SWHk9j3Yl90sJVjjhKACsE08sWXxiktEOouG8p+SlTE2Yir3jkDKeqRddoTOh16GuR3YNPS74l3O8ZP0IFL4vkCO0U/Cnr19+ytIKO261h0SvmDXM7vIV3ZnQPLKFbzcRIzwVscIzpx9bTajT6ax8e9t5T4ewb4so7EvPl2JPn7Ohn59cCLrHU5klnjsT2IAaapqMc2hN8wJrUbNNz2i6YISs/ZSa1wK+gWe98LX+fCWbWifrLga0QVIFZNYbmpGDvPAo4rPVslc2RjzibiHgz+8QBDFQ27yTXKGO/OvSFOYwgr6kJ
X-Exchange-RoutingPolicyChecked: IHurUMy4/uQr8eWewMs2hOTRL+6jjbTa56Iaw4Dq3MNsiwIdcIueyjVV8It0OfGGe3ZJKYsNPpiflrvQXaeDwAj0Pn5fBvGPJLwv9nf/OUsgeDlMveZr7yja3oXLjALVRL9uS87/A53lHJmBOfimpinY1OXGxcRY18xbh4qmcFCiDzP0SgcQcF9gjDPCKjsCACgn2fJI9j6P3aAZZNqHxboYzga4C5NBsixhUJAGT4vLuOUZpXMrnVSyfTWrF3w1tUk0mMAxedh2huRLOxwPMwbrpVP58tRNUyNl9lc44OZuBXlS18KIAYJQ/hsxiOvk1THFbCjfQLCxEwkRlAhQwQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:17:03.9047
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee3a802c-036c-4ea8-6fff-08df4fc68996
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002326.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7109
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b0ef306 cx=c_pps
 a=fvoc8Rb8ruZSznP819E46A==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=Zeevsu-nYCu88X3lcqMA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX3IvFL8cFInrn
 NtetezQzv6+kQaXDSuEesp7Te9mzpL6DRr5JcvQZALnMpXkqhBt6BVXiNngXvp4Me85idvLg32P
 YxkBhFevfcAiX+EAk869mLf4AlhOBeU=
X-Proofpoint-ORIG-GUID: r3PBk62caC1_BpIPg8NiZtAbPpyDF4Za
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX5cd1WLrBWeUR
 LciDKZTmIFoS0RfOV6tSgtk+wW/ObnuS793R3uRMVYqow2uaT7rQVM3TJyMA9IbjnWt9S4nWSlr
 0fnYYzW8ADP6JvfUEpCJpUbkQN9ZkNDmXWmTrfZ29DCrfCCKXNmIIxXzeC5cnrHsjDLeqH5GXiA
 CVYmQDlnBLosIiM3LmGUl24rjYagS1XpV3rlymAR+6aMhWPo5Bsf2WRWucngMVAUGKTHWHhur0w
 Ij5PBsJr5KmA2WBdHkP75ryrrfhBZvejTjtSlKUWzjLx+ap8iJM8XcPKZ01wQs4xG9WpUHUpHCG
 PXl0zoIo0HP49MjrCe0IwN9Ti+Xrz+vqnuRqZ2SEZZGPa3ROxo7tOlI9zt1G0XGHFTC+qqQP1ph
 hjwikfpCU+EI4e6nWlUI6UWKkXGoU9h4g0nXwKLkX/Qa3hm6CogWuw8MmrOChTg5OFZr/nCYwmT
 NhrxhO32r7wYJModTlw==
X-Proofpoint-GUID: r3PBk62caC1_BpIPg8NiZtAbPpyDF4Za
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 clxscore=1015 spamscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:17:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20588
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201161339.4166714-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][wrynose][PATCH v2 2/3] u-boot-ti-staging: Add initial 2027.01 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][wrynose][PATCH v2 3/3] ti-bsp: Add initial ti-7_3 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 10:13:37 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: 7346d86e12b3151cea322c571b3c50f9669ce879

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.wrynose.202611191800
- Commit SHA: 06c8a2a00684d88aba4719f646c51b44c1424b76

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



