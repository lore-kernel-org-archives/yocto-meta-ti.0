Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12902.1796136969000764500
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=jBiYm++E;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=jEvRO8mJ;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1D15Yd4100134;
	Tue, 1 Dec 2026 08:56:07 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=gOJOStn2gf0P6xnbn3Q6V7KRk2ufql5uf+bgnx2dP
	rA=; b=jBiYm++E7yHDYsFs25T1zL6FyNXEPSq745VBUju7DcZUIOV84ZA41qg5G
	s1UMx+Gw8xhfbztP4A9V31txUYkoiFem2S0ySsYRyf7K0OQ7ANpuY3M1Ca/qI2Dy
	mevzm22qvCqzpBEcFe2SbZ7HhtfTRXRdRSRr99zofphppFUvzZ0hxLCyAbj9LC6b
	537XY+Ouiu7gCSleRQNfAao8m6neyAX1EUHd59Um8ZGTosaf3E0L23r3NYd+fyvN
	Kf4qhekTNadIVlY2Qrb1LJsIFgTQY5whv+x2tDwbrLOFR2UgcFz7mlmPK7Hq/2ck
	sgN/jPydvjrCIraiQSbTz6/R0vRDg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011050.outbound.protection.outlook.com [52.101.52.50])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm947q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:56:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OUvazYMjyRzO9TPoWEEHkZz/ZAgXdDv+u5Mpy9fdGTTeavB3SKtTpKV+5s8PFe4Kr5dN2T/RBRhcjPaaTXaQsSees0wAajdqb73JZPjd+BVd9E+/aWSHPttklvno57QkX+V7y9DDDc4k+h5yoUJFuzVexlYiTfT/odZWaD9GiYe1YTXQvKmOGofU5xr2BwJBNflq0ExD2+2E3B8l2opXr7UP/30CieTIIkhqUnH48cD5SxGa2XD8V6vsRingJ8/B/GF00PfAYsu7sKZ2gA5IFp6RNFqDZUsZ8vWl9s9DCGF14l/9l7nb6hyAE2lN+cE4ejR9dSEv1yzjThbOwzl7og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gOJOStn2gf0P6xnbn3Q6V7KRk2ufql5uf+bgnx2dPrA=;
 b=c+OdAT/eoqvMcZPu453rmDpKIOJCXBQO7VsEb3Vhpjj8+R5tVFt5zoazck803EyaFfdSWeVXcyJujiPq54SATxUD6P/uB9YjbKVYsUa4NDxKVHF2zkNY7FhIC3JYX/X8WMaYKKoetRjalG6v+WlBt4fuq3L7iVNQPgSD44CDraW71waINN1DtqigJrxhZlgYgj65tfDOL8sExbxf6TpQFlGoP9LU3eNZxX4SOd1Pv7ocIEW+w9PqFNCpR/j3uD36ymdazmz5U7oFCDoAQE0X9vphM0OcJl/XaBuTaySBS2DWtvn9D+Wc25s3F5jrGparP3Ec6KhTQyu3oJ24W7ye2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gOJOStn2gf0P6xnbn3Q6V7KRk2ufql5uf+bgnx2dPrA=;
 b=jEvRO8mJRPbi+thttykqW8w7jdy62Ifv22jgvYJowFpIBcBejc6qhnlLHIVp55zFEhBCi5jOXHYMwORAzu0W0P/aDVMkd7bqpeGEYGFUalTDbStWaraXdp/n+EOPb47l8WyBOPWqceFrVVckiAQQO0a52x25C1Yy0gu7618AhL+ScGyBYtgYx62WzU4HIeobHn4njVrCm5sfSM3RfRorxPNxT8E/RIzSwsl3OCdsKG6hw2qYnjd1+nAfV3GC3PV5x7EcUeK7bkGTrhI0NlA7JJa/JYWEep2Jba757ZpfS/KLPHkDTZH63o3kjABBZ1AndvFXKBp4n/2VCqn0YmuXHA==
