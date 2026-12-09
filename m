Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2427.1796840747227536118
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 10:25:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=qlx+4lrS;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=h3MhzbIK;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: afd@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9I3Ypd2071193;
	Wed, 9 Dec 2026 12:25:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=eIQwitS/e6NdaDCM4tqyMKsXs4qBfNMIUxHv7uM5h
	PM=; b=qlx+4lrSyaL6QRu4JRBOcJOgO78zQTaaw44Tml3YleieCf6cw2cAckpyv
	D6Q5sd4g7HXUPAk+JPgl/ER7Y+MDOClHAKxVI0ETMBU74lhvgh72Tt4k1hUov72S
	hfgyxe5/wcq5M4NS255ra0P/2/bQreBY3aGokb5YWnnpCCylir9BNXIwEYswxeX9
	FuX+BMQVU5gtBhB24qX9Y0MpNxknVMyz7iqg9FnRONe6SFqjaWquHThycpdeSkjN
	tt4zQ3VGPMVXqw5eklWywYapQ3AtqiafoDhcj1nBRc/UUBpwwNmC7NMJBp5qqbCb
	iutLGhCqfNLfTyqlKPPsxUB5eeMBw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfbxc040p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 12:25:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b8PHExt8quq4ZE7DbjCUGh1bD3uuCtb4tUyVAlZ5/CROXvhFE7rJEMQztFBl3+7rStQMr4SKBh6lGTLZlEmm7o2mCXXp+D0uTGR25SK17+DjjJlAG8+gp0ktVCsRmLJo7hvs8P19hzvy7oZGAeH1UD8ot5s4PlfegkXNxXrZ/2PZRpjs4G9mN1roRNwWk9b+pJNZ8npsFjLaKac9t8mDYql6bMKsg6zJZRsnWsxo5OysZsJmphr4MpxSeTzIAtHiWz7RM48c6R+K1SofXY14Csm1NV2gRSCJnLK6fvQJ21eV4KdGSHoYDXPAYB0cEx/lpKzH14al087STaUkN83AnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eIQwitS/e6NdaDCM4tqyMKsXs4qBfNMIUxHv7uM5hPM=;
 b=wixD5j7+lwtGfUaiyEb7N0gtyBRp9vt7vf1yyF1Tk8la2U5JnAifoZeTIQcORL/aPxVuIo/EIt6eCyfatgMyQF291Owox0UlltaTbbMYSun6LR1zxFApkCw2aX1/C+uUCIi8SNmEKnqaKxQzzE2zVFAv5brMIPeup9SkO1PJ4mt9NB2gIRvJDNUBV7WBoIYVBhKjHiYnlogpQVoOF0gVc4AuUtwIqrchbzFiD6j4RpBjTdHFOSiP2Ag4NHRiCaekOlpWqjcS2RSSfVfxEV0jQGgPIVr9E4BQxAkdResNquwav7+gnCiGbkx9JTBDFGuS5+KIfYgfl+qcMWnbqx2cjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eIQwitS/e6NdaDCM4tqyMKsXs4qBfNMIUxHv7uM5hPM=;
 b=h3MhzbIKgi7n10UJALxdZ0khLhcFAuqteXizw6Z6CJ5LUjIFdIOKvvpXrCmJqcY1qsUwFnU3ZEvh018INKaCrX5MfA00VWLkpDZyecLc7klwcLISAF2IoNNPZp5YZ4sq9UYAC+Ru4A3pBDKNGsMZjtrQhpOeltp1pv8qS7sEjEk=
