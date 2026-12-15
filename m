Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3917.1797363674404382680
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:41:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=LBbCq+oY;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=nf6e1d97;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFIChbP249013;
	Tue, 15 Dec 2026 13:41:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=k/UgGUFQ/IervO6naf9vDvtkGLzpiFNmLQBOINyBU
	Zg=; b=LBbCq+oYqRaDltWUsgxwvmhVpVDsWu6Axop3W//cOkzRc5G1TkaoQ6g6A
	KShVFitLSryhVvxX4mGJY1fCoNB/PkC0fOAsrwxLPkj5GYr4zVWrqcfE5KYk0a52
	ZPjJ0yK3yUyNx7343z+o6PU4xZtUWR9oHquS5vzaGR8EZ8AXHFc4Un6QpKqOv/X9
	MPRZXoqnnrMyKqNp/tnFmHpfcs4S19wRIC9JhOeRl2LFwm1Z3ZCbCI8X/puaGBuf
	W8fwzMyekrZoYO8eexq9Nf2XdhKrHUNouRZUGd/2nGAf78YDoLgQcyq5JAZj/agp
	oorY7K4IZYXjmNzRFosxWk4SY7HHA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012022.outbound.protection.outlook.com [40.93.195.22])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfkjwu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:41:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQJBeFB1UWlJFVk/Z1uUxQUMHPEz7xHqzRKD4TJ/0d+fTGk/XKr+/EdAKelCWYL8+6Hg9czQkP+md24uqLi5Ve4YR9QMs53QXVAbJzUUtZqvb3IFQX4w0YEc2HZAE2eh6EHlZi1J/MSw3l+vXs1cimvJccHrwSO9vrMTsb9OrSoNxGddSKLNR92RlNy3qhbpskzemKUCdglNMuZ1x82Dxh+BnUN57YqTDlZw/LolyxXbeCwqeEOXwLAGRLLPZujMJIT3luhijMJ8XGsUqABdlN7Qlot8cIj02S5otHM3D5qEyecyht8jvvqThOWx4KbAiYK6XwvtWYZOxCSe6U5mhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k/UgGUFQ/IervO6naf9vDvtkGLzpiFNmLQBOINyBUZg=;
 b=R+ZeqOL2OFf6ve7kvoL82/jdYG7H/TtTjYYmw1GjxguochZEpSuglpfZ2TNlDEfqxBN2lm2pOXne9PBJV9/PN2o9ZEjfn5hPWWnobxIeDyep144ZocKQGksUZCi/GfsziL/UzmIXuht42xF5i/ZxjUnt2yFwxKoEuUMqxsNFsH8SkntibuttWJyrZcGVMAKVsDZX+GqmKZ4+evOf8bHLM25YXN6FN3IwmllsWqGzovVaGH85ny9rkEFDmSmkuKdWw+V1u5cbfUYvC5qHrCrcg5jvvY6R+tGcWyZc+33mqTBhPQ6LFwRggrdoYEwsSRTEMRryCSKn56sVSZHTdfSCUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k/UgGUFQ/IervO6naf9vDvtkGLzpiFNmLQBOINyBUZg=;
 b=nf6e1d97CJerNwYrSoSZAWyZ5fme+pUrCc9UCPMvbhKeU2ZvaCEALVaI5Eqq1OLt2Dp+re8o+tpuS83Z+8GCBdFCYQZjMMX6+bzUtX/fAtUpxxLEnBp27LDno+94NVANfL7Esffbk2b/LY1EZSWmah3xrDFlZnDYSzz3yHTqM35mMr1X6pgl8jdEOywH8fdKU5NzyOKTnf6MDZ6GsFjM2eEz4V99E5ma50p8cadIGq5ZyXWmIkOwJsrupGsDYKlsvEvhGoORYa/6HN4MqPTHY9L4okKqCaxOpNoElhTCNQdIzz7wj6Sw4XOw7eGDT7WoOynPQ/DGKdOBcD46nJpacQ==
