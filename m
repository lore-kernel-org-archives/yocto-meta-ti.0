Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11015.1797470158657924524
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:15:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=IkIg0ot6;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=FTqKLLRb;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtXrD3630739;
	Wed, 16 Dec 2026 19:15:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=iya65VKdHySt5kz4V3yTiV6AnhdldnWUJJynrxRGd
	Us=; b=IkIg0ot6tRIGr+ttTnIITniRVMwC8C9uvA/tQHYoR9tNFtTW8WPrWvWOK
	j6tDJb6LHF51b0icGa14kkbCJo8VdVL3xEZjuT7zaKlHS6WtVbK70MvNMQBRCDhq
	+8CSDT0JIWNJaM2Mu2GYp+bMU7sBlsoZbbPuGk0WzpQeFH2o5Ewx9UHX304Ua522
	Cxux67YzHQtUR4G7v73QDCTzxlbF86VQkYckE1BFjMXCpuW8Fi2FJBWz8ZXX2IsX
	MeMAgcBBtKyTu4Ys2BH8pgEry2caTyTAhFReqyPd4i4oghTNbbc7ll9buX7azUB0
	PLLNsEjS+teKqko4MVBFKlFGYb6+Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010017.outbound.protection.outlook.com [52.101.56.17])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3fhdk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:15:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/tiix8QBi9KSMNpXNTQ2YT9A/tnmX6WdXEVYk78wjLWiE1cnjZtNYfzoPMFvWY+S+zJp5xp+kU3p9ni1WWArM0Kv4HOYNqac67W5geiMXq/r4IaI2JFpdXGRNbsb6m/Xz4L482Wvb2qBiVKPoGFMa9lK3TrfNonG2RadMeJVq20YU6SAcD2lKeV09Psx9EguMrH61n4sWHV9DtUOn33ZT48DzX+ASSzGKyA9dbDUZCk/9LOb80KbMzvSgIewU0O/p0Qbl6D9gGa6nUSw4B9URBJXXw17sNtO8LbCnCZkxhTDeAn6912VqVMLrwCKgVr940s0Bh7KlqMmaiOoflqJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iya65VKdHySt5kz4V3yTiV6AnhdldnWUJJynrxRGdUs=;
 b=CdAtN0p1LBjjAUsoY6sgKh0qAAb1BnpLaSZywANLzyouVvCYiD+CJ1SFyCOmS16RIOtDTSNukeuWRHqE2wy4gQPsyZHvvFy5+Vs3wkX5daisn3SG7Z/qLl0N/GTjxHyp4Oml9wz5wKfQf8o8OMbFCLCIVpgGWKuw8+LzMDtwAk8OUUoH65MHEbcAmwi5nAG35sm2ZdLbxHrNrizImQsYlL2OPZshZAWdnG8wZqLHOeNu97g8m4afuToCk9VTgriA2faL2lAXV9LqLYzvk7KJ+HBMe7wVZtWSZow3QfMfmZHgm4Nlt+fn3CtY7jUsf6Ajr9WoSN13VBWyEKIjXd2sjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iya65VKdHySt5kz4V3yTiV6AnhdldnWUJJynrxRGdUs=;
 b=FTqKLLRbfwGBtZQEHO3Cm5+2HmQzctAS0ZtsFO+cDV/ud84vuvoLoYUf//DdJeDvp/VXDB4JDmGbC5b+B39ciURFRCruOchuvS0q5sCNBGq9iBhLDpbBF1mnBYxlSSv6wRA8XA3skORZPtccBK2HYgXvkKmC8mU96KB6A28/Zq5uqb5Vl8TR1G/729eJUMz0sRAHD75JYvmA72Uwa5LCPxQNMXF5xz9bZSAGEhXPcl8xnmjl59PKRnxQWbC19kJ1yvbTXlbgVaVt9wwg6sJgDQHzd28pMhvmPcSm/LKIl0hI5vrincBQwj3xtgVtVp/WT1+MOVXXOSM6BG0uxpVDvA==
