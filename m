Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.932.1796401886371505516
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:31:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=PiCugaqB;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=raeWeOic;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERk954132312;
	Fri, 4 Dec 2026 10:31:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3
	Mw=; b=PiCugaqB0cado+iRT9L+DenQalF35R67mQYRaUXgUzttOT00Bl/1IKyqK
	PXeMq+M502YX4j6dzGUhOkwv5oTJuXhvYOddWVz2pZL9z7Jwoh9nQGqz0HG8q7rc
	m9xDVOtwZZoTvqDdbYGBoUb/PmMjW+tCqWW72chmXx7kVEpk6VOV5CvQZ1NzV9F1
	vTQbisR0yspQ0XBO/bDodt+uytx7Dd0GraOBXmnySnFbi0QeXpHFwo8mjizulUbE
	bmc0mkWHT7ni7IEPlk+BmvgqonZps5e/HNp8Dyvni+jZukZkBbYK8spepiNXRShF
	HC5JhPkUVLZY9U/rPK7mg7ld3xMPQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa13ay9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:31:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ko9qMrdAqUn0n92pwpzZN63nzWIX6h0iwbrszqhS+MUFr6/QWFtAad3oXsSVqObXLDL3WobaPnEdP8WYr8BXUZr+BLuJ5+6WlEHhPvNaTj+2J5ofAAy8t5nCNseL1YpTkqMSGOsq7t9X6BfFUtx4gUmZ9+mIM7sNFUO0966NpGTX38rHtpwAtWMd+Y6MjbQ92iM4SudsfMImcdGQ1/r4DplsleZ0cM3DY01jV2Q2alJikWadKK6J3TFJWtDmQ4emtCwpNvUwvpzmRak6mH8naPJO8OmemqhUzpwrR7bZXWW44UAa4CkwIFOR2CUiXgAMx5cJMdaycTBXcHjj+cQZ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3Mw=;
 b=sR2EE9eWM5Ki6hRKE1XUndLdUWZK+ayqEvF2GZFdYZz5mvKDxMep4yERoftFPZbCZztXNl3GCj+6IWAARYVR9Vm0C/D1TmQq3mRFLsYl2lWwgLW2mhBBfLs4y67NeI15UOlKT8S8pf/Pk35B1k7Cxb+DQKSfuQGYVY8njJ1d4x5cLxsDJ1OCyM+gXhwVcikIjmUdxM36PM4aSSf5Zx7IIpvIMU3azYPeYlGzTJnaU/+IqImLI3AmOSVFwDNvZoley1su/35KxFb+DzBg7kqLIh2hT3IDzc0ZnJvKtYcwd1cr51RZgSYay+qgEexqsRM+6CVeQ5wfXl2MxATTuQLfzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3Mw=;
 b=raeWeOic8Qc7wOII5AguXVv5Pi8TPjCra3pBl7zkqhWNlEXB8zIVcPq0SNsyLTtzCPDJX2r/LhIFljfITZvJF2gXrE0HNEkCE3Lb45Gmqjfa6tReOVDfvdi/PgDR3p7je4Jd0dkNCfLpkXSwnRG7Ic6AtYctLpgzIxOJBhBkwBpP/Ht1bUcxKOcyvuMCQmn9uIyRx3F4qpJNKMvAMPVxr/9tXlxTyacY7W/33VvNLO+xv03qQ22TWdUODJzGKQpXXYTUlF0qoKzNbov/IK/MLGdTpkHSp0hKU3YQe7ML9kb66Ta5B7IUuJc+lam0UeH+FPgbeluH4YH9GL3gOo2oVQ==