Received: from CH2PR04CA0023.namprd04.prod.outlook.com (2603:10b6:610:52::33)
 by CH0PR10MB5068.namprd10.prod.outlook.com (2603:10b6:610:c7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:25:43 +0000
Received: from CH01EPF000BE945.namprd02.prod.outlook.com
 (2603:10b6:610:52:cafe::10) by CH2PR04CA0023.outlook.office365.com
 (2603:10b6:610:52::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 18:25:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH01EPF000BE945.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 18:25:40 +0000
Received: from DFLE212.ent.ti.com (10.64.6.70) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 12:24:56 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 12:24:55 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 12:24:55 -0600
Received: from [10.249.39.207] ([10.249.39.207])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9IOtFY2842644;
	Wed, 9 Dec 2026 12:24:55 -0600
Message-ID: <4958995d-c0ce-4c7d-8541-acb6d8816b75@ti.com>
Date: Wed, 9 Dec 2026 12:24:55 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti][wrynose][PATCH v4 3/5] ti-bsp: Add initial ti-7_3
 support
To: <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
References: <20261209161313.2621647-1-reatmon@ti.com>
 <20261209161313.2621647-3-reatmon@ti.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261209161313.2621647-3-reatmon@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE945:EE_|CH0PR10MB5068:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f53eaf8-f696-40fb-5cb8-08df5621d43f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|4022899009|82310400026|1800799024|36860700016|4143699003|261009223027099003|261021121427099003|3023799007|13003099007|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: QIpinuFqZ7tq/ul7iA71RoupnZxKY7S1pAnSIQcA5gCZbqAE/ctmrj3Q7XvA59ciCG6/yai/BaUaQQu4HWsaB6f3ovyFHnuJpVx1xF947NFO2xmZAucA8/sMvQ5aJ61PSC6SMr0oAjxP3+g5bGPyD2qGReSvGEwt6S96TKkTLsJRniFg8bHIeTy2fHOOvxrV5yuMrR1I4xnQGEKVDj74/ASpPKnwz98inzUuBbpuELcGckQ9d6cn1CnAHtnan87YvLeVTx8+gkLad7W/ZnVErYuINbkvC0VDN8gL42MKQbT4eQYbvTImTpnLXD5kUBeF5oi6QFFI4h1dQLW/BsuYRYBRsNFuaII8aMQWS44rOEcwmv4v8yPWnl63mfLSG0RunQrehoD+FC8+Yqe8pKL3fXnRybrJKlKxMhNrIwzc4o5qiOMlQp+rZ2sAQLiBeAHEtyGdqAKWGGE/fMMWelInEl5OqVG1gI56ghoxqpYQ7aERZRtZnbOJYfqgWwtdy3ryt5U0/CWxL/URuBwwMguGpGKuDgi8jIHAdfjtx3k6BBgWWA8HzPmgEMWd2OAQhe45EaSB4WtPacJ81gODXISR1apZplsb4Qy9+25TVIbM17Mo8+v6KkxBPybSSRpYwUy/BURIiokcACybFJhp16N8qw==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(23010399003)(4022899009)(82310400026)(1800799024)(36860700016)(4143699003)(261009223027099003)(261021121427099003)(3023799007)(13003099007)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e8GspBhrY1cu8elvIevwnFLRf7LouoOpqPgFN1ohp2Zsyssg1wABH7STaE9AWl4WMM8ezgTXeo3eVeYYn9tvskzUtBp5POgz04SzjTPQqUyPLcjhbZ2IeBOm0bg/F08Y8f2uCqxC7mdDCaFaAf1OwFKys6wWPW2Ec6LXqs6dSjuz2D0WE/gfC76LKIlXULsvLWAx0QIgFatozkp+2fCArptcNxto2sty/LK/t8qIcXas1Xyc8ny5dvsNA0SP8dbw4TQAiq78RC0Jgha1jPw+czcF0w162WYLMvKfBxtziE2n7uspwS9EUCZwFJPEalqtgWwQBFlG01uizdwYZq/9Ge5x4jDEPobpCY9JEV4iVyk1cf0N+Jx1Ia/DSWjWBIdriKJrzgaEsmUpxnaezFHB+ccoIRWf65quBGV6ytPhDe4iYvlqLcjYUc4nB89LsPxv
X-Exchange-RoutingPolicyChecked: NzVBdQG7Z3J23mA1uMtOVzek4VonBp8j5DEJVvWUiqeZ2A3dG+lK2h1Vk7rFM0gdX+dqYU3KlGdrknjbms13ecy/z4IxzW55PJDGwDRmsltKWVpLaPhmZC7x0rTafC/v1VVRud6VOPKAw9OUt/IV8l/4+Devr34w4MUbqFawjN1IYbw7KJFUuPArb8bR2TZYuN/h3b/StDitQWBVBAYEM/yd+jPzLxd14ect7V6IEimbNEJocRZ9NA3p45CUWv8zkaDoPr6LYA7aNmhIsCUwcslLre6YCWsSPDouYn9I59t8B7dZ7nirO86hRmJrNoTNcag9OsEBagFZA0+XMwXfkg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:25:40.3810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f53eaf8-f696-40fb-5cb8-08df5621d43f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE945.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5068
X-Proofpoint-GUID: eGv-e8b5ezQaTi1WvKMslT9rlj9WrodK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX3NqE+BtoKUbH
 dXuWJ8ieq8/k0aMeEMEcXP8zu0iMi4CQgDHufhT8aQRarH7qHA19d5VDAQAPoICD/4t+gmETBYG
 OnYhpZGIOYGUf1ljE6cHCEmLBgQv6Rw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX7Cuh1ZDQAe4f
 s2uceWLE7QMFacnFnh9AOz0KEonTm3Yxr+5DDqMKp9GcTWSShHYCFemFY14kvNc00+yDoa1+AWF
 03uuaCj+wT34Z6PU/svCH08UZW1COnL3CAMz5xeAV1AM/42NEDRcCm6gceHnl1GeC44fdgiRgyY
 vR9G/KIWxZqqh78M4W4kjUEkJeVrOEItT8kBeY9tnttX/S68umPWjXuMoNaWpBmdWOadIGwI4Mv
 5uFmElXVpdUdIOuPuY+QwaB3HsaH3kYmjD+NGyLx35GJrPS26XswFQylZvIbdGQ17pDUaLewjxC
 6+58xcYIp6dKp5KUpchA7icN4d2nfP2GBGJJn4dlx/LV4oRpCedLwis6H6ZePpqUi2ThJzFoTCQ
 OyUpZ+wrsauJRnZ1RYzAVN9u1+P0ZlBxKuNOV3TFYKsegIoWhay5BPQ7fWZwDr2ZTs3NhP0/qi+
 hvK0c/exkUl6B1/DrAg==
X-Authority-Analysis: v=2.4 cv=cv0OAF4i c=1 sm=1 tr=0 ts=6b199d29 cx=c_pps
 a=cgmL7KMsZDthlzKGM6UXqw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=9zp985tRCiPzgbr3jLgA:9 a=QEXdDO2ut3YA:10 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-ORIG-GUID: eGv-e8b5ezQaTi1WvKMslT9rlj9WrodK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090067
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:25:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20619

On 12/9/26 10:13 AM, Ryan Eatmon via meta-ti wrote:
> We are preparing for our next LTS release, this version is not the default yet.
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
> v4: Disable SGX, Rogue, and gc320 for 7.3.
> 
>   meta-ti-bsp/conf/machine/include/ti-bsp.inc | 14 +++++++++++++-
>   1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/meta-ti-bsp/conf/machine/include/ti-bsp.inc b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> index d9f59159..5ebf17ae 100644
> --- a/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> +++ b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> @@ -3,7 +3,7 @@
>   # preferences for kernel, bootloader and graphics components, as
>   # well as a dedicated machine override.
>   
> -# Supported options are: mainline, next, ti-6_18, ti-6_12, ti-6_6
> +# Supported options are: mainline, next, ti-7_3,ti-6_18, ti-6_12, ti-6_6

Space after "ti-7_3," for consistency.

Also is it time to drop ti-6_6 yet?..

>   TI_PREFERRED_BSP ??= "ti-6_18"
>   
>   # Use bsp-* namespace for overrides
> @@ -33,6 +33,18 @@ BSP_BOOTLOADER_VERSION:bsp-next = "%"
>   # GC320 support requires out-of-tree drivers not yet available in next
>   MACHINE_FEATURES:remove:bsp-next = "gc320"
>   
> +# ==========
> +# ti-7_3
> +# TI staging kernel 7.3, u-boot 2027.01
> +# ==========
> +BSP_KERNEL_PROVIDER:bsp-ti-7_3 = "linux-ti-staging"
> +BSP_KERNEL_VERSION:bsp-ti-7_3 = "7.3%"
> +BSP_BOOTLOADER_PROVIDER:bsp-ti-7_3 = "u-boot-ti-staging"
> +BSP_BOOTLOADER_VERSION:bsp-ti-7_3 = "2027.01%"
> +
> +# GC320 support requires out-of-tree drivers not yet available in 6.6
> +MACHINE_FEATURES:remove:bsp-ti-7_3 = "gc320"
> +
>   # ==========
>   # ti-6_18
>   # TI staging kernel 6.18, u-boot 2026.01
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#20617): https://lists.yoctoproject.org/g/meta-ti/message/20617
> Mute This Topic: https://lists.yoctoproject.org/mt/122673863/3619733
> Group Owner: meta-ti+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/meta-ti/unsub [afd@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