Received: from PH8PR15CA0016.namprd15.prod.outlook.com (2603:10b6:510:2d2::26)
 by LV3PR10MB7865.namprd10.prod.outlook.com (2603:10b6:408:1b8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 19:41:08 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:2d2:cafe::41) by PH8PR15CA0016.outlook.office365.com
 (2603:10b6:510:2d2::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:41:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:41:07 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:40:36 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:40:36 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:40:36 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJeaAU2088121;
	Tue, 15 Dec 2026 13:40:36 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id ABF789A9C4; Tue, 15 Dec 2026 13:40:35 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko (TI)" <denys@konsulko.com>
Subject: Re: [master][PATCH] layer.conf, dynamic-recipes: update for meta-tpm name
Date: Tue, 15 Dec 2026 13:40:35 -0600
Message-ID: <20261215194035.3419937-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215193750.1613124-1-denis@denix.org>
References: <20261215193750.1613124-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|LV3PR10MB7865:EE_
X-MS-Office365-Filtering-Correlation-Id: af3b4492-2a08-46ac-8af9-08df5ae35d36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261026135527099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: Tbjz6/RyMUjL09FmwgzZUUAOYVUIIBY+SvOx1kosTeZHvRXI9PoaB5YuouvYjLa0kfaaDUGkp+eEy0If9k92/BJG4zM9ts3oSTVYvWFDpg4FnrYqnwNTzz1hf8ZNvwLLJWj1CLqFGazsfskdh/Yd4coSlmhRb2sE4iCM4eYL20Nnnbw2+Em588t1fZ/VBci4QkW+MMZi/9caXjCOjg9pmF+NZq2qmWRYniBMNe1ro0MndAc1HDub7maoIBIa9ktncJ3uv9Pj5msQshJoEeCaAVX0TVh1MCQm9ILQdboa6DDQJYo2gSv1/Bff7OgtS033kJ4y7NJwj8imGG8jjhsM0Al8bTg4a3PuJA2iWmst7XXuN+BevaLA6oqOAJ+yHy11YJtcM2UHvudXEPSsfUWQUgxK8Lyu+QOpig/hVKepDUkVqbeCU4DGxGMXDgI0sQB2nbjgKxPbPoJiu8+udf8ywS2LWrU9uCcJtDPqZ1vlwnSNPT3vtIxL85IavUKFYw+CUA1MTtjHm44ckjOO0hbiWor7enelyXYV/S5LEzYv91+otml+eJWzYAtyXOdpAP+WvdfhZnqAu3ugc7aD8TTQPRva8NxnWHvRytQlfdUuIfsN7FX66oJn6ythDkPXU4Wqn0M69666Tst3JKqNqupfzA==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tnTT5VtTWFR8L9gxmFj6+YfQCpAarALLHG8bTVagwTe4v595bM9xbuajBI+f6KfOw80boiRrMx2bw302tvzHN3LsrQxKrVBwHw9m3UF7SbNrWVUJIOmOJBZMslEHnoNAalyWbrqLUDkqeE/8PgKm6OV7RS7YDYnjqgnDmMUxwf6WYdjB0YeIy5WQQ0t0tgOYUc+N7ksc3JP4zmC91t/72s9q1FVl5dD35dTNvvuiPx0m4Iu/5nGDQAw/tX4YGvUEgry9W8+WlfNNOufw2nvMVPebxcRNSHT22H+l6ThpjSlfyANhd2XzSYFPFCuWX0NztcVzxASvNpkQDqQvIcvN91BHkiboAjFsS5PHPNNhysrM2vt8hfeaUw0hyd40BUW4Dzo7y+HC/ATrSxGFg966Eo14XD7M7mlJXAF//wSure6/qjRWSTZ2zLP3NeR2scdk
X-Exchange-RoutingPolicyChecked: D8xJ3NpsKJwltY4JavF1Vk750VF3gUGGsYTcVBLVSqgEYcWp3xAqx+snAbGyoSHzeRvFT6Dr4AHD6EH/428PSKlKzQBIDtK/lD9xNoTcMrpeb8ZnSjGMihTF+UEeVANt3AR4RPZSwL9uoZhZSrWrPUNBUuZNFFrxkmeeYUxZ9n9ntCMJtYQa7WSagz4PajkcSwCbREGFJaCt8VambVfTgdSUPir9AK1Q+Zb81TShczQIs3ocYE2KbbMxkE9e6huJ8eqqX+04ziPEC+ua6/wlXBdOjAcaRD7mS3CCcsJFNLCOc+/NgWkJRlpDUx+WmhSvhEIVHpz/UyC6mTSEvuVbkg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:41:07.6717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af3b4492-2a08-46ac-8af9-08df5ae35d36
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7865
X-Proofpoint-GUID: QIIx2FNY5vF_gtXwpxl6xoJda8GnQ1WK
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b2197d7 cx=c_pps
 a=YSkC1VwTRJCIXQXpGgeI2Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=LAn4H7mv3V9SUcm24C4A:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX4GO9dnwx55a9
 CldVRhd7qA041nOrKYKFcHlZyRdh/p9P6Zyp1K8buGb7QqQlztMeH/j611OKTQ8FOdQbDQJrKf3
 /WT4oAookvny01NiFo+oSSaSM4/DXggCUPJvWk7ZJ7RxxObWsDiE5zLs7EbEdR9wRC02r7W+837
 UvEMwzTAsmpAlcQZOogRFPC08Yovqc1lU+i7eAriBKXy5sZc+qx/APyjl3idK8aIH4JXfDv8C9Y
 hXKPs+iLx56cV1qsGnuSGB7to4W1cSLePUl7GVOVA6CP7PgwyQ2TEhUhU12sfKP3HOQQ038ktZe
 BOPMtj1Wy50mOzHtHAu+b1GicKOb0GhYUBfBn4GT0/9M9yZHvss4wYmU4P1tgZbK6JAARG+RtVH
 bOpvW3uYaX9hobOX2KaTdVM8g4jzVSctlVwyG1dGDXKzqO/JX4uxGBEdD/W7nbwHRZTAqyRdVI/
 bbfsnpJb1FoUzHAw/pw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX0ZuHCXZf93ZK
 svk5c5GDz9kCRUq7gFTXQXR/dJR1LHqDTMimxtjIUfqVbImT6/Eqf3knLCgOM1t1ofyEBs3GRL/
 W0gnSULHvxFwe1idW/JVOy3tUOPu5Ks=
X-Proofpoint-ORIG-GUID: QIIx2FNY5vF_gtXwpxl6xoJda8GnQ1WK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150078
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:41:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20645
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215193750.1613124-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] layer.conf, dynamic-recipes: update for meta-tpm name
    WARN: Commit message does not include file/recipe name: layer.conf, dynamic-recipes: update for meta-tpm name. (COMMIT-MESSAGE-2)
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
- Patch Series: [master][PATCH] layer.conf, dynamic-recipes: update for meta-tpm name
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 14:37:50 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: f8a71a020f02cd968ea4b9cd351adb3b8944e255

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