Received: from PH8PR05CA0005.namprd05.prod.outlook.com (2603:10b6:510:2cc::14)
 by PH8PR10MB6575.namprd10.prod.outlook.com (2603:10b6:510:225::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:31:18 +0000
Received: from BY1PEPF0002695C.namprd05.prod.outlook.com
 (2603:10b6:510:2cc:cafe::2b) by PH8PR05CA0005.outlook.office365.com
 (2603:10b6:510:2cc::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 16:31:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF0002695C.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:31:17 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:30:42 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:30:41 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 10:30:41 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4GUfOv023747;
	Fri, 4 Dec 2026 10:30:41 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 0E4549A9C4; Fri,  4 Dec 2026 10:30:41 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] ti-test: remove pulseaudio-misc
Date: Fri, 4 Dec 2026 10:30:41 -0600
Message-ID: <20261204163041.2946984-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204161644.45713-1-denis@denix.org>
References: <20261204161644.45713-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695C:EE_|PH8PR10MB6575:EE_
X-MS-Office365-Filtering-Correlation-Id: 15154d5d-ffbc-43cc-7776-08df522405b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261026135527099003|10067099003|56012099006|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022115727099003|22082099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info: rOC9a6t7+BnZGVFQDCDkWtuAUrKHiaHLkbf3HEejbmF4mI7Rt2rkT1dw0dmQpEuj4EF94WGOx8RShSZ++NdsHJ8dzR4NHuYTkKp5DB7No8DPlxASKKgmUX3WNp7gHFpxCf4iddjN77fIVAkzJ9sXldX0RjK5C3O6RhbPrCiyBcMzvOjujE0C/Gq98EguexCHZ9216JtuCPGOZPdGaLGYfRb9kHgNiAzpkwrwbtiHGGS0BD83wuEEaKXqTAM/PuWeWazwvXN+sdNM24i33FeINzCbJbpAQc0DmLiwqSLNWBMk03/1ZW+YdjuBdKXbeK8k5bM4nNOPIIqUcMtvg5Jp+2uGCHFLgyCHE4onF9HwIVCoHJOmoa6pAFrV/BFnEMuPgjHBJj5QXyf1k/iT1uTzidDiLTX/sZZzFNvJ0XheM3+HJHDLITy0ey96XwCV47H+DP5/s5tywiO7XC2RwtacS654R0w3Znz1feI8KDPzIFtbK3Ele/fA7PmuHPLBPuPg21wxMY2/FMvMT632vsc5WLtKtAL/RCNqTT4UmN5Ge2u1LOkagLZHrdKo97lJtlSNuBWnsyLQzxr2Y6jZfkHb4YmLJEYdqiWEGp+PoGG8xzN/C0g9cngnR4J3luHGrOspqIGnc+xcub3qJQtxR1+I/Q==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261026135527099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022115727099003)(22082099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mglsaFqXSDpa+5XMFqQLzuxxo4rguvREtl+2Etnsfva0lkf23XehuTHtMAC2frMegNDcPFwitSX0Ez1fXQ1eO/64SqlcWYNdOz56TaixXtGehoRNZPFotr1lnk4BZkNT0hKWU7T7zIgb4l7wMartoW2nDtH0yHTeLfL2lOn1Iwt2qB1ZiE/dM0G6bnX3Fr2aAl0nSLJYO0nwkfqCa3kYdS65AimnmuruJ1r/csSbiDV3IaWot3dHSjm8mP4YNk4Ec0tNpjxBmLC2mY18b/cwPBMKzWuT4XAt1KcQnw3/5JwZzD8PCXoM+0Nz2J3B2a+kI3BpIeB4/1ohFZXpdLWZdyCasoBItuw/yFs3+bsbEms2J96jHpmHWoRBei3PzT9WeCiNu8d1zaZCPsP1NhOrU8ABT+lm2oVcqw59cmjI63AFJRXgxY/rFgqrXbFfeSYI
X-Exchange-RoutingPolicyChecked: C+2aIkRDkknYtOav7BuSiCDssRensGa7Ch1TXu9BcMJtq/8r8fzV+PZrvgdjh6c4bWbj7dP6JAnckeVKXR6cebteh9hMrQywfBrQ2S1L9EGva1avBUtvVvvtcHu/wPLjlQ3PptpgEUqfDiCMDVUDieUOrGczO/qIy2J6BkPuJ0I8rff3v2dh8sfLuzzvAeX9Wp2a5welWuf+UnsEt9XhyeZWh/Q9l4sgseJhvnLEiLb4MQsQJiUX8FdQkcwLBEQZ4cEcCcozG8PrOmb3wh0U63E+YLa7xlgV8DDUUhkEumqa66cgE59mDxKry1HyjqkywZYLMJ5yEysP3CEeC3qw3A==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:31:17.6280
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15154d5d-ffbc-43cc-7776-08df522405b0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6575
X-Proofpoint-GUID: cZq05XgidzJlreFjvL5s8WulqyYp6xP6
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b12eada cx=c_pps
 a=C68BMzITeltispUgf6+s6g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=a-CGDwnwlSQS433fJNQA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: cZq05XgidzJlreFjvL5s8WulqyYp6xP6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NSBTYWx0ZWRfX0f7tsK7FyS0/
 umSF4tHThl3C4Y7ykMlybI+gxG9sAPwuWnghWQrbpEfFlRp/EAdj9viZOODK3dBozyCljnP3B2X
 QGaJf5l98eO2HPBNIg1nCqczkBZfFfHU9AKO9pJlynTJChgnyCT18B1+oLF1JS4pLKKMu0m96FG
 TrYCZWcSGTQ1FgGpjzy9E6MvYAf/bZrmjeaLhj40hp8c7ZrWLYNtVvwEqResp3YGPGj08l35CIk
 C4RWiS5tqY+TzXQQfB1bOy8Dhh6h3MucMlh08WSHNHVi3zcv5Bp25GTs12NwyrSn8YxsKswJ9qA
 Se9eZplJiIjmB1iPyzUZ0ULaivBHWnSgfMVz5V8lVO7a42L3WQjfiMtifx15fY6N2nfNSAbjs7g
 9iTtUBoW5TaDiR0jNazgKdZUgn87uzR+rNGTgHA+AJ2K3f5IrL7tB4lH5AhKmb8SvHX+HyjQrFt
 N87sT7/b4+5fmjjmP4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NSBTYWx0ZWRfX0nexGwvIaqZQ
 oJ/zmgOmkm26+XyaDoCOYfb3rOyYoH3bniONjazZdeYB8UkqdaBqGWFj8ifi+cqjBzxgreGN8Aq
 mcc9TQm6gKZTfHeUj9Ks8e2QBiHSw6U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040065
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:31:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20606
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261204161644.45713-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] ti-test: remove pulseaudio-misc
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] ti-test: remove pulseaudio-misc
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Fri,  4 Dec 2026 11:16:44 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 4497e4b29827e2827558f8acb3547bb929ed7242

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: meta-beagle: migrate to the new layer config format
- Commit SHA: 3d6b4c7dd884669dfdf6f3e4676750f7e51cdd25

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: FAIL
=========================================================
master
=====================
FAIL
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-ti-%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend
    
    WARN: You might need a " " as the first character for the :append. (APPEND-2)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend:2
            TI_CORE_INITRAMFS_EXTRA_INSTALL:append = "${@' initramfs-module-dmverity cryptsetup util-linux-mount' if d.getVar('DM_VERITY_IMAGE') else ''}"
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-test/dynamic-recipes/meta-qt6/recipes-core/packagegroups/ti-test.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



