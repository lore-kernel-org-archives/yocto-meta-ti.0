Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14904.1796142600014451299
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:30:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=mfyqofJW;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=LjhTtu6V;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6bTb281905;
	Tue, 1 Dec 2026 10:29:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=JNflCkFnhXUgGEBNrZfZBQXs+xbuGyrLL/+DqbASa
	7w=; b=mfyqofJWeI+C8Pi3kpX3HIzR9EdB9G47G3a50cWiM+iHpKkOPscb78Z2Z
	PSethx0wy2KphYv7YTTj1sGQB9CdSQ9BmCvptPPs9Q27Dy/ZdKGLU2JTM7sn4doN
	ZqbtpyiFMGg8H3KSwKH9xuW+OZfJ/hIt0DmDJ7iA58Izb+uZQMNwZlczNuG4ki8m
	2sADqpiu/hnJTc49KPuGzz6sMffGLFcGKl3Dwk1Vy/tLdMVQaVJp+aS8O8EBBWgZ
	lQwOeZ1hAixRGeNCy3ZraT6kdfi+XlWHDZYqEgNzs2FDOZqwhwqEOfNhA7m7odtL
	vsGk51ImHeb59sCdlQ/Z2QeRl9CQQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012028.outbound.protection.outlook.com [52.101.43.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36buhj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:29:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D4a912lJIRgqZKuJXBFH5uMgrrpn76k5fKpFLlHrCpQM6QpGZ+PPx4YH90Ih7u76CKB0v/s6j9BuRAtSCN+2Sv4iE9FMxbrUwHVNbgfXEvJc3SVAHcQFs6RNHa/ZadIC4UgYktLeFWMhr6B8PFCLTlSsEP4mD2amULhHA1XUx2Sk8O3vTwjg+EnU8Ua4oYW4oAA4TKgpaJi2BMBp4gdJOLc3n3EpPG6PWGuO3HZ0dPAQhMCL9hRKhiTrepfpf/wGFKWxM2aU+IDN7QHLxQrKj5zQ1PMegPKGDD/gudkd4jwwtiHdogrAH7UL8w/DhmjAwMftm+l0NBcWXXSzGdLrgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JNflCkFnhXUgGEBNrZfZBQXs+xbuGyrLL/+DqbASa7w=;
 b=v5iu+mR0t6UObbFdUnZDrWs1POyQpfM426Y9Y5huYGPCkDYZxR1/iI7Nu2U29bZhsI2E3plaag4i1NICSd5+e3g8K1ms/Oq4Ko0ZizsYFNOufyRE6K55RiXbNQptOQaIFQV45+rDgm8HySrxPVGr7wNa4Q0Khd3Q1dnrTJQrJ+REIRn2bq2+FvOwf1qvgh0rYh9KiyeaZV3qc+z7HqL6xHyTNb3yba2j+TlgPXyeQ43RYycb8vySLyEnzXtzyYmJ+WGwRcuY6ldNdrtGemiOo2pxDPcG46/ETF8KOkWkzgMT/Mad+Q/X1g9g+Nv4vMl8JYmtVWUXFaJ4f+uLBcfcjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JNflCkFnhXUgGEBNrZfZBQXs+xbuGyrLL/+DqbASa7w=;
 b=LjhTtu6V4FiHT2TwkweGuBXQrWiE0+D3lEY7BnLdV+oZVfxXOzupk+pxDMaWKhIrAdz+frWnq7QYiEh/Xfogde8bOGzdSi6kwq8EsMy0Wr6OitIZEgmtYbclbjlcyoKGcKxxL8JHMzn9l/SBqpLOYFt9Cc0UmnARFo3mL7fUQ5g1EY1+kPt0N+RJEKsDrSNY4D1+JZ5UCVE8q+nfFtVMEtzovo6onpcNne5w1rvu+yd1rMyTrKbZEucQhlWsW0AH66HlQ+NcY3046eFad0pWqsCvD6XFsqUCQNSMkIEunMaCrpm2KCWTPWCvV/2k4iewtV0jPfF+Qea+tBBsGe779g==
Received: from SJ0P220CA0021.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::8)
 by CH3PR10MB6811.namprd10.prod.outlook.com (2603:10b6:610:14c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:29:52 +0000
Received: from SJ1PEPF00002324.namprd03.prod.outlook.com
 (2603:10b6:a03:41b:cafe::32) by SJ0P220CA0021.outlook.office365.com
 (2603:10b6:a03:41b::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:29:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF00002324.mail.protection.outlook.com (10.167.242.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:29:49 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:29:18 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:29:18 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:29:18 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GTIbN2783432;
	Tue, 1 Dec 2026 10:29:18 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B45809A9C4; Tue,  1 Dec 2026 10:29:17 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 10:29:17 -0600
Message-ID: <20261201162917.4003852-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201161119.4166317-1-reatmon@ti.com>
References: <20261201161119.4166317-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002324:EE_|CH3PR10MB6811:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cc7f9f0-4ab5-45e1-cd40-08df4fc85202
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info: AktQcENASuE421gHQkWZpUd5hmj7pnhWo3heniubIV7+bQr/tCHZTLLGgDsw2O9oj4jyQQApEecTslZATb8jqwsYvzcKWCq4knaQsShlGGziaO5783/xIvdBpPZp8P0uhIq/Y3duxnNYOueUEwum+pCPeQ1pfzBM1HivV/rZ+U8skCs/XouQaugncNMtuP2GFQ+WpbZFixFpXCn5aPYorlZmwzwFCUX0qSOzzsyI3kbkSuubbftEgzjqdjV9COipmoktKJwzerUXwkjRHF8Tf6kae94W1Cuv7JztPRgBuQFHX9YHyXA2Dwe5aMRdMU74SLgIWS0VPzn31N1N1fyT/2UNem24KrAXb/4LBdEczlpb682AzKKDPKWsmbazpYJ/yeGIyjC2uxBcwlgL9rUZWp1yFlWIm1BEJ7TdMWSPBpZ8KdNrhmLxF9bozr2ScD5d4uSo71RaUqYWdRcrNaPeB+Y3giOLlda7m60F/EJzzsTtbzd9J6w94Mqg7X7D46CFLDAlq5GqVQ92j9WD0QBVqyzrjrsXMwtRbsVr9MeHJsfnOCQqLqEQqqdx8yiRFiEzd5XSWWiCcF/bfz+QCdSdRKV09DPEUEnb+HcDrlk5cRJNLPRR1ICbefdHR239WjAEFsBGBXfyzA7ExUgrw/4yzA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iGeakh443PFtD8hch4sDpJ4jdBOsvysaeOqER/jflgK2u6jS3jz0cxZdFup3uk62neaW8/w56yHvYBjV6CwWUEw0bz270JDazbKsyXkDZ0PUzdeJLpK29AoOgqIfL9eGXpCc7L6UOH0GH48yl/1UvjbEwbOvCVEtVSlZrXtOae7ytFHT6Nk2FJ/NGDWJEs+WbLMxBWbCIrr1Y9d+P0ywuz9Hus3CnV1ll4sLvcIVlRHDS7LB3w2FxZtcSwyH7u50qhZ0UeIJ+ntS9UhcAxpJ7Pm2BcuvQAV+zprUIo6RlyDlJyzOgqhd7KsMdlhP1XRiyGQsfSdu1MEKYI/SJaE/+1VfsTELOpy243Lh+k7LrRogFdVsNEzdHAHFOoZAIosOqd1+JTeju4Ay13niVTcM8hyombIQxzeWJ6r3U9l0qAliwiQF5nBDVLH8wI/U554Q
X-Exchange-RoutingPolicyChecked: UvSmSALnqJJIcqEwoEMqZIhTaMHbQQ04dYHqtwcyrficTdfOUblylHRuqJuJZZk12vWD09qsiPOTodFjJgb3qc5KqHx/tsPYWVcea6w2/jkD64dsSqPsvaiJ04gUXqvmIxvZJUY9tqF4kvFP2qFVcx5Hqe4gVDmBG6BqbRrRHRI6CSy5r5JbOGq5aUHtqx2ny7aGE6PSpRqeqBUdGaDdrDmOt6S5WL+7D+i+JjDu+IJOGvPqYrktr1TeK7PJYSVo4otTpcogyehylhQMC8AuH+Bo9UjWy0pBmDIS8YeL38yPnLKnoM7cBQP17WlJs53HevHvbu/sFWx6maCwokG8rg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:29:49.6467
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cc7f9f0-4ab5-45e1-cd40-08df4fc85202
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002324.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6811
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NSBTYWx0ZWRfXx5I4qcD4kHVm
 Sb82tokqFN55adiNtL8XTRhJAlO7nCWveN9o9PX0EbuExAJoyKsYhqavJU7l/Q4LR26RqsLr71n
 7Tu3gcfxHVEEUEm9ZS8tE2wdEXlbY59FoJ4wox08VdObCU3lTvGjbI84xW0Vr7RyZIwS3IU7THX
 u+IJgHKVVEAr2+nt1BVHMRxsMwwEDqilpIc+5HIxaeyKmpEo+A6+OqNh5SJG5KxF2iNcBqYEu3r
 3NyPuMmJVSijqigiDscf/YB57LJp7GkAACDxSynDMotIIK4NlwDxh4R9Yop73vQStrHff65KzTb
 sMjlmyd+v0LJNBT5YZ2I+q3Y3f0x5t7bvq+Ntk4Y7VBXLFRgt/QRANUOevigYsGiu2J0WcFq7uy
 m6uDs7Je7O4kWuUYOH2sOUXotx8KLXbL6KWlMp6djK2askZSVGoSPiEGbK6U+5aQrh4OgZVzGI0
 iqVDPRoYo/Fq9dFfrgQ==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0ef606 cx=c_pps
 a=Ja4avHF4q49+S+GKa94BQQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=Zeevsu-nYCu88X3lcqMA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NSBTYWx0ZWRfX36FYHX/Chnum
 brxItZfMTPImTnr51L9F6AW3IVLnGRJUZACgnTpuLap1J+r3++WxlMJJMAMMXF1NYUXVGNg5QUf
 iwcoPC2ti6McobZpstUC2U9Fav4+9QQ=
X-Proofpoint-ORIG-GUID: 3DITsjkXPN9BzhaI8HCH9qs5B6rwh-Dg
X-Proofpoint-GUID: 3DITsjkXPN9BzhaI8HCH9qs5B6rwh-Dg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010065
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:30:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20589
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201161119.4166317-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH v2 2/3] u-boot-ti-staging: Add initial 2027.01 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][master][PATCH v2 3/3] ti-bsp: Add initial ti-7_3 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH v2 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 10:11:17 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: 4d6c81ab2593de0789959b6666db130f00b249ae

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



