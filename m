Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10.1796833379721920588
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:23:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=JTZcihiK;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=qd94jcPb;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GH4iZ1462980;
	Wed, 9 Dec 2026 10:22:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=eeMb20Cqfxagnb+xNhIFvhvnRIN+recgPDJBoxjdq
	8U=; b=JTZcihiKgtv9zGQwpd7wJ6XTwrN+seAETSkCd6Xxu0SsEPRm+fPMlxICf
	rZNZ8UXKwYEAzq5cwAevlEntDKFUCZr4wE3jZ+Fb9ikyAPdN1subVRYIBvfZ/r2d
	zt2EoKUZZ30dyv1nxH7JFUBWAfrEIZlHlfgCc0Abssu4rFu70FOfMih7YXC6x5Pz
	bpmj+oWFo3HjIUHAqCzS0kKbZJCthSMuRiFOqfGPwAv7JxYS/kcsjWOkSPLjET8U
	OWVC47CAnNCXeDZjXMIQUdfhhp1rIAHL4q7BVw4eZuzfN2gxmMo7FUILodAsPPpt
	Iy7tHLcWRyfzGCWRhX2nsrJNc4NnA==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jeur7vtkr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:22:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q7o8P/97YCDs7VrCGPHfHWxINQ04lbW1seucwHeKqfl8D9PSiDTHroUy2SI1jW65u8eJZTABDv3T+oNz/LzSOKlDqoLD+aVk32xraT5svPCPNRFmFFeUcwSklQ6mm2sFecWxSTyskQ+6gc7MkVyTorGqNXzDr3t6kLnkbr6CYs8BqHKtALfw1IqaJMQJV6Fwg0A94AAk7K0kzImTQWLNzKPJwqLfbRb7SB336oKl90hI/0cs99NoDKbvnY8EEYVE0Iy/aSAtiTYspCDhwC+C+xYo6wfoUibQ+NXHqO44tMYtJdaseC0T7o2XROi/sVrrGkNkMTvdxWao/hF6twvBag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eeMb20Cqfxagnb+xNhIFvhvnRIN+recgPDJBoxjdq8U=;
 b=CmRheNhRP/bIUb1frcCkDwr+uJDZfWoCESmbB/UdJDdJaeN9L/rzD3zPEQjeOgdWwR1ozHwebOifjszeOTpejkq88U4ZEoJD9S3XBEpmSI4YWGsmMTays4hf4xAFmW4D0XC35FgnfOP/EX5jkrP+/3TK31CrvkMrxkx1epqG0PzJtm1eKRtB7O2Pf+WGwg7oxeMTwSnCCaHaF5vt8NfNMh+qCH/bLxdfrDGu3mgNdgXFnMatsYuX5Lc1stP+fVuJD9PkbBw3dobK1PNEXEpx805XEHfUJ1xKDszklLqpiPmCgrhPjz0BHPDkGDDD9X1JtTJ/qg6V8KVQKE3XpZimDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eeMb20Cqfxagnb+xNhIFvhvnRIN+recgPDJBoxjdq8U=;
 b=qd94jcPbr8x82rRZfPvIZxiHh+RUOSYDuat+FNx/6NoGEl4bT0HxpK9I2e6lP63JuOVxn72SDLuaS9EZWjB6xzQxSmaE/bFqYsLXmv+A2EQvgvRQsAZxOrIk5/XtLfqB0SaJkBY3BtTK6Ps6YAc6/bxtZz0yqmBf5ne4l4YfuxhCSdWmDtL2cTzIP8TyJMnatB4qdod21f4c1heM4VFJkeNbytG0HVHjsAM0JkHRF9ZwyksislEsg3jFLwS1SU8mfv7KMbTpnMSTM2pWsx4gzsAaGyLrFB138GA6gsuOz5UCWx2xuiJZewEM9HPc0F00Z1H5VIG3fVC9N7FY5+2IpA==
