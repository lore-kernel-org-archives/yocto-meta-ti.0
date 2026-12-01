Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20761.1796155905756719048
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:11:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=O9FzU4W4;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=umMliDw6;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J1QKs625237;
	Tue, 1 Dec 2026 14:11:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+wMKILuFuBjDhj9AW6d0RX6Nz+mILbGNtqrLMK/Ey
	yk=; b=O9FzU4W4zEB7dxDGW9K7flz6Z9gVQ/RX8bJK8h8vHGqvlHGIbezn2Fwx2
	HRpMddDrkTC2IwCdZMD71pPHKsJdN1/H8Pi1VSGDSrPZ9fs/XWvUQMGO3xIKLKiL
	4o/RbkJgfN5jC3nKoTqiVZbTynVhUvjXVwQdqhOFSuci/ZA3mLnqaCiNX6qHaW4S
	YZkg/Hw4J/q3ScjqlmMTnuKTP/szEpQaHdP9K2iBKAHIJJ3BwwUwxq8uQsfK2YAD
	SFBtL15FaGCvcQFSVOTBGUPTsP+RiJBCyZpEiEq7wL7AYwzm0XSTZoyX1FFBWNcH
	S4bkSbAI5arXcEAH/OtSTCPNEhkdg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013046.outbound.protection.outlook.com [40.93.201.46])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36d3nb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:11:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQnG+9hV5ozmhMryBMQCSed2OigYUfI3hctrIntCUez/jIuOX2YR7ySn/Pp3uGTeh8grBQ+llxbsW1sxOXISWQg40MxNna/HtUVx1MPOP5eD4UlDtGRqGsYe64naknJYvgSSpeiQ34u/eEU915DgoBXFzaVLbsYNOZ4rG+Bp+blFreAW70AUCAgSMpaXFB5PXFKL7wvT1lRNAj7Va6L2QPQnYhI/Z69vLS+mePFWUep8RO3ltt9BHqTReReeW8zohePkNF+sqGaeEXHABF3133VtKkCXGC4rNb4GpMdCXCGGn01pc6lnVudyWSvN0nEjWPjEDJCNiplCScsEl6RODw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+wMKILuFuBjDhj9AW6d0RX6Nz+mILbGNtqrLMK/Eyyk=;
 b=m/fuDDKMKR9pBEMeo0xe+tT4F2WHNsZKOJt3HQHLjefjzAjre+QGTpvnPBHsXD8LhyKS9fLWR8yugb+DHG34dE4xGTdIuZSmpaAHXKnoibk7jQopVyW59vyuf3Zopu/siZEpLt28ybgqUevk6wgImWIn5cmlWJ7/FBevFklvuk5AhMdM+p59vS0ndBU7EFKGk3g+dCOAocQNAvke9rENhx2faJA5SGAgJkZN+I2H5tAfTIEtgEcAn0MPGnv9ZUjgXJk67jhNGoPKhiSSAiYMbvhtUJ1j3jceOtQvaBZFt1Z4T/S/3+AUDXer5bef4PZVCigPn5oLoI3KnO4yAdsLuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+wMKILuFuBjDhj9AW6d0RX6Nz+mILbGNtqrLMK/Eyyk=;
 b=umMliDw68lfR4pyNJ8pwAot5uoLF9cYnP4D9si45Tp6cyyKPyHmsm73hYR767En3MWIM9reMT3xTmM3p0rsoWAd+m9vkOZ00pVsE30OLNen9imSj8KPgTbMprf7XgHohzExwaAgS9Qcix5trc4FR53atb6ZyR+ES1/MexndQJid9bhv2CmqfAFGLTWIKe4Aymt9zqOp7u8cGhcLnN3kYQMXZ4zUWiOZp50gJQOdQ0O4ZX2DQzaT4J8kkmhaVBIZY6t11cWe2/VZ2Devpy0qN0IrJ4ObM5VHCBhevfbMMmzfr6RiURFSiEhSrAa9tyMGQg2+kRQnU7Hcwcq7di049lQ==
