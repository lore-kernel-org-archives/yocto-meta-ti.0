Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23033.1796916096737416899
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 07:21:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=kbBgezQW;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=uljYWvUp;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BABFM9T3524244;
	Thu, 10 Dec 2026 09:21:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VMxMJ7/TCVJRFBpxFv4bHFg5CBJqvZsU+/t8uhV87
	dE=; b=kbBgezQWE808C3x9prWm/T37Nia9hWDaTEbzJ1retrJPGcYsaK9+NdcsT
	+84yt96c8LgWttmLcMZAAs/5FMsrrR2/G60m/AkU3dLY/2TcZ+s8G3LUVjR7j0fK
	3WY9cIjIA2RBxwNmDPL3kuldMT20Dv2IWCdaPfxY2sgUAJm3PU1wBgt01kTX+fRa
	vs52C0KazUS3DIy/qpcPtkJ4JJvOzhI/AYHhzffXiOiTKDyNbokfLZQLQh+nq/b4
	EKZZKmdGIJokkJWKgLtrIjRRkJVBmp6QhqpD8eBc0t2l6VHTQ0x8IoaHbcOL2/Rv
	Y3H8KNwfzIJrhpP9TDYpyluGOAQTQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011054.outbound.protection.outlook.com [52.101.52.54])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8ds45-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:21:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QkW2MZ61zJY2TwOOIb4mUXy38OpR6JfiOCIA4MmKNlAEzg1+tqa6wBaYt57nHnzioM72YA/tvI87B+Kc3IiyulScnhWR1Sia3ykbt2hbZdwc6ASEU9LER0vsMrvxXuGa6aTffTpawNaC3P27MPlvdSUccwgGOPcPG6SozYeCMhkC5bXa4hHatnKN5hRRafpUVl3BrQbgcw2UkFGRCIT09tP2huaPYl0MJfil1RjlOJ7Y8Vsx/YeKc0mZ8oCJU5xOdPnop9rHc3ZmI18eXyWXSMlJyAumDPCyQJyQnYcOmqACLqjOgl3EF2ISF+RG4GfHcHm22CnmR35Ys40grawv4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VMxMJ7/TCVJRFBpxFv4bHFg5CBJqvZsU+/t8uhV87dE=;
 b=YeaqLl4zNThbd6oCbbweM2K0O9NCBNKwlIvqv9Dvx5cYv67LoLuKUo4EjsptqK3wBACQsjpGSnF3MOI5x8jL71K+qzhNC4T44i/MgcFTnnZznjuyrfI9AUIY7IUUvW52o3E77wAL8Pm7zH5qfuXg0OnuRcpc9DCmJmWObge1bDbHp50us5nQFwCW8fqJGfo/Rs+PJ4E5k5t5mjE+5iWuMp9Ln1iYtvbktawiLiEmHrYP9BnbOaxULUAv8fR4xSeUvJpvAuB9rEPQfnRvShw6Y/tYE+m7cpSYlYx9V1ONvesjYvfF41GiMXTzEk+jFwAv/VXgIjadFLvIKSEz+4mDmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VMxMJ7/TCVJRFBpxFv4bHFg5CBJqvZsU+/t8uhV87dE=;
 b=uljYWvUpegTQ7j7AorFyW/+itiKGhHH7zuMXGKympVwWW2enIUNJUtqR/F7G7YZd+/1a+xUjouI8jjng6TLAquwf/EBG/0HZF9HKm6RwkZfBrhQGgsV/yx+ukR/KJDeso34vRTG+E+FYuJzx/sMzjjmG3BL6UEN7HaNhu0qnkJ624RmOc4c3OOhZpkLzkzuxrK4uyXG5UEgyh5PAdGkD/UC6JjZyoJ7JGkAIBz7+cFLvL+hcqntTbESMlS1cU4T7sm7JJS4BtisFD68eDjtjhcS9pzftzsGAVlVuXuz1byqOWXLc3hCcWPDFZJzCr4qhelOwWvniJ/3j87c1iVOrbg==
