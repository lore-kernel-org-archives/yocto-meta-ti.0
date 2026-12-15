Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3885.1797363676300588093
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:41:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=ZDqo+BBX;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=Uo5ZDcwy;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIChlM2155999;
	Tue, 15 Dec 2026 13:41:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=4zJjb5BCZY/h7i+a2eRQ7jVPBXLZWCOwWtKg+XwvZ
	ME=; b=ZDqo+BBXC6sESQRSjKvgPYyaXgeir6s0E8Qo8S3Z0bvJzfcDZZhXAVlGx
	Er27j75VxeuT/3z4iAdvy9NHpLUI1qDpSoH+kdZOCfnDWuu2UX3jojKJMxH6z1ib
	15ER0rnK2luU68Z4j3sdHFCW95vkFw3p4QxpzdWHbsXxiznnz22tLvKHz9/IUaAb
	CitP+VhT+39deCXvEVRGWVPjzmMuGm4d1Uj+DJM8KAoBWiH4wOvmhLRa2ci6SDjM
	ELc5IvA7RxZKfshbPd3kN8WUxLPuYbNg0omkQpO3tGsw7/uAKrzPiLuwQ8BzawLh
	bJz9iVSuj1GiRCjORP9GNJNzf7u/w==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012002.outbound.protection.outlook.com [40.107.209.2])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebuy5p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:41:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GR/qm0PWYoVwPWyRO979X50JPlNQT/YE8UBIEe2nYY1yAc71nChNHNKztvyuCUlGgPXeE0ghPd17Iox9J8ZpNmk7R3qglWmdAtC+MBaLMP4OerDWM8vPN08Yc4GIGsLHfnCivsrnRFXx3CFVcyV+COG/lXMrXQu5gAazp9oWMOmTw6gPfLPTN+exbM9U7Wfic0H44hjvyTvtx8X4WWg2PxJpRcyMLP8+3uODy4t1vwfL6X63cppFc7D4eh9gT3/45fEZNScJ2VOX+kUmSk6yC5chNgFtCbmfRf4s6adtshkvtcCS/iFJt1lqol46g760xhNEFRZvw6HVXrvFZoe1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4zJjb5BCZY/h7i+a2eRQ7jVPBXLZWCOwWtKg+XwvZME=;
 b=T7RzX8qxuHy1PDQABVkflwQPogxIKMFPYQag1ScuAzDBpmgMU+dq8OVq+e1n93/7PSunA9IxyY8aS9PT0SYgdHlrQn3lg5aWARedO9asVoBEnX6lDSrWl/y5mQCD/bqyGs0AKbcPBoe4GK5rSr4mfBZYOQxOMoFcI+a7pjxWm9VIb8LvoCGQ7NpAOGn9wCOYDp0AeNuEVrlQkkVqGq0UmIiQvoioQJgsBnoO4+NaSK2ZygOpTEXNyjivFpSK43w4e8ss0igjxCRT8HXBPCMzD0gwFD5RK2wli+zhU2ITboHDL4Pxl6U6D6GffhNed/gT/LpOxdbxEddtKsD7OstNzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4zJjb5BCZY/h7i+a2eRQ7jVPBXLZWCOwWtKg+XwvZME=;
 b=Uo5ZDcwygrOnpuHRHANy4O7mK2iPWttMM006OBDGmXAI3wBTS6w7xFTvPac+z999K0kRWodgoKhV9txw1szlpuiZq90d2YZAKaifsT+vtE/gDv6IZyXJkQIOLGrHNq791NkQR9jRxmpUKDQV9xfGVWb/b4DHip4JJroPMor9306h9IGOG6d4oUdpbcRwR2rAuhLFkZPr1dpMrv9cYkGOdr7upPHhbhQPvEYoKZBK1a8jOMGnSUxnZyhJduzqbm2e+y7mvKtiCaTjR9sKs0Wdpv5ZpSpGoyjFOIsfZ6G7yZlISucuJ2yo7vel1y0u9837TFWz8wKdhXziJ1kpEQCTRQ==