Received: from BY3PR03CA0029.namprd03.prod.outlook.com (2603:10b6:a03:39a::34)
 by SAVPR10MB997816.namprd10.prod.outlook.com (2603:10b6:806:4e8::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:56:04 +0000
Received: from BY1PEPF000264B0.namprd02.prod.outlook.com
 (2603:10b6:a03:39a:cafe::7e) by BY3PR03CA0029.outlook.office365.com
 (2603:10b6:a03:39a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Tue, 1
 Dec 2026 14:56:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BY1PEPF000264B0.mail.protection.outlook.com (10.167.242.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:56:03 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:55:40 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:55:40 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:55:40 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1Etef32639046;
	Tue, 1 Dec 2026 08:55:40 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 92F089A9C3; Tue,  1 Dec 2026 08:55:39 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][wrynose][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 08:55:39 -0600
Message-ID: <20261201145539.3732021-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201145132.4161842-1-reatmon@ti.com>
References: <20261201145132.4161842-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B0:EE_|SAVPR10MB997816:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c05149-2a93-449a-93c3-08df4fbb38a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 4ZrG0a77JE7Ho94nv/AVik8Pv5jEMut8gBE8iJC/7aNKmHGz2vj26DN/cNAYRLCvg7ZgURxlhyDSUyolySbZWt29l3sTBJf/GWRXRAoOayQ2s2Z25drQ74yAqPz1JCwvnBis2gZ3kBXcNxaOVeOAq5CmgT7XAMXQJTFOa7KH9Ql40/0jiqCxlHKqQ8yPQhwuGlz0mL/pxOEVRqgOaFpBNth/ijmEutqWVC5hhOwcUCLKNR0RDVPPtOD+EEeDO6Bl+yUYGk50LRRdTrXi4ssiCJN+RKJxVx+nutzUSbnVOcPyZkPmwYmIOcsMSymtIjrZkM4VVtcvtPfqPthEfQKczPT36U3H35uu92CHU2xxvjCjE+rZCo6hDZX2AMjZeiMCUshf1Nt2QSh6ifkNemgi/APDhsCS8k94MvXn3bemHw/hO2JRydffEhIeH4GkhMKuDVEcilLbR+g9b8BgUa8UtPe5h8sQ24KisnDm0SQ0i3EVXtbVt3gOgcHafiGmNnIfucV6jueKqAR/1Li5+5k4rGciqW3HKYQOqiYWZY8eFCqEqW3+ob4T06vkNRPJzvufHQ3qWjyeB1SM/v6Y5BbbVAsvuVVU/wM5i4fNDGEef84BzcwRuZfwax6d5b5uNeSzofzlwGRJznve37mlMlPoxzxzJNoouZOOd34LMoalT42+hFdnXx22oznmSnSBWXvGjjj0pfKRhOd0j0Wckj2gYA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T8ysRIQZpmCXKBRQ+IMQAqGY4mOJel6t52q5gAYQTcKvmMB/h2rNHoGSj+yYUDPmC5ANLV+Ha60SDW3XkrXQnvokyFHXWvEMhjjDXPltGJytYlpJEMWfjzHCurI6KuDjmLq133qRl3ky92bZxaBSceEbqG8/o96BraZKnjFONdeqc8vNiEQUuahX/eMRXn4Sy0tE6gfpEkcBkLFvaFQc79MCCpHJ5h6hzMxJNP0cmEorNTbjTb/8kTDUpycpN3y5mcmxEKksBxf5tOrNtNlYsaDepTyjH8aAriU0lG2s6vvUYTDLDrzqRB8/juUtnlaIdZ8UknoLDPwlusNdiLuFOCTtCq/kGPOTjKSNHRmG8RrsfYEcvqj4mA9qrnuTQURdI9p3J/ifNksboTdoa60uUm60n22cwB8h/pl40shcOxTgDuHzzzxoggzuMf6ZBHUt
X-Exchange-RoutingPolicyChecked: aauCKDUFmVVBzieyi1vfJr7801xi1op5Bfp23Nl6Ou3GJL7dvDEgSawHS8Qwuh+3xQn9FcCUDVv9e3clMYnjXmO4YO6TFO24ulB1hIyJ7LlSqzH8+XG0OnbLLsTfhFu9f49YWEthWv7iCNSjyFDAND1CQrL4YapGyO/RAuej6CVehUMbzylkFSVmlwg5yj1v17nDorc1MiO7eFa6UuHdt5VNDW9bwI1RS4J7rmB1PnvmGKzcsXvMMrW7t3MO26KnOVqUQQJosGIwNceWqMMLcZZZTZxP59uBFf/ByIQHMHNZGAwS7r+mU5rRmVQ/0tNlHVfWHHNuLcd+SUNAlhNf5w==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:56:03.5926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c05149-2a93-449a-93c3-08df4fbb38a2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR10MB997816
X-Proofpoint-ORIG-GUID: RBXYxbCdvelTHZSSxw5uLEHZZctOCw03
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX+D3/c70duW/d
 /iTB7hBGy9PPWJlxdtTWtc6xO2QFHB+uU/QGVg+fAXViCXpNWk8Eli2WZhbMhuQqE43SuEXPpQ6
 9NzFIJAmE1UyJgBBT/ZuipmxXOF38dY=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0ee007 cx=c_pps
 a=Vy3FhvgG8Thl4oebyZnGOA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=pXmN9SdhyaS4G3La_-UA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX9eBGbQEFPDHQ
 WJ27qDMSZkZT8O9fYhQbQTzOhqkqtbnijiNuDq8T/+JrW6Hw08+WQSwII4eMeeuiSKxashjtvTl
 Au+AR+CtK/4YFsQvUljjMVzrKR/HMIwTTpNGenXxxtlnB93v5SNAbcCaJ5bgmaXw/qpgTPa7uFP
 Ek+870GXL7PAjpV3IZiq6Fn75vRZ1R1RvHurvImxsQo5NYcxAL92u83KYuSuQnPNDxvZOyuzmyV
 tFelCbzjy/W0En22qDUW6aMlnZH+xxcWqQBIJW17DE3h0CjfB5hCqf9F05lidpXKLUjhhdMiuc8
 24XEf1u7o0282O+lJCjfxLppJvzQ7KW31wvJonUIhxmGy8/25QPxpfzPmKfbIj/5AtlRviLahAh
 5AyvQm4GyNdTcKS06xQa/sMsI6P6MmqKzqJjsTsp4EU4K8r0jIWOERKKb/ynBS4gWZjUZT0legL
 3vOU9cVltYp+nqtds/Q==
X-Proofpoint-GUID: RBXYxbCdvelTHZSSxw5uLEHZZctOCw03
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010059
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:56:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20580
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201145132.4161842-1-reatmon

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
wrynose
=====================
Summary:
- Patch Series: [meta-ti][wrynose][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 08:51:30 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: d05dae022fb55d9410819146558c8a7990e64554

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: ti-bsp: Add initial ti-7_3 support
- Commit SHA: 52d419ac88595f7155af34a05470a7cc50a361c1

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