Received: from PH8P223CA0024.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::14)
 by CY5PR10MB6048.namprd10.prod.outlook.com (2603:10b6:930:3b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:11:40 +0000
Received: from MWH0EPF000A6731.namprd04.prod.outlook.com
 (2603:10b6:510:2db:cafe::7c) by PH8P223CA0024.outlook.office365.com
 (2603:10b6:510:2db::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:11:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MWH0EPF000A6731.mail.protection.outlook.com (10.167.249.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:11:40 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:11:02 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:11:02 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:11:02 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1KB2ZY438764;
	Tue, 1 Dec 2026 14:11:02 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 73B329ADAD; Tue,  1 Dec 2026 14:11:01 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][wrynose][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 14:11:01 -0600
Message-ID: <20261201201101.1835264-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201200609.714145-1-reatmon@ti.com>
References: <20261201200609.714145-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6731:EE_|CY5PR10MB6048:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ddf5bbc-65e2-423c-07ee-08df4fe74fa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261009223027099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info: D6hh20AdL+3hCBZ/S1BD6keFR4gJONdcLBNQX19gBv4cZE5yU+1REFeK4E/bRrax+CxdivGMVJ11Au/R2mH/TAU+uDxZKX9cCk/mzMejme7bp/T7WNrI2CZMU+AhYluEAGHs4W/iExQq+U9vYk5kn862Gv7LUT/2e7FHwhG4WyHFAOQSeCg5FwddZ5oDb+1oFahPzD663Lpi7ebZhmlaVM/mLmbErSBrg/vcuwqza6ZU2YlJxVdjEiJgApzZMcs4Q5qAmpK2UCpKAc43dn5bnW459md2NbZ73PHFjNAE+4kaz7h58KtYn7Qh0w/PXIBvCauJpK14MWBWJzoDfbU8wuGe54COrzLpuMIWJG+z/sWFFD7w1YUNEL93yR9gpsFI3AtKLUkHwBGo/RW3Gmbu/IlEhk3UohgMUnSDfo7tcQzp/aAlPUAjbEFPnODqCeNiZKKYj7RNgrg6dD0OmJd9L+DE4k+jYCnhwyORvs62sbRlqRy0y7vm9FFsjTp+PkcW0lL51Si1uWujZHPwYpKAG858RovV7JL03AKuuUatug/BEwh4xDqyXecW1Yk6x8whPUGsRtkwFOQUajE/+DleGUiPAaXjN7I94jGVSewUrLQlj+feSf1OrsZkHf1fLrzoLH1HAw0NCkw4N0X3uL29+g==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3dBrpRZkWEgxlVpLdgRf1zdju2KTKIlndwOWZy1qcB3oWISSuZuDRVHFahv+K+koDfK2rOShAVV73VO7aFq0HgnGPGpDTak6joqtpVRjjuZKlMbe1R0qdylAfDjSD6IYQRKwACS/AqcUuUpvtCsKGJ635RhEJPKn3IeTpU8tkDP2bvSN3cW9KsOWmG1TVe2SdyHmKm0ysKeCK41HeUosOefE+dtHUf03xk7+3bk5nkVq+4rZKUk3RpNsR7vq5qdgM56ehnkBJaFCa+yGTnBSh47+GGddMIpX/EMCxsAJ6te6tBDLeXs+oTQ7dLcrN7Pv6F7dQTrTQTkMm1A5chchNVLeR5HwVtsQW9Q0BckKEnvEMfRU7IFLn5AY+4l4MI9U5kWiLPM53vQmBDq++y7RYK3bt4dLbtKzs2vPMRrKnryEgKlMJsTLig7X0uMUKfvb
X-Exchange-RoutingPolicyChecked: h/kPnGRN2TuyTM2Ji736BJ4sjYGimbjGNPENgP5NZgpSqFkNqGXRdPqsnuG218tsGq4APunm+l1l9dlUXury9CazJJ1rFfeV0U/OSliZ3iH99D0mN1ccN7saNyz9XchI2w2/QgtdtTYF6xtCT7FVu+XnRcTt+I9LesAhevVqHccrUWfpZjC3/hrRoXYzzu/00/Wm8FihvLI2kIYdft7kjbev9iuLaLoh79XaeiJOrGMtnX4m7qbC6PzUS0xG3CmHkYHhzzTYLlS4ArVIkHZvscanvUa4SbEMf/wuTUCXeuQZFOxBsFPxX4LM3hEs+pecHjyl16/2n8NospnFfwS7jg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:11:40.0818
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ddf5bbc-65e2-423c-07ee-08df4fe74fa4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A6731.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6048
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX+g8EkcedxRJG
 zifmz7a2QHChezkH2U0+9PfRKLf/tykOgj+8Nhj7vpc9L5BZUk7n9OI3Amic0qe77Ujs1+HtGqg
 +FJw6ayywb9kZ3vpsk3kC3VzNUpzWQN7A6HRW4CwIWNPY36OYwG+eP6ROgpH4HXgLVM4cGZf41w
 ry38w1eQoBzXE+GR1CAhalV6onyJXXz0r002WEfwoEqBf0uMFW+4cTepXpjfSTkL/QrVBwyspWS
 /v0+VonVa61EpKLPwNa4+m+jW7xgvOtUslOWgtu+YLtLx1dqzZdui/iFYif4cCDXI1PgyqMSTCi
 yhAaLboZDntPEtt40cwf2HVlxqMa+WjFjKSeIaDSxYyaQB580i69MmTcxLITVWTpK816KkYSZMc
 2sIN9Lj7r3aATFaLd9WdizN2SWsGY3BRxYbGA+eiQ2b1KBMY6IoBK96BKpLprs59jq0TKESEc5X
 CRcpW8W26z3bnHw1JyA==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0f29ff cx=c_pps
 a=hJOwGQj5EtsonyTFrxeutQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=Zcf8vdYlKYQwv0mdi88A:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX9GryD5tCRrIx
 OBj3A3IAT/M50GpqMJCbLjVOlub3Tm5dPg09PGQYcGUAtU4uE6+kqyGvPILCftX1ahcwTU6RY1e
 TdntBB62fvb5waEm8dZ+lYEebA0ZGfM=
X-Proofpoint-ORIG-GUID: urMSPJrCTas42WGKl9w81tYQnD6JJvzs
X-Proofpoint-GUID: urMSPJrCTas42WGKl9w81tYQnD6JJvzs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:11:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20597
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201200609.714145-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][wrynose][PATCH v3 2/3] u-boot-ti-staging: Add initial 2027.01 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][wrynose][PATCH v3 3/3] ti-bsp: Add initial ti-7_3 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 14:06:06 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: 62815bec7e2ab93d0f9ad8a68127a20b72c95230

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



