Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20775.1796156933740217214
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:28:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=a5cDW9ww;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=EZFLEbTU;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0CW11005690;
	Tue, 1 Dec 2026 14:28:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=xSAFeMmU4c/B/uDMiK/O3Yk7znGJ3VxQfdQ95IUCy
	ek=; b=a5cDW9ww1sT/7NPoH/Y/t3s5kCgBl56vckj4ljCtGpl5BnJt4h6oTXU5z
	riXeSi0AP8iKI7v602p1P8d6PeIDn47OEwTYqOvvbCO1u+OfniInybWJCWPGkbiJ
	ibzQieSqBu+X5V4eTI9rR1Et6pGE+xUhAy+8Ekp77pM+ww9kyAImkPcre9YN9D2M
	4TsY3ksah4XDjH+9P4CWDbDuwYd1fVINmhuUE50ufTIXC7ZthhnxBkwaHs30tqT8
	dQn5H66qtdiYqLqxnrCwDqKKtFzSJd9lrWRkxJeGBDO/6gc/vkoyOYXie4JDRM0s
	U1xHV38HvfmN6MncD1UVk0Bb0bi1w==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012060.outbound.protection.outlook.com [40.107.200.60])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j9tcvm2mt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:28:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O3DchfEyKokyNr02HGpJ/0871IpvF8G2JUEZmehNUHH7kELB8tOEysakpdte1h8pAXjDQ9OhacUHbJir+1ChkpUDVKfBcDz17pUpVyJWkgxbg5NKYTR+2vCOkiWbq+t2t6bnb7nV1fM4S568MCxJwvsm19jPLn/B4LdLZFgJQAYJzOjbL2J21FiXH/X3EdbOHZTBd1wiLw3so0SkQFprZHRLCV3dKl15uPCq35ASunPR2JTI63Gxrdq64S1Lw+tvO1cSigbDah6Shnv5NjfrWY4frlmH4LP6BEj804Obo0yBdHOFIkEbaH24ENfrtF5SzJfghEmx2hYXz7TD+Bglkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xSAFeMmU4c/B/uDMiK/O3Yk7znGJ3VxQfdQ95IUCyek=;
 b=UaOR2wm85QabzQ0c+o/baCe8R8n635xuRdsibGmyTSOk53znii5XJ1R7+7MGugthgR7kZchOBjKP3Du++n6aSd0wfRZb/FNZrNZ8C896r15sSevpad5Afu/OQQVx7SS1WOUHmIicNjq8SkT1x3FxAsKxYV37UGeFVT0PLbetpTgGWZy+1JsfzWem/OUdyz90Innh7wC7aHq14ldggDClG6bbiLAIdQGg56Gw0chZn80ltm5Al0SeA4tGUKCIpbE/5MiKa4gG0zKWWZ+t/DFLPNAXVoBI2gQ9Zoh9TdIrZBoOiajAFxsBV73SAMypKPOvxbOgRTt3lqR2HVdzL52rTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xSAFeMmU4c/B/uDMiK/O3Yk7znGJ3VxQfdQ95IUCyek=;
 b=EZFLEbTUuyYIFTcxQRTkQ/9AcedcZ5IHerFsG9diXNNTJ4+WMxsaX+9WGkyj0d7M95L6CvrPPpBDSX1Y3f5vcxS4DnWGBkE6SuW0EY6GtfM86XnsE9IEE6yHP8LBW3a76NwsW2ZcnVtDM9AKxN28I/dkVSGsOn6MRiczOZpVdLSEsj+DxGsXtgfodePpSjSj7FIehW1iUidotF/bnjTpgE/LSFj60+fBZbz/AaXuetnIUZf6H7wFJ8etGo0eKRcn3Dv37Qbzm45mAMLwmX+B1WGxJavP+xPw1BAyCTbYoWCaFEeKjRyiH93twzGa6mrmZW5P1tNxyr/CgrhplELkUg==