Received: from BN9PR03CA0182.namprd03.prod.outlook.com (2603:10b6:408:f9::7)
 by MN6PR10MB7520.namprd10.prod.outlook.com (2603:10b6:208:478::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 01:15:54 +0000
Received: from BN3PEPF00022BCA.namprd03.prod.outlook.com
 (2603:10b6:408:f9:cafe::89) by BN9PR03CA0182.outlook.office365.com
 (2603:10b6:408:f9::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:15:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF00022BCA.mail.protection.outlook.com (10.167.248.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:15:54 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:15:31 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:15:30 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:15:30 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1FUQg445013;
	Wed, 16 Dec 2026 19:15:30 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 2CE3F9A9C4; Wed, 16 Dec 2026 19:15:30 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
Date: Wed, 16 Dec 2026 19:15:30 -0600
Message-ID: <20261217011530.1073943-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261217011331.2044097-1-reatmon@ti.com>
References: <20261217011331.2044097-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCA:EE_|MN6PR10MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: 40f65d60-16c9-48c9-20f1-08df5bdb4c5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|56012099006|13003099007|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Kjf8nx2i9KaCv+OfC7+EjmUlbxzVjG0J5TYAu5/449NBL6Qy53mL5sRVf2nLOhEtHNQe6LWOdBe1DTXalM2C+d7drtfsmJwtT6r78GfUvqRWlJFDweEJSqPweA3PxwQETG1BBApgpLDRYSgoB9uwK6RjZJclM3MAOXgG7IZRTbrsxf+Vhdg6NpIvWclRfJHoQdWL+GwsBDgIPXvlWJahfNnBK7bIGqJRuGat9RvtgqBokjUs4FLTZqY7I2d/sMuaw40A1Q/U8Ic//TEHEUSBXWnxX3pMOgkZp/Giek7aDhXDxWnQLMk/uP13fMNlZqfBCkS3xtg5zFPqmR7JOzJWi/XeW70XZ8VE35rMp5gf2/1HHk0lc8y023LcBLN702+rP89A+kJSA6fHpnEPTtwW/YH0xFzklAIvMDUXkIkczbrjeBdL+Mik48+ARsFDH1WC3p5Tg3TQS5RpGlCKaO982CyqMBxmgFLcbXbiWveoIRDIupmrbWO5HQQolC3FG2goEOrYmqtecCM4SvFOhSaamTfRoNXII0fkZLudEqvm65uhjwkLz8ZriIQWTlUVh8iCs0nYAhAZghkwl2JQ5iqMQ7C9RSrMf0DkY6nrowVOW5/EWcYqjQ1EvfsIsorGroMzZ5XyV2JMgdmC88QzWbF2ksxqZ32JCtWmdGc4xr/VfSo=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(56012099006)(13003099007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1taqdl9zf2OKZxsXD/PP+AKnR3C+hJPkh3wl4Y1dMCzswMBBVhDEXEGsxhPKAQJb1IRR7NPCR0X7ZI11LIpa0o9aRF9YKxJtzRnJ5Bk4tjupa95Ydico8xeGUpjHhfZaxvZ8V3CNDH6b4rrMzOBwoAjadWjiKniJnZRqo/JY4j4q+/T3pG5sQPRu6vYIL04X2t61MDmg2m28GbtjnQ3tsjdvQIXfPuCPs9nS7MzuM5FXm6NQnIDhmEVfESKo8BFetro9bZueeKKY/W9++a2iWK/wmOlWy6ejEm+gBx0Ytt4S9+WSeLIfAS8yNUGNWWiRK2P1GmrkJ+rNaHNB/fBf5ZyC9BWxKGQ2QAF3VXS3WaAGNd953DlSLROgrQRHpEb7mBlOxuGJ1tgFNmZrteUm6h57EErCkvaBBFcLen0DnOhINJLUSnUhqG/LVe/ViR7+
X-Exchange-RoutingPolicyChecked: Jc1V1KiojO3A/ChZtBfks/rKjJifX4nHZLhFvpDlI23TF7DWlFxYMSvLqYZJL/Vx0Hx2WkMr7j2snHwopNmErdCeDpJK5HhcpKsVHXk+X7+aUnRRGVUQOPUKwtB2GILlO5y+1Yv3DmgiCztaSwR/e7Ayb3SeiBB/9xL8Pm52QFgYLR6WvCJJRiSmy/wPimpbCVYkxl8vvxNEDSt8T3E5cLh9GB0h5DJ21ud8Dv+Nj5AzYeSW/e+C2C9nrcC2DttDTZHeKlSC4KQmNUpjqk38RzQbg4bQ1uwwwl/QALwraXOw3NZBpiVKF9z9wifc00tQpGyLc/0yn4JsRrPpbKC1VA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:15:54.5661
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40f65d60-16c9-48c9-20f1-08df5bdb4c5a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB7520
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfX4DXZBDjlKDjj
 lGj50gcHkoLno6IqZxRn9qR213PBxjtU9GIvjtLCUQ6uLmoYuFQSojocED4oVnJCNZPSYqpCAms
 u8ZhxGnrp3/yhVYfl4BL4Zg6LWWjQpssCRw/ue7s2o1JotHtQew/UjcC5u9CZscFRw/41N0h6E+
 9vGBSBG1UIIfY8ZD/YhfFDNcS4y4XXXX4UtpEFZjdiEfyAbn9D9hgxH3HDZgLLLewpUVs/VpK+x
 bR9WBRbl1rq+cArxZgQ5Z/opJekHNjhKNeKPMFnFHXQP0DyI+eMzjLATdY10+bsSjbmEGQMH+Dk
 pYl1FkLSCpLh2tClJr+4OoDzhnWd4wygkWFyZAiqrS8ztG4qohnciBHMVK4U1rxqMTrYZx4i1u2
 Q9SIM5re6IEQroRDetNFe/qsria2aJ4UjSZuwSisRzskVWUAxVATZRDSMoxe0w2s+x6aQPokOcd
 0dbxc0u5UWpBRCtD8Gw==
X-Proofpoint-ORIG-GUID: HtuqWwln8JaWh-1pYm5nKRaUUp36-RtD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfXwt+X8vr1l4VE
 ENClb7CdQdU6h8iq942YXT26ALCcuEs34NdGF0MwrSXgNCUq9n/XeoovRUCdW8cVDlUGxS5L57D
 bK30issnckS7BSCDYx6dVaD/3YDVXAA=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b2337cd cx=c_pps
 a=JAvUoUKTMhMV/AtIpjtZgQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=NnRAZ8OjXpy6z_OGIwEA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: HtuqWwln8JaWh-1pYm5nKRaUUp36-RtD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170004
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:16:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20648
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261217011331.2044097-1-reatmon

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables round 2. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Wed, 16 Dec 2026 19:13:31 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: b8a12e48e077336e52709040745818992214d100

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 31dfa1bcb89c7c14f5f282911140ace8ad85fd73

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
        meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



