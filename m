Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1153.1796402456625499203
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:40:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=iHLGPFet;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=VFT7Y6Rp;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ESkSQ181333;
	Fri, 4 Dec 2026 10:40:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3
	Mw=; b=iHLGPFetNZ7P/tnfTKVxWxqS5fxjPhGLebCqGq8dMj8VOr8e5ZS+KFs3b
	9WBZBIaQ2s25RdNUKZFKRpYFMMSVpXoJx1QeWavNzpozrVhdb5hgrswSVHwOlNz+
	TjnvuijSOr3B0DPSDV+NGAX+GJAbGmyTtzGsKSiOr4Btqt0rfiA8v0OkNKkum33W
	OnKllLdoiXruoGQT2fF/QihmgI4Acxw6leu6WV3fzhc/b5osiUfLIU2EcGzw5UY5
	kGP9tEugIz34TtakvX05LkGva6tTlPWlAz3Muyw/0ikyFeU2lCr6BC8X6K1XGu8B
	jKOUm/8dHSTyESthLTu9Wud7O69sg==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbq9s3b0r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:40:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=taGDuHfwJ/zUEBLITQzp6yWIqYF50ARKCP6ijVT3dLKafC+g2JuWPH2zviyr+cVbmyWtPE9i1qjJfnIU+aQvgCv9lNZqHGS7Ajw83PG8R9q9nZ7broH1KXNnX98OKz3tMnuFjijO0IRLsN0oOBlKnxlyktNJ1qs4ABPK8iJhk0sIaCxRDl2wCNvh/atMdgUYp+++QB7KYX0GnRYxiXNBA3+fNOVq7Ed3dY+oIKGrd5W1Ckg5DxtCs7vwkBG9x3CpxWbobXvn6PA1YWqXkxLAndUyDuUTvYt3vNccKQeYZljID1CUMfT2jnNWoae2yE+E/sD2mkhAlGS1L8eiUCp8dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3Mw=;
 b=Y0kqoIy/x9vSB6aGMRUba68hQkYNL3NbUrUX6K1TiZVmVVbWEyCyB4VCsTRhvOE3CQd7PHkM9o2nMcG5zE7M/hMjP85jOJEIiDlSiKPFQZBZECuC7bMILXq1EaeZKBBESXD72sOAl9S6ez16ZOwGhnXHg7jgIJ5QRWjuqldFfn/iW3PVlIW8kVv1f4urNPBQirgcDcrGpW2b7XWGu3b+3Sp3aHYcGEiXOnO265AHNc4NQ4UsiYExZ6MhVFYFxWPJOFY3lc3yYS5Gl+L0D7ja7zjRunYaScqlEMHb1owNRn8z8zdkdD6lvhToSzxzL8zB49Wk/0SBjz82W5XdB9Uv4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FvZS0lVoE3RtKSJbh756kzjXxX6Z6HEYoNMmQ13H3Mw=;
 b=VFT7Y6Rp3bAZ0y215RBYorU+SqmHCvbEXsU3ygfJOSmiJr4HHyDIpPTrELeeepQj5v1ph+x2tsGRqRAbOfFYJWTSMEXNxx+JbBE/S0h0+YlyqrMLthRWNS3bWOfK6gQlrsd8Ovv3Xa/esLRe5WzDE82VIwPw3/dPDQAsMDiCRpyOgq2fRO1XYlf1GFBA6uX0NoPa5QpU6qmr4dBhdimbFqaVTpbWURaoCSEqFbMVmAsLPtk6JFIiTJqdlRP0aGfE7p9zcrpUChxkUWWcM/+/YWsH6PxuNFRT+o9jpJu9b+Y53WP3tLZSWaDy8oFwsOOhufXNIkthDDb1r4nPEeeE6A==
Received: from CH5PR05CA0006.namprd05.prod.outlook.com (2603:10b6:610:1f0::11)
 by DS0PR10MB6224.namprd10.prod.outlook.com (2603:10b6:8:d2::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 16:40:50 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:610:1f0:cafe::54) by CH5PR05CA0006.outlook.office365.com
 (2603:10b6:610:1f0::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 16:40:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 16:40:50 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:40:29 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:40:29 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 10:40:29 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4GeTOR034696;
	Fri, 4 Dec 2026 10:40:29 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B21D59A9C3; Fri,  4 Dec 2026 10:40:28 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] ti-test: remove pulseaudio-misc