Received: from CH5PR04CA0006.namprd04.prod.outlook.com (2603:10b6:610:1f4::11)
 by CH4PR10MB892744.namprd10.prod.outlook.com (2603:10b6:610:520::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:28:46 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:610:1f4:cafe::a6) by CH5PR04CA0006.outlook.office365.com
 (2603:10b6:610:1f4::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:28:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:28:45 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:27:58 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:27:58 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:27:58 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1KRwlB023109;
	Tue, 1 Dec 2026 14:27:58 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D314C9ADAD; Tue,  1 Dec 2026 14:27:57 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 14:27:57 -0600
Message-ID: <20261201202757.1848472-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201200926.714696-1-reatmon@ti.com>
References: <20261201200926.714696-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|CH4PR10MB892744:EE_
X-MS-Office365-Filtering-Correlation-Id: 951a0c02-0086-478d-2453-08df4fe9b2de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: rf5SM+Wci1zImjbq8aNSm/ZYOfLpB2vf+yic1IgLrtAJ2bVIBqyedLAULZIVzj7eu15SpyQiFOZkVUSZGCFPvehGMh9ees5erU8tIeWSRRuZh28P/4l5bIxae8KseQFdn7aqBSNHv+LSEgQd+OIJ39RJsgS8jpkDQIza5H+NCf2jSWvVkQApzn44y4f3/A9OdedTpUSgq2Odz6HKuN8szGJIpujedizI3iCBK3XHYcMG/yCTOnNPiWuJIckGdJBtFism3JXUKRCaEA7SQYdR8XejOF1wG96ufmJp8A/njvcGqjSlSwkQFb/Gxg1zzQAauNDiViaXLvbDOWZ/jp7YQ5p1lqZofslfVmj0Qtu/l3b/3hC9kxlraR+EH6uC8WnkB2sk2lTnU/dsevSJNBmCiGv1f4HKR1AdKuCMW2DqbCo+os0e2ZW+qkOQRwe7oiERlJMDANhXffcY+opZAFEk6PWzr/d1BBnydeVYkSXD0uBcqO518p3cQTs2qAPbVVE0w9y/KG93Dpgxrgl5MNfZqhYbnjVY1g2lr48+wmDAhzOUDUjkmUwTGYAOWH/lvEeHEcymFSqH26CGMGMkkmIax0aOPrrDZp6OLX/M6Y0jLOfT5NKhW/0aBZn6sWcSdVzbTPmUuW1d6vvBUPVhFxr/hg==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uJLvgoY6xxKjPVkHK0mz0WP5q6juE6n6aRJH1Nm8AbelLq4o7zZhy8SCTc7Hxx9jSkGwzCYv7bArrxCds8u2xYpKsxibagkr3leemz65k+ybCWqHqnGxVw2KZB/U06aF4dvGDEUe9LvUQ7ZTuntVkERYhyX/G5d+FApB0IIo5P35H+cAYJtEzsmj6ipizInKupQTU/OJwm7PLAGByyVzXcc5EY9X57iiHq5FjUYs3U/7ffbm5FjHD7wYCaHA/L07T86XU2lcJJBWB1h4CgOUeS++W8ytyQAbG66CvpOAxTg6IyEJ+P3HeZOJAKh9A4B+5ySHQB6UmEvB7hRobdUWu4nT71BhTNm79t5Sr4HIhAUgklnAWtBGVlwmma5vGOo93bP3ZasgeqwxkaQTXpnx/rc6y+YkDRRz2GYy4tipXApLtX0Qr1cB5sB1FCXAGO9Z
X-Exchange-RoutingPolicyChecked: cTnvhht/hkLLm/qXnswj1M20D8+1/GP2G5qIDzNCqPmAEQcBWnQtq5j1NMtniErNcLy5gyuM0lg+kNENAFi3YdgYEDtvT0Xq8BL6+nHPgjzPd3ev0AhS37iMgSRjSLjat6ljlaxJhHYcIQndF0OPjaNQ9nQ3g9o0r8X/YU2ucz7LrjAR6R8XAO/UfWOVOaL8Zxf8mt8ps8QZYB3K4s0b2qMDNbEh+6EPcSpntyR4LsbgXYBpXDHcgYKv6k2D0ObxFOXY8+00xSbCU4aiVkx/AicRJst+MObvcc68vai+g0a9nDyUqI4/pLnN7Z0jQ2KFV6IdBfGYxx5Tfvd8L11FXg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:28:45.5806
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 951a0c02-0086-478d-2453-08df4fe9b2de
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB892744
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b0f2e04 cx=c_pps
 a=P3LZRqt57NYhn536gl30yA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=Zcf8vdYlKYQwv0mdi88A:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MSBTYWx0ZWRfX5Qgt2JT7lVj9
 XIi7Fh/ZmbyOjxpNrrT77ToYH3Ggjm1m9NOUKKpani95YyOAGYlbMHHB62XE1kHSB7S3dE3fAsx
 gw3SREeybNnPf1qwYMspKwadw7LUuHc=
X-Proofpoint-ORIG-GUID: jHKouwSCakUNdrqKzx9mOYQ8siGLNXoQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MSBTYWx0ZWRfX1P6nUQccEhZE
 WsrPVjUgpckwjuQp6Xf65hYPVQFPRmxmxVqog0724QY3YOxp8n61/8xF3zdbUp2xZpDQKfQMk6A
 2uVoqIJmc+YC7V0qKC2Bddx0bx8cUlHYcCuRnZv2BSkJmUPD6HDgEg/td+hkQ536gYzEromR/Hx
 UeEPsYCWonIdlnM7Nk0hywsfQux2f6bYnSsdoHbFTv+XDjYTMrfn4FuZx+NXoYbsmF/ieNGaPBX
 cQzGd0HHhFSyiBixle8jWG8uhVCZMaQMNt2ddTUMoyQckERAKmhJGrTDoDkpWS7if0UBeA24EWu
 ChIsgrRSEKJpJNylmRdFggCRsWYGmzEwtyd7uxIHz6AyIUWq42sF/heDUp6H1bAInxYigJXkDJH
 hQWJ0n+3IncljBvlD+RSjkUpf5klhnoszNsEovSRG94OGJKf2UPrELLwLuvw5mtoq5AYXBN9FwF
 8OyyKtN4EMCc4BaDpDQ==
X-Proofpoint-GUID: jHKouwSCakUNdrqKzx9mOYQ8siGLNXoQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 clxscore=1015 spamscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010081
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:28:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20598
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201200926.714696-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH v3 2/3] u-boot-ti-staging: Add initial 2027.01 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][master][PATCH v3 3/3] ti-bsp: Add initial ti-7_3 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH v3 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 14:09:24 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: 9893e164ee2ccb1359a46366148cbbbf32a95969

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-next
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.master.202611302200
- Commit SHA: a334e8514f71a9cee6a101dd0b51bbfd0dbb4eca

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