Received: from BY5PR13CA0015.namprd13.prod.outlook.com (2603:10b6:a03:180::16)
 by IA1PR10MB7168.namprd10.prod.outlook.com (2603:10b6:208:3f0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:22:52 +0000
Received: from MW1PEPF00018892.namprd03.prod.outlook.com
 (2603:10b6:a03:180:cafe::71) by BY5PR13CA0015.outlook.office365.com
 (2603:10b6:a03:180::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 16:22:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MW1PEPF00018892.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:51 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:22:11 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:22:11 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:22:11 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GMB353578509;
	Wed, 9 Dec 2026 10:22:11 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 37CFD9ADAD; Wed,  9 Dec 2026 10:22:10 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][wrynose][PATCH v4 1/5] linux-ti-staging: Add initial 7.3 support
Date: Wed, 9 Dec 2026 10:22:09 -0600
Message-ID: <20261209162210.1461283-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261209161313.2621647-1-reatmon@ti.com>
References: <20261209161313.2621647-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018892:EE_|IA1PR10MB7168:EE_
X-MS-Office365-Filtering-Correlation-Id: 27b80147-dd5e-40c4-056f-08df5610ac04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: lFghdaJr7RMmXPLRphK7nEIsLiK3dZucINHf8Fu5n3tHrP6v9GHlT/FgYHHEMFsKP7Qi6qFkn8qJDRqVU0rofbON61SBDVpZBEC4uv0JZk3BjEdNdHT/C8oLB5bKQoQpSODAwoyElHmZuko7KHx1zbi9WPbY4z3PnRByOs2ihZeD+hUraTzHuTdTakaBvVh/SLVu33xLINYPrEGM0ISiDS4qBRNYD58laFc+uiYS8z74LCkFteoeJona8gbgoKb/XTwEKe6Iwm5nT20P7COQYFiRFGmmPkMT1UC33B8rTXVEB5H6qMxhxz9D6YFqoylLpwJq0jBPmEY06Zl/xmyWILyjg6E2nSl8zLcwGXGNnFzdlcvU/JZgbLj1ZIxuLhnjCjbwp4GjnH2sSMyYNUPassuZABmhcjnCZoTxjpN4GUp4NIMCDYrncXPp3NMwbrN7DFk+2NFV75CiDhGrreTRVBjcFTowmp2DRIRFbqozp/uVxl5Welih4Mno8zh5DKrEA3njeYz+HIFlvacCiHBICTOVihKzffOa56aCH1g83sPVVCtAqSzLRae4x/zy4E4eSkqXTpTaJVQ5JxRbgKGzQb/Wbsqi/kxdnJcK9ornx6T+ZcVWuicw7xd8VesAc+y3u2p8QOH7NK4ImQ5ig1TT+7POTsIeSzMvFfVn4eWkJMA=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZKlcpFjLQwqMhlz2HZtEEMi4h7NXiq2LtoiPUysQ4g6vYQWTEOCaWGA8SjWdh6Bhdzzk3WdKza46Eo/CQzaxSW8AFIOTjjB/fn7qOwTYVAxKQqdwsg8zeeBfIIhhP8qTmuS/fUhY4/gXyyCpaaqyjlOx6lxUpLk92JCgqUK/u2nd/iytIlVvr0+xX/C3uECUbO0LN5SIzKcHhbVaPmExUonoyoOdneiAbnbQZSInnNRwTA1PLuEy7NvQ6hsp/L87R4AXzBoUS4Alx/PWrX3jLlpwGZnVxDCFdTkT92BScKflocNc81R/7wA3J178imASNAglWT0/HTzUe0PONB5TX4efpQLKkvs6LYqWBpIzKh/IKZ+7B6Dew082mnLl1gh6ab7A9wad/CAnA/UTk0tIikM3qa6xmZzJeGMqwrpQyhI+D3Bl38J2goPWkeCjLG0z
X-Exchange-RoutingPolicyChecked: GUQMzVMo4Z8RvMZYMN1VsGLqfV9fSqZ7RlzSFev2/MzssNjJopqSrgLQ3a6kvbk6cHI63fefUFXG8BGbKBrS2g+DJaH+QIptL5Xb/KnMJJNSToA9jaf7JFqLXZeqUzj4VWd8Yef5kc1CCDXRhXzKj4OsxvTrMxmH9bG3BoP18uyWtOpDrqqq1Z6+Vb35NAPvKWDOvPawhF8FLa1SbFrhf3VAWCQn3lcNgWFdIjvP7eMexYTMoKycK4NgGJ4bsRFeSsNhq84Gd880OV1xuTKo0ZIYXXo+UAnNlbqignTmEmM5tk3udJxJtEPx/fnPlynpH+x6U1eh9Ewno3TaghLU5g==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:51.4178
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27b80147-dd5e-40c4-056f-08df5610ac04
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018892.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7168
X-Proofpoint-GUID: WxcoKlePOjMCMqntzn1cqwoaG5RaqwJ6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXygYnL5MpPYDu
 ZSPVYDMIZhkex2DmoEEnCSzgU/ItKz5zPWMfB6UoSftvy0mi4JjIoeoyZ4UkFmN0nIIsaJzbMyv
 0yw7TaYyDgFLdXUyn3U5yDrH6MUcSbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX3gMVouhXr1eI
 htyl+n4JCh8A9EtaSkZBthTYSdKItrlFoXHK29ZwpVTNARGjTmSyeMxjvjufyyUWZZLuBZLxSZD
 SjycU2ePa30zE5etjE04TD7zEZTUgWPxSLwu8Ys9YveXzRbB6cHOinniOCEcKdgfpJZ2brERu/S
 x7Xw0f8dbx6G9Ggf3fltI2buo2Xmz35sUXn4/Vp8zEUgVcUJwqEQm6FCv9Ki1sEpoBfgMh20LnS
 NurjFH8CtEq6R+JRoZf76v+kSfWSCSFvP6m9bX+PHa0vZOpJ0LRprASRumcWZpIjXhhk5QaVo3O
 YV3NTCES++MO1DcRXYrqk/j1SDhiJgKsOAZJN04xAe2hDpKvD9iMU4GHofUaaE3FZoG2Y/pEZcX
 c1aKAHOSZARgdcSwt7PYzqNt1t19EPD9Mg73ZNIXAbEf4lGn2O7AzbgOdeZ4npEFs1X4cWS8Jag
 +wv8VTaKTOidu8qYKtA==
X-Proofpoint-ORIG-GUID: WxcoKlePOjMCMqntzn1cqwoaG5RaqwJ6
X-Authority-Analysis: v=2.4 cv=IesSymqa c=1 sm=1 tr=0 ts=6b198062 cx=c_pps
 a=8LlSNZ/L86USH+wcAhsXzg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=5VNsi3cMod-vQM925OUA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:23:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20618
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261209161313.2621647-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][wrynose][PATCH v4 1/5] linux-ti-staging: Add initial 7.3 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][wrynose][PATCH v4 2/5] u-boot-ti-staging: Add initial 2027.01 support
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][wrynose][PATCH v4 4/5] j721e: Disable TI_VXE_VXD_DRIVER except for 6.12
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887
WARN - [meta-ti][wrynose][PATCH v4 5/5] am62xxsip-evm: Fix default uboot config
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH v4 1/5] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Wed, 9 Dec 2026 10:13:09 -0600
- Num Patches: 5
- Mailing List (public inbox) Commit SHA: 4601edebb7217884732d46e30a8639546766b5b1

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