Received: from SJ0PR03CA0243.namprd03.prod.outlook.com (2603:10b6:a03:3a0::8)
 by PH3PPF476853C3F.namprd10.prod.outlook.com (2603:10b6:518:1::79b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 15 Dec
 2026 19:41:09 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::a6) by SJ0PR03CA0243.outlook.office365.com
 (2603:10b6:a03:3a0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 19:41:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:41:07 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:40:36 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:40:36 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:40:36 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJeaBk1010320;
	Tue, 15 Dec 2026 13:40:36 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B59579ACF4; Tue, 15 Dec 2026 13:40:35 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko (TI)" <denys@konsulko.com>
Subject: Re: [master][PATCH v2] layer.conf, dynamic-recipes: update for meta-tpm name
Date: Tue, 15 Dec 2026 13:40:35 -0600
Message-ID: <20261215194035.3419970-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215193932.1613277-1-denis@denix.org>
References: <20261215193932.1613277-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|PH3PPF476853C3F:EE_
X-MS-Office365-Filtering-Correlation-Id: 19e0c850-0703-42b0-2509-08df5ae35d06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261026121527099003|56012099006|261026140227099003|261028144727099003|261026135527099003|261009223027099003|261022105027099003|13003099007;
X-Microsoft-Antispam-Message-Info: NTAuI5rLLccJ92WccHjY/QhfUZJRx7F9smluzxDcQr48PeKxyOorNIQz3eJF/yy2YqVqjt+osLxlspHTaFa7Yucgi3O8RNYDPAsds9CPExB1SUbnz/s4D0YsSSjdA8jIkxAo4LVme5u4xhcuKJSx3C5zgNu3b6gZQ8HXpZJcVGClb//AXZEywF3W3eNzZX3+8FxnGg8297mAvjVtzycWhJXuwHehM/cfVk0ahoLP7ePKvQ8f2CchqlKK5JZdMzZAcB0QO2OMrlCnggO3mxD54nQ+DpQX3ZRUQQNjm1gsDeZPhxRkHUtc2sSIcX7eaxdFyAA3NiBivYOI9bXgmElRTAwREuiLTBJR1cTvCz3DbqqWLFbJaXk2Sj/JdbpDeRS5eM3VcX5aTjjChlDuq/R4r3fYIBN/ThgMBJ7rRb937u4AaV+ijnAECW2ZVQYhfg48m2mJTDEtiRW1CcCxlJdgncJLsFxdLpO8GWHGTPcNk/eyDsZX3INurS13wduG8Wa/3Gx6heTEQzVCCN4VD53S8MdxYrYBZ6Puh5+hP2SPV/OeQ9oe+KPRc2HbiRVh2VqjF5itFZ9X4x7nfKELTfoj/FrM+L6Pr9K7An60ZaNjHqpqooasALj5sgLgq2SLBfWr
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261028144727099003)(261026135527099003)(261009223027099003)(261022105027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KcvC92yMdNIqMa2LATd+cjP7nKMP0E5/ZXtn7UGhqw5YElUYc2x5B1lXuXFBhjtnNPgtDn+xfzoBFumbqy4EMRQtzgO/Ou+zxcXBS2EEF+4pSXzrISTTbl86eCSfcLrGD9LRntmCGxhAosvCHIPDPFsLRVT07t4Hfvp2Km8kPBu+wXdMty2E4CfKkbCPbUfo5L4h2/IscZUDIslOy1jmxFxv45SLeJmuWcuuA8obYY+UHjJgA38BwBKVRfjb43BKwYJzgQn/i3oQxVtkschcMilRhIYDTk7ABOZXcLp6rAj5Fzus9G0nBm1LQVRTmp9Or5VGoJ3ldFWgxx3kGqZGEpQJ1zA7b+pNhPYtmcItfEJaZANzStj3AoPhXArQVGDQaZSt8wTlhsN4kPynuS8vgFwFKIJuim2nfKNwAII3J8Y+5wS00bEGEiqA0OoDl4ie
X-Exchange-RoutingPolicyChecked: ZBS3A2/6xActvKZp0Jma0FJAxNd3iWb2WYgecYf9il4KL2mB0KGgAOZYQ5XfH5o7+2M3LENnPjKogLcMDOsEyC1D55XPn2s7SjXxxD5Uz8YnybV5+wAi40yfoCsjJEFE3UDPBt4Xnbv0n+Z38JQ0rJVW3fjDq2OPy8rhN+fkGprs6uMV+4RA2xTAg2/1ADcpxXO1T7tERluvE8Q/aKy13FJ55kI2aBZJCuW6kCjVSaZmPKNiYhVYiNyJWrw5tieOpu+/jX8OiznASWqqffDMQAB5grfFnXQ3NBx0vmp08slh6Z15tk87q9QihkIHR1eU9R60/gg3w4Y1DW4yC3IixQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:41:07.3545
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19e0c850-0703-42b0-2509-08df5ae35d06
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF476853C3F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX74mO5SNM4ORr
 Fx2g8I3H/AU8AYfICfCadWDJmCAiAUQxosNAbgFgnWyCHO3Ndl3aV0BrAK/+xalWVLaMthQMdF5
 S2SxiIizsJw2EUcfpvKSeOrEd7dYYb4=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b2197da cx=c_pps
 a=ziZy7zD1dJq8wwEro8zYwA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=Js7FW_h6tHzQ7i4VmFUA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: 64o-iep2EbybnrnnhY52EL590VzWhj1m
X-Proofpoint-GUID: 64o-iep2EbybnrnnhY52EL590VzWhj1m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX/2xIcg6wJlGi
 +jd9plsnzZj12QRQCUS/ZjPxxeWMd3+iPfZTHyQqiKq99ohySfrmqARqJBqEFJLbDKjMTXU7ebv
 zisvpOjdTDZdhz6bRiUG4Gi8qJS3Allv1TCRQkGzOi1TDWc14uWWlPs4Iyywk3LgYwUTs/IyW0h
 JJgiBqVD0XByu2IYtK5tnGjgkk9f8ZVq/x/4HFWAveXhn5MkueLR1wvKl5+v2BfWGJacE/9BAF6
 coU15Dl7zMAD7M8Vd6++c3162tujlKlnNvEisaVKYBhJvJDg1tMOf38TpZsGlLWBUdISGiHDt+b
 2SNdexDU+lM4sy4dvQJcXfIUxyRWIgzMcc2EvFLuLlm3EhEGz8GjZGlJf4qvBc0JcYAomItYV4z
 taHb7rZJ+VuXupsvWscQFRmSVelULSyQDdFXd+b+CdgMpN5pr85LZk+iy3OsdpjI0kVJd7VL80k
 fRhT/niJIa1yXav2rhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150078
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:41:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20646
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215193932.1613277-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH v2] layer.conf, dynamic-recipes: update for meta-tpm name
    WARN: Commit message does not include file/recipe name: layer.conf, dynamic-recipes: update for meta-tpm name. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH v2] layer.conf, dynamic-recipes: update for meta-tpm name
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 14:39:32 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 67cbe4a55a6c0afe59db5c4644861327504d57f9

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables
- Commit SHA: b606403a59f1ef44a37fd60baaba3b8c9fc406d4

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



