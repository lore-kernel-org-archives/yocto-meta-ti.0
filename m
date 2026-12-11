Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18585.1797014189089402755
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 10:36:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=OrUpfVb6;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=NiMNXPPN;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BBIK4Cs3543694;
	Fri, 11 Dec 2026 12:36:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=k0nojegI81P3m9bjwkO6gnAZCahHruB2aXdPfgFAP
	DY=; b=OrUpfVb6960fngYk6HeBcoog8mXVOxsUFFe7zrx7VJCl8zH3XK/kvV039
	73KpnrDLE58Tc00iktzJgQS+w6URLJGrIw6UH25lpU7Nxg+V9dBC3wptzS3i5fPc
	XgbEH0nBJ4KLZ6BL1pAV8rWUg4N0rhPEpQsgBuXYaKQdmAWMcstLaDU48hwoX76a
	TyQ3vkpUsHbU5cmB5MorJLUDwl6KdZRComZHLXaiEjmKfObQ+dH+guMxQ8wDiz9N
	FoRBDCtMZLrc4bo6ydNkGYA55orq2uTTDTkjsFGY5rgBWEk3C1ACAkPSpxp0e8Xh
	GeY90/bzqPrmMw6WBQ3KIjGXj9yng==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010047.outbound.protection.outlook.com [52.101.201.47])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jgeb7ju2w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:36:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GeAvSTsFbolKZJQ8BxaY/urueu/ceRp8eFWDJjA2vH9hwl6is21VE8YOd/d6QtO5Zhk628DSutc7YyKTY1ln1UdN/N5E5UiwzSi45H9sZLfeL0NyJHJLJhQI653BGY6j7DsScQoktxg7HMPPuuU0q1fauvPNnUXvknksOcoi8jQ4dsPvGJ/ioSLTBXa80W/Ur7+TetHXeYY+xWK9Mr842HWCLRvEuAJ+tEAt7ehuDmISFnGGj5jbubfMzCfQBTIECAE2hAQ/nCn/eVd7sOjffB8TEWnwff1KCwN5wG5OCWMFa+jthZcg/+uBLVl7cVdiuEiICBxXdbXEK5AqiMAMaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k0nojegI81P3m9bjwkO6gnAZCahHruB2aXdPfgFAPDY=;
 b=D7Y9VSdLEwUwLIust83tbdN8Us/gxttWiw2E3Y9d37/38vkgsTIUOD3NnTzTPmNqI6jbnul77AGFxFbP7pbUXcznbyqnuWgwh6ZH3F2TjjXInDzhir6fSr4ZDG7WpTZ3EZ9+9CR2mfh5usoxjcgOFqNzDDxe9Co+hL/hsfAlBC3xASqLsNsr9A7u0bH30KAGruqRmhKDUyk0Clpa6awLghkiTuMhakCoHo+jsq5b0vmi2uK0t5SePjCYC1onuNd9nBhDQ8XTP0hQUUGR3i5vse6PG6d8fE86+xXllUsJFdfnZFFvUdXiilN/CEj11jcBPWKgYqZl3LLY3hRV1oSyfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k0nojegI81P3m9bjwkO6gnAZCahHruB2aXdPfgFAPDY=;
 b=NiMNXPPNDr7qt81mdvFlc7OPra5neLWRwMEg4tZRtJgcCf0MhTP4WXiSP8mkT9rAo3Eilt1eRfLlreqQ7awbt2SK0PYec3wgcDgX27G/5Z49+twsJym8/7hvzPoyL+1IWrS/pY0BIYtvjaW0LecJ8Misv6uT7LRmaixRj52XqXr5KMUPC8z1X6Pr63/AkrsKkwco8hu9Tqmv8KzI1ZqLFmwzSYz43j1xQZEVY12DKNNTd0cQu6PkJg9FrvjuvfSIrS0MfAlgsOlSX+XebGXCMNEXqtwTh3YtaoIlpePi/CzvevVG145NcWXYy/xY3x62oujFJXxfTjHKlP3iCiYGVg==