Date: Fri, 4 Dec 2026 10:40:28 -0600
Message-ID: <20261204164028.2949073-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204161644.45713-1-denis@denix.org>
References: <20261204161644.45713-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|DS0PR10MB6224:EE_
X-MS-Office365-Filtering-Correlation-Id: fc8797c7-6c6d-47a2-248d-08df52255af0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261022115727099003|261009223027099003|261022075727099003|261026140227099003|261028144727099003|261102123227099003|261026135527099003|18002099003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info: sTzQJK1q6+WKXlsyGbnvgaIPgQhWhKrf3Oh7iSf8fLsgSJ3Sr0ywKRK790x1MDubTtD2uJ6RtvaOH2tSuXsBnoWcsdyNwvNetCHIH1F6c1hzs/CY8/inSviRO+HBwWXqAbKJ1sUrgzwAJ2vLGsEbGYdFBVoU2IvmMo5N7UTIMwxf5MYAc2CS4Y2Bxy//zm9gLc20C1uE9g+J0LZqD2WSiHcUHi/FcZpGZkHtuIfAc6uOv/RK/bEB5LhAF8U0A516M/6svfhVV7obL3CywvOfQU+x2y8kB2FWlqSYwC3rWMSuNeSKeleug/YY55unO8Ap35GEgXfC47c6+QLo6ODzj7+EJ/lyC3fVzEfzjzC7Jo7DN37gg/2kep1SD7VFUyQU2hikknl2+iFZ1U+9Rev9Xt3S0Fg0RH1R7k6d9y5j8aZiJcLB9hDc2PFh5ewco6Ifod23JCL9LPaKLuISOv4AxwsqoiY33fBAXbmLXGKG/jfIBz8kpgvQ21ej52RoSNiTr0Bn2NUhdPw7E/28oiTzPs7CTprcrK0WSyA1BGjPePPYSV/hQTXdRXKjJpTb5gfNuV3Fq5vs0dUf/6L9PGjN0iStdM+zTHxlptPLMqvVTsVG9aQjYYYiUuC/ueNHqfJIPSA32+SbwmeBWjVOExNwEw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022115727099003)(261009223027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026135527099003)(18002099003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6s9wAqHQCayPLQtuWSquAl+GeD38U2qLqBD0u1vsBmoonf4jtpMuQfoLmkIcpH33OcWaG34KZZI3vkmj8sI1yg5VqaUiAEPNQ6i8i0RALafrzi7fBN0tYiuDjE5vNrzzmiJa1Qv5q/oNSLD+hCG5IR89ZSQoFu21gHtKia/KfNEXaXujLBLpAi/3v3zl2mZEbhzvUK8kWAXRvvQyNbeH6yxJmqI5w3XHuSbOSA+Kqk9J8TkE74N9jLWcNdmHJ1RtOs4yYKUKMYAz1m7UBSU4T2AW5uO4+OFcZ87tKbe345+i1rFrbU3VErTr6BSnjeg0h6P/0fGstsC4n8/YFm9avDySv19Rn65UC+ubMad5qHg1XqIgnOe+jDcMUt3p8s4Wiet30zxJLsDLEdLp4o0unwF8oTSZB2kCQMPo+45VblxvDwH7a2EIjM+2WUh1T2PD
X-Exchange-RoutingPolicyChecked: fYkRoalg24iowaVsKOgNXZuwLcLXKCpSCBUS0LXwRdVDqMda2KFKevfOAIzQwL86rpaaYWOKIGijLLr7QbHrtBFSVlMEyqQ3CEMwvP5DpZIfgzcEDKzsCHc6vj52N1XiMMt3LPBui2V730+QiAStaKfVfG9toInlYa48z9m/wZnCpQ+VqYlCPUAnb4Boqw6mw3r+jfzh46a9BsH6mduM0HWNyfpnJgdw61OntDyep0oHrHy9SWQ/zQfla50/MleUK045ekrfxBi+mrAhvpZstSi1fM0d817yxf4FtoZM9SD/9d+9dj0XYb3Sg9fUvOsnW3uwtm0k5V8VZJX6FIbqWw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:40:50.2265
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc8797c7-6c6d-47a2-248d-08df52255af0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6224
X-Authority-Analysis: v=2.4 cv=TrJzFzXh c=1 sm=1 tr=0 ts=6b12ed15 cx=c_pps
 a=wVrytDogCwW2gNy9sPioUw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=a-CGDwnwlSQS433fJNQA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX4Yl4PX8W9EHm
 402u1O6ubFCpjiE0dc2A2vsRU7dXOKIe75xgOIU1TtHt9tVVBNAkRwXNo2q/kf5wLXS/4htnvvL
 sLve3/yYTwTHalAL4IZHf9kZ+P+o8JA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX/7M1yg+5e1YS
 3tBuXdi3X+FqabbcVtHlQeLJVBagz1okQPs2BcWtrR+9nCnUkKWV7L5Q0mQ5LnnUhcGNGt/1cUZ
 Rt40SMaV9G6U9oJZNmU27jV/EGtL+IoS85H0bQBOOhaq5SreJ5UiPaM3xqIOtg37RYX1yjEC7U3
 /2IQeGkV3ms3PDYVv9vuTNphB52jjT54ac2Ei5JcjwIFOOr8N3bRyH7EmA6N1umCPBWXeycRR/z
 QJeM2taJsrNMopP8esAiz/ZhdmccpbqNxbAP2FoQ39Ug6t189/1C3pMd7HId/5KNbf3kaT9lv8h
 0nQYqJyFCqXdE8mKX+e1snpmHmiF/KEw3+kfLUOEFlPq9v/A1TA82YPw1XqYyFRKiC6jyzQ4Thd
 ZnVISlNhFgLciQcfM3Wft0o/yE0W3l/u7vYKZbRIImpIhjSGRYL0BQQdBvnE9dnsbUF7I+e5RF+
 5WQJUBnpCFbIvHcJgrQ==
X-Proofpoint-GUID: MVKGfV9q5OojE_rdLDOaSqdu2sbKRXXg
X-Proofpoint-ORIG-GUID: MVKGfV9q5OojE_rdLDOaSqdu2sbKRXXg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:41:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20607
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