Received: from CH8P221CA0012.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::34)
 by CH3PR10MB7958.namprd10.prod.outlook.com (2603:10b6:610:1c9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 15:21:29 +0000
Received: from CH2PEPF000166C8.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::2f) by CH8P221CA0012.outlook.office365.com
 (2603:10b6:610:25c::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:21:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166C8.mail.protection.outlook.com (10.167.244.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:21:28 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:20:59 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:20:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 09:20:59 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAFKx7o451388;
	Thu, 10 Dec 2026 09:20:59 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D2FD99A9C3; Thu, 10 Dec 2026 09:20:58 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] check_yocto_rules: Adjust to new layer changes
Date: Thu, 10 Dec 2026 09:20:58 -0600
Message-ID: <20261210152058.4062714-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261210151702.4144923-1-reatmon@ti.com>
References: <20261210151702.4144923-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C8:EE_|CH3PR10MB7958:EE_
X-MS-Office365-Filtering-Correlation-Id: 424d9e16-c040-4571-81e8-08df56d14358
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261009223027099003|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: BOBVmogX6vP7DLm0r07v+45O5HwVh4NXQECKtGY9Q6IwIi8zqp4kl7wmjCrFYG4cCz84X7eOPpvtlP/4UYmKUvw3P8BDo1B5Ma1ozzzWa5RIhjDsWY9eQqxRHh0Yp0h7ueQmowLVN4DELjLTBzItvTADbX8AnFXLMJ7vGRkqtO9JYaYFHfwSRxVx0SLwDNzqQCXE+MF1esNRs8SvWS2nGH1cYwtPmWfCKYZ6jTszp5cQ9napnG4iP0dz7PlJlZOQpZHSXW5Bhif/ZYTCoKtf/xnAfssXSmsJsWIIfCdrO4SAjjXVRo1VLitsuG3pFvqQxC7Vve7Lgz1stVoTNYrkQXDv9tN5+Sg6KDKwI/bdEQZ0oIkYMdI5s4NcpXnUq5H9eSfdPY2+1aGZ0tt/MqDcZG462qGH+FEzqX2H37BAKERiYyedO0FNGxDD95SmGXUxBW6tL/YRrhHedQXN3KOEtoyesxEBBsvY4DHIJLR0pwTHhg2m2/DkLoj+T5DMj2Ae5ZYGUqZk77x6rcXiU+9MEUQvn9wadVB9NzyMa6P2Xuzz7OBS1igIQ+b3IeyrB5/NGc5rlJra7Ct73r8SOdKnVtPdGUY/+tLkjYNuZY0/E7Z4mVIR93LtPPSCCbkQLFAaknboMndqADVkhhYN/ON1yi6EKsFomgqk9hQ31XfGf3EekTwnrIhURAG5cnELi/zvEw46xlXWAqQoSCkmmQY0Dg==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LYf6/6FQ1ekDRu5OZzLD4LSBpuZvTgMw41LtIq4NXYMO0vMCNIHU3iGT6zmt6CxDPUiGfV+LTJS0tx9oW5UEs7YxNe3JybiakFkw+5cjTtSFoRM/gV012FXqcQE4PP8RchCTZAuChDO4Lcl/0vpgGE+3TctjDq6U5kFEwwan0wQFE2eZP3AUrGzM3SMas6L0vIyRhrFXipjYjgPwTywwj5bDVbokb82ZZEcsCCwvujmYpiyCZxERuKIpSX7TvKaBYyXecxBQZqBzLwoOq/nF6XqYDkzMlEot0NjI8I38jGLLH/BzghwxIIRXfBdpWdgMPIDwZJHNNycMYNh7u5Ber9cqiDjo8qF7u9iyE8kfx8D3+/VGHV2QWZZ/uc3XIBRQoDQk9tG4X9os3gJZQomYEQdd0Eygg+Ip9NqmpOvzQB5Tdntn/inrYcFWMHX1qByR
X-Exchange-RoutingPolicyChecked: AkyP0tdD+DNUUZIYB+QtqZu0crSVUkrkCHp0EuPzV31ltuwNNy40lQ+WZkG68hpSDP5pfW/Il5fuwIDGW8p9DcV/Y6Go7nVTAbOtf3y33gCSAVxX0vqZOzuUVQbuWwmhwqG1xMGmXgSRMaVZCR95HBZ88O957BvAqtDGdKH1dg+YDg5znvDHTsbkvIMxQ78NjPJ4T8Z86oCKE3viCOFC1tRSFrz8JSboacTz+3YPOMG3PAVUXZSjjeu+whuxuMo8hgMTGwr4MFsLOCHXg6kxY5n5YtqmYGeuMxQ4AAngEbCSO7ECKpAk0oU6eo9Y4uKN6ANNd7p1y8AJIAtIwO+CeA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:21:28.6856
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 424d9e16-c040-4571-81e8-08df56d14358
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7958
X-Proofpoint-ORIG-GUID: xBO0k5e9QayPiRMqHKCw6UgjCg-HV4lA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX7uLnckWX9enY
 wLGU9hsI3ZCwv5zzm2PHxBm0B3/n0MW8TUBRnrti1ObkhAkozOXY1vSxdqA7bxRqozelE24g1TY
 jl0OBvKZYq3LzBEzbVkmvtcmSEMO0U8=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1ac37f cx=c_pps
 a=i69ZgmgbQZPDBD2C4G6j1A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=j2YwJJkUWhXTPoA7HFAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+lTE79VkGrt+
 ZptWAq4CFtDGgPhY0zl4n3DCA2SE97x4PZnpw+pFvJtqHUZsKTRfBRQnc/0aDRxVcLfmCPviMor
 BX02A7qzGQbvPqJV3YUx0PqjrB0/APDq9S1sijBMIH2lz/Cw4Byq1MYJhmgOx99P4D3aDOUY0z8
 rKfIRjTPdMtKio38Y3TkMeh8Kjfu/ZIBRFbF60CcAxIBJcu6gQZseh/78uY1jVVggR3HHzntTW3
 Cgst7SyawLWbfYkdWYxBmcprvddgAD8VQhXUAOfyjpIPU0PjFCmoi8lNv0bGTpHmG62cYUbEFmC
 rCRtqwQuBpBxjI7QeeWTIJB5ImASbupOA4i925lipUT5Uf/iUA/8L6BGKUMmfdT8fgr3272SEG3
 DRKKsA5kkAN4IjXDUHIiV37iHCVzofCtJCMB53R5u1q+vdRZLnPuFHe+VUebHANNxblYv1U/FYD
 xpN03C4yUH1qe7H8inw==
X-Proofpoint-GUID: xBO0k5e9QayPiRMqHKCw6UgjCg-HV4lA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 10 Dec 2026 15:21:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20621
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261210151702.4144923-1-reatmon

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
- Patch Series: [meta-ti][master][PATCH] check_yocto_rules: Adjust to new layer changes
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Thu, 10 Dec 2026 09:17:02 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: f01fe5e732d4d405ccd66d4f31e48d6d0ca9896b

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: check_yocto_rules: Adjust to new layer changes
- Commit SHA: ce7864180a8638abe0fdbd07bd247c1b0a090a37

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