Received: from SJ2P221CA0012.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::16)
 by IA1PR10MB6688.namprd10.prod.outlook.com (2603:10b6:208:418::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:36:24 +0000
Received: from SJ1PEPF000037AC.namprd03.prod.outlook.com
 (2603:10b6:a03:5db:cafe::3) by SJ2P221CA0012.outlook.office365.com
 (2603:10b6:a03:5db::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 18:36:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF000037AC.mail.protection.outlook.com (10.167.244.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 18:36:23 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 12:35:54 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 12:35:54 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 12:35:54 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBIZslJ074092;
	Fri, 11 Dec 2026 12:35:54 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D53639ACF4; Fri, 11 Dec 2026 12:35:53 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: LCPD Automation Script <lcpdbld@list.ti.com>
CC: Ryan Eatmon <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612110612
Date: Fri, 11 Dec 2026 12:35:53 -0600
Message-ID: <20261211183553.1572072-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261211182437.1783865-1-lcpdbld@list.ti.com>
References: <20261211182437.1783865-1-lcpdbld@list.ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AC:EE_|IA1PR10MB6688:EE_
X-MS-Office365-Filtering-Correlation-Id: a1ae0d7e-01f9-47f7-d94f-08df57b5a823
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: +ZKg1ruwjtgSEAA8QzFtDzX8+obal7KytiYugFwfDfqtYZnXe/Amoc71+RCegm2dXjWZnlu7dyLiB9db6/lYBRsaF5HFsfTqczjJ9t2vvgeuHRnIyZtClYXtGi6xFlMPtH0AhfeGRbY7Xwp4Qcg8qXJfTjPWVUwRUbhphBAigicvf/iGSKpQkFGGPwufY3SPlaKRKhQ6TOgzpxhmRTfUIwag/mFl8DIdwzsNWPvuxfwJFKRHiuJO9p610REmcuVIouLw4xdSxuOK7ltpMCH6oCSSGP/bFv3RM4YkLFjwLAODWf6yj9PAA6c535zig68eOt14lFMZ8NPJlLcuiGVvsBzEwGWShrq4b9QkIJfNJvDxiYmPc7M/ecgCEYOC5Sgy/Oz9u5/ko579X8rmkQFQc8B8OrIG3H4AYyRWuRWqu9p8AJ9pIQK391EYXUCE2N1odWKY8gIn2xXCaxCAHvUtYcSUPE7fOMMy++l0wv6sZSR/NIQteglYyNf8k5DiO2PkrMasUA5dQtLt95k+QanYLFh2Ujt9BUXlEYIlY/VvoOE3+uRv8zN8iVZKzMYQBJm4SvnjLAcvcUu8THebF43h+Dp03OX0wPJoAYeR6rxJ51j2Xu0C6BPKvA4UJmT4QsMsmJGOhEDueb/PsRPufxkiNMnTePdppZX2q5hL5xPQe42sQsTvFxEx5IPC9XRLDogiO71bVbME4Q1g83dqUJhTRA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zi6XwLscpuaY6wHOP8UIs6ugbWJAZ89qMC0VgXWPYbKduBcrjA1LTFpS+hjU5Xexwtt47BnuvvEruxk/lMGPC6I8TLflN5X4lNGTkLqduCvhbogprPFsV85FnGcWQxGen8yRhZ2P7rzXWCq1bHk3OiWoKC2hq4c0CV127d8BmqZNW/7uKqvRcq1rR15/78i7aIy+BxMsFK7F4ymjR4JXevJ6mHCXWH8aJFWHvNAb8tHHB1eccfaUJiWWeRhdYCyT5iMJ56aW5TSIu4vd7RNLnTSUoHd0fg+FRlyymklav/9PSX6A/VjvqD0383urQZb63/9xy/WbnYaIfquSO+EXFg9tuxgyFhF0KghKQepr0K3VLJ6F8K5/yhx1Y9LKJLywNiY3bVEC4lk0JptxBFHLRj65KA16BWgC07Y9dGQ+Hwfs6aA05qLBArsSFqYizORO
X-Exchange-RoutingPolicyChecked: RRjlwL3MXOKBWxh3zw5svcCS7OSGLHOoJuyidpXtBH+rRwa47gEEf5W7eHGH2IlCmXYGglDl0l6dpJhbvxaQsgl+whrbJb6ksllgFzDT0/oIrIFvY67r2qkfn0igcBkRyUcQvPSptyRC64VtHRO2VC6/Hy24Q5spt3A3gfFLMHOE9XwE7SZvR3TS7/64B+Wh52OKY4/tys77+he+Z9/TGxB4xt93Sg9K+1RJncmXojt4FDHfP4FZw4cZhWiBk+vHlVzim4Dr3afEVIzyHdikMXilN5jBh2EpGe0iYDA2zh+M9q+iBGqL4EnnOIma/ZnTxOczemiVr6jelsbfbIcqcQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:36:23.0157
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1ae0d7e-01f9-47f7-d94f-08df57b5a823
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6688
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXy3Tb6c4djHhG
 C9xplUxZ5t3tQ0kRC8weQKgTRLaH/bu9OBVrSDB6lLeKWgFTHHNAOqu52hyrAf5cFPTrbPjvzPf
 YjWBqaKMmXS/g0xwJVRPimUJ1vx7RJdY/eoW32XU+ZWbN9ztnN78R4MHwrmdH+fetzcEkgmT8t+
 dPxwih8a+hffLnX3mcEri+zstIkEMxsSLD7+wPgmHDHu7CsDNLOVJZSFr503aAYTUEow6vrK0Ut
 pK/mZ5y4KfyOB+EfZWCHEdVjMLP+6TyuS62F+qaSwj/aCo4JNvDoC1ZOyl+dlQMCvzKvUcSalZg
 B3KafOcv/UTr0EbYcwo+aN5YGPMSlxeA1mSs8ZvEY2tmtXDyBGZENF6dMtMCzdyeyRKJde5mqWW
 eEKamoFiNL9Jr5RG7KU/eEVo4iW9DLm9e3HNDEPmdssSVxKSLU78xOy1HQ6X+xzIqU3Fy4hwWGN
 U4CizX/Wdo59QS0LGGw==
X-Proofpoint-ORIG-GUID: GfSBMjxQKoyA-VuwGaCRolBaF1lbmNDV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX/HloZKBukZNK
 VCdpgerhUHNHeenVnOfBgeaaljDHxsdJsQQBx/qK5Cl+2fsGVNhgt44zAt00hKKkJd0PPnYm5I7
 Gl/euggqZkZbZHTW1y/d1hjhRvAlu0s=
X-Proofpoint-GUID: GfSBMjxQKoyA-VuwGaCRolBaF1lbmNDV
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b1c42ab cx=c_pps
 a=6zE/HbjXcl5L3wBq6eN3xQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=-IAwjkfbkYPWAovTjIwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110074
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 11 Dec 2026 18:36:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20625
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261211182437.1783865-1-lcpdbld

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
- Patch Series: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612110612
- Submitter: From: LCPD Automation Script <lcpdbld@list.ti.com>
- Date: Date: Fri, 11 Dec 2026 12:24:37 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 1ca3f3f6fd0f28e738fe617186eeadb62b9d7a04

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 5fecc80d6db1dbe61150a7abfbd94bc2e6d64e4c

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



