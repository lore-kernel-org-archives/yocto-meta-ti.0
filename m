Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3880.1796409569444902294
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 10:39:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=YKhuQzId;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=dTyJQxvv;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4INbNK638054
	for <meta-ti@lists.yoctoproject.org>; Fri, 4 Dec 2026 12:39:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=a2lJokv/khJxPZ8+YAN+eRUyzAGUiYfRgtr67we0K
	Bw=; b=YKhuQzIdrbsowEccH3L81vNLz4+yPqgtzOakvJypIor0tmNrU4WcXEfPy
	8NL6M06KlJFidNwjY7e/jF9gbHhrrMeCBENF4VoLShlLULrYmwaV+KgYYLa0/9B9
	aXqmoEQXZnqy7IASeHx35360g/tqjgI6dLF/uMyJeg6WU4Li9sEItBLwR6xekJuL
	U8SOqwdW8xeYZFH/TdXHHS/YtLQ6Gdnm9hM+IsnbaTSDH5dwTFpRv7NGkU6eEhVG
	JoCbkfvEKv4bJE0PEiCYuZ+5A8dFjVfWTMgNJLQlBZtnHuMmd3QiruONp4Mlp+Iy
	pbmvxx01rb6kXTsTZqQWQDyRTzKUg==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010028.outbound.protection.outlook.com [52.101.193.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jc1tg0dmy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 12:39:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BXcjz9S8yybbLFrsk5NPgHheFITPHQtRkjtD0d8LctlHMgVVYEQSdlxvn+mzkLRkgVuUXlMwN6bo8zRKNnawB40m5IC++KvMK0x3d1gaLoNLCZlSLpBM50v64T5BdW4y7S5hyzIa7fiHHa1HNM4/CXuf7Nr9w2BKTF412vZB2ruJcB81OQBLqnu1vkOIsl4OTv29pjkNVFC786H3BM12reW6QeWWjewkkYRTcJ8dVxHFIZLW3mNUbWZ7XZwCkfmF6l5tdR5egEM8cU0ewGDcNp5hlSwDi6dulhkj3ef+s1rZdLzFUbniW3SiYwV1hfu6DE0xzQfciEcuTVBTCovL9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a2lJokv/khJxPZ8+YAN+eRUyzAGUiYfRgtr67we0KBw=;
 b=Su8flPdh0sRKIo6JSMOqkzbNOuZqPuylh6pcsLm2yxoDK6GsO3n6v2BocCdHeY0aKKq1OK17HStSfGxjgAN5xk/xWxnQpschu8pY60uaVnOGX8RYbP4+00DER05n+zfzaHzsss4H1DV+HF0FtSTLiX2VDR6CFaE26EuQRZubqbW/143JAebBYJhHPhsS0AwLrC9NXrKhmomwBIW6c0VX2KYbR9/mH8X+K460AWzeo+XyTeHZ02mPTbnT5NvuvU6t/vlvgTqupRCmLdrLSf7FVyN+mFmLS9v9mNWdlDO1824WuZbXwca1W9Kj6DZZLUDFrqzF+nUsed1KLP+9UNzMlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a2lJokv/khJxPZ8+YAN+eRUyzAGUiYfRgtr67we0KBw=;
 b=dTyJQxvvI71q90KseMqBNO1b7V17KI9HN941QEtM/u5xPcPDPxSTIFwrZKrtEZPzmBsXNFLMFdfBmoYybuH+no2tBogsjdjwcch76AAfDav7DNlXaRabeDasYRqc3ocLkQPNLwkT6mMt5CvlFIvVcEzGclNXaCdtUHWSLifWuI0=
Received: from CH3P220CA0034.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:13b::11)
 by IA1PR10MB6075.namprd10.prod.outlook.com (2603:10b6:208:3ad::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:39:24 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:610:13b:cafe::88) by CH3P220CA0034.outlook.office365.com
 (2603:10b6:610:13b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:39:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:39:22 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 12:38:17 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 12:38:17 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 12:38:17 -0600
Received: from [10.249.67.23] ([10.249.67.23])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4IcHat2049182;
	Fri, 4 Dec 2026 12:38:17 -0600
Message-ID: <390e45ee-55d6-4715-9494-96404e182ba7@ti.com>
Date: Fri, 4 Dec 2026 12:38:17 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti][wrynose][PATCH] conf: k3: Add ethboot tie-test-builds
 configs
To: MD Danish Anwar <danishanwar@ti.com>, <meta-ti@lists.yoctoproject.org>
References: <20261204093423.3309136-1-danishanwar@ti.com>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261204093423.3309136-1-danishanwar@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|IA1PR10MB6075:EE_
X-MS-Office365-Filtering-Correlation-Id: 63929d73-7492-4006-d650-08df5235ea68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: SNQrNgLqDW+Ce7PCaTY4eFhOlZhrd97Mn5SBGw3a4fjiZqL0E9Rdi9WRermRLPuNqOmkQ/RIaF7la4K1Ylj+rn+094/+Qg/MCuWGplRuEKLLmhHfrsBTqohlTprr6C9xh2WTRFEW6kdzEHVey87PCCevlJt1Pum483CP6GDZkImV6KWyp1gZag4Kbnyl3bbd7wfKMJi8ELYWjtMUY6TFFOQJufpLzr3SYNAeuK4cgLbq4JwBR6dfWrtvt1o2295N6mTK40eiiX2e4OruhsJ9/rLIYgTFoNrP+ae5tJmbhmuq9JL0TUSxj56At06PG5K/REqo3v1h9yPlIMwBUTKKzHpYSwmW/lZRcG3FLScyYwMixkc1VOexR0o/QWwCO57TGeYMwGeZfpRE+wimx3vbHcdjQkrtpJmNOd4npbqLGSiHvGIjjQ0aFJX8MiWK1uYvl4AKUJ0TmKt2pyPniFgy8bj0L/ON4WGucCCRJt760+nGEG9/IX8fDiCY09iTh1tyc09b3qE6MAcYdyDYYDfLxnqzBsmoHZ/NxK6Q42i6fKaycGRxTbXErdBTLwpTJQ1rxUdJTNxGjowd+ebau0lkGTrjI2VTBc4j1jLHtiqb19IrHfabitCUUmP4wXMP/W9V/T7S/tmxC7cKExpuXG8sH8COEpVV7YyiCp/JmokfonZoc75uINRtT2EI5NC3J4HtzoH+pQOv3vvRhO7w9sQgUA==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6LD6dgyWNpYZTMp+NcyF0OfzaOptCo9D1ncfrXcG785X9v1nJSH3sZX29DJc5lh6LdLr7nPByRvZI8vLuk3Caj5yKzEWtGoAKyBDiqSaOb9rg2eDBUpz07dcGH/qkK9PmwqLtyZy4a5GSxiu140sR+PlR+V2PLJqfHUF7aqa1rrVXR1YWD5NsjVL5ls/Btn1cEauH2CNFnNzQp/03bTUrGQ0AOiKhvZw46xKI2lcmPKTSoOk348blhiAGDr6bXqngF3eg463/3bnd+n486/DtkSgypRW8eOqtF004qB2QZV2GKavKkAkGV1fI6TwpytEs2VQz/52or8zZxobduqKnwQggBrwupLA4C0LoUxnwh2yoln7UoqIgNk9HGEogSGt12iYFPeoAFjQiIOD26YoENlPhJl5Gnxh9InrHbd4l8YK4YN1TiISxJRk3kt93jQ2
X-Exchange-RoutingPolicyChecked: EeEtT/2F4RTWOhvOA1++roRPQvfHdw2rzk6rRGYS9oDBqi2Vm+H32muBAaT5fTEcx40vhZqhkKVh0Ecr2gekoQXNLD5P2Cgyulhv6BtkXjHNJxi9BISuOzlKias94XhM8hDTjSQ2V4lXp/hGYPtxp7lnkEfRajfHB1qPNg343bby9XJnTCFtTwdo8Jet5P3bOFkLVqRiuQXz+n+GgLn5qySgN8EgjUV/CplVeJ/LyH05MzRYoicbWhXdSazaeGD3oSUDsXbkvvdpAjiKPK0KxGwZv24FEJT+WpuSoZf0MH3FjuMI04kc9+bYmJ4eWpE+zGl+ByfK7hrF6PnsVoRERA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:39:22.8222
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63929d73-7492-4006-d650-08df5235ea68
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6075
X-Proofpoint-ORIG-GUID: wseAewWHDlnht3pBqanNFR8xaq2i6kZc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfX/+YaCsoRM+Pw
 4F0oc/wxlBvynmlDMz8mpDoHefgXzPIbzMvoTuTl4g1DvrldcNUlPmYaVQBoTP/jahadgwaSrdW
 TP2+DB1a9Fin8oxksvy8eBFcKofE1WWpY2Or65iApKUdgPi8qJ5Z/U3HSfzQef+OdHnqfAR2M3L
 dErICFEXZ0XzuJHvYwMH3u0K1hKk/k8i8gIkIjANFEDtb9T8kLbRhVV4WVMKxD0etP7hwwo7u2x
 LqA3SHaCIE7iv6HvHi4mqM+tsSpG9yeeLNdfAm7mJHEk4f2ADiJvKx8A7UF17vE6XTQZh0mCisv
 j2SAOx6uZ67jKLBLB4pEDOc2S7JHf9642EYRiw8gxnSpoOSkkEdlPANmox9G9K9QjF54IfPAp7F
 Bt8/ZYQcKYJ+BHDzn+6lN0OO4lDMpuV7jLhBqN1WmBls2WzbV6nHciJpHP+7Z0vV4gjdXOjqUIr
 fGQgfVJcQpAluO9jY8w==
X-Authority-Analysis: v=2.4 cv=NP9AaE6g c=1 sm=1 tr=0 ts=6b1308e0 cx=c_pps
 a=e4reWzpetjGbn3OykFohnA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=l8-Oc0x8_J8glqAdPJMA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfX03IMp/sc7lnh
 MLN6Oxzk2QXNeOHtMNguAPS1LIUsb7g1KFqwzQXGhodgjkGhWmY5YkvHAOlR38Gwb1pLKkkS0Ph
 1gbwnDPayLKJtiDGuFmUHodtLDBYDwk=
X-Proofpoint-GUID: wseAewWHDlnht3pBqanNFR8xaq2i6kZc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 impostorscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040074
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 18:39:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20608


On 12/4/2026 3:34 AM, MD Danish Anwar wrote:
> Using the UBOOT_CONFIG flow, build the Ethernet boot variants of the
> R5 (tiboot3.bin) and A53/A72 (tispl.bin, u-boot.img) U-Boot alongside
> the main config when tie-test-builds is enabled, the same way usbdfu
> is handled on the R5 side.
> 
> Covers am62x, am62x-lp, am62ax, am62px, j722s, am68 and am69.
> 
> Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
> ---
>   meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf   | 3 ++-
>   meta-ti-bsp/conf/machine/am62axx-evm.conf        | 6 ++++++
>   meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf   | 3 ++-
>   meta-ti-bsp/conf/machine/am62pxx-evm.conf        | 2 ++
>   meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf    | 3 ++-
>   meta-ti-bsp/conf/machine/am62xx-evm.conf         | 6 ++++++
>   meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf | 3 ++-
>   meta-ti-bsp/conf/machine/am62xx-lp-evm.conf      | 6 ++++++
>   meta-ti-bsp/conf/machine/am68-sk-k3r5.conf       | 6 ++++++
>   meta-ti-bsp/conf/machine/am68-sk.conf            | 6 ++++++
>   meta-ti-bsp/conf/machine/am69-sk-k3r5.conf       | 6 ++++++
>   meta-ti-bsp/conf/machine/am69-sk.conf            | 6 ++++++
>   meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf     | 3 ++-
>   meta-ti-bsp/conf/machine/j722s-evm.conf          | 6 ++++++
>   14 files changed, 60 insertions(+), 5 deletions(-)
> 
> diff --git a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
> index fb2fa7cf..e3d1769a 100644
> --- a/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am62axx-evm-k3r5.conf
> @@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62ax_evm_r5_defconfig"
>   UBOOT_MACHINE:tie-test-builds = ""
>   
>   UBOOT_CONFIG = ""
> -UBOOT_CONFIG:tie-test-builds = "usbdfu main"
> +UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
>   UBOOT_CONFIG[main] = "am62ax_evm_r5_defconfig"
>   UBOOT_CONFIG[usbdfu] = "am62ax_evm_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62ax_evm_r5_ethboot_defconfig"
>   
>   UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
>   
> diff --git a/meta-ti-bsp/conf/machine/am62axx-evm.conf b/meta-ti-bsp/conf/machine/am62axx-evm.conf
> index db409e5b..3679966f 100644
> --- a/meta-ti-bsp/conf/machine/am62axx-evm.conf
> +++ b/meta-ti-bsp/conf/machine/am62axx-evm.conf
> @@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
>   FIT_CONF_DEFAULT_DTB = "ti/k3-am62a7-sk.dtb"
>   
>   UBOOT_MACHINE = "am62ax_evm_a53_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am62ax_evm_a53_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62ax_evm_a53_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
> index 292b658b..79472e0c 100644
> --- a/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am62pxx-evm-k3r5.conf
> @@ -12,11 +12,12 @@ UBOOT_ECDSA_SIGN_CONFIG:bsp-next = ""
>   UBOOT_ECDSA_SIGN_CONFIG:bsp-mainline = ""
>   
>   UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
> -UBOOT_CONFIG:prepend:tie-test-builds = "usbdfu "
> +UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot ${UBOOT_ECDSA_SIGN_CONFIG} main"

Why did you switch from a prepend to repeating the list in an 
assignment?  That just leads to making a mistake rather than simply 
adding additional variants.


>   UBOOT_CONFIG[main] = "am62px_evm_r5_defconfig"
>   UBOOT_CONFIG[ecdsa] = "am62px_evm_r5_defconfig"
>   UBOOT_CONFIG[usbdfu] = "am62px_evm_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62px_evm_r5_ethboot_defconfig"
>   
>   UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
>   
> diff --git a/meta-ti-bsp/conf/machine/am62pxx-evm.conf b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
> index cbae21c4..c9b563e5 100644
> --- a/meta-ti-bsp/conf/machine/am62pxx-evm.conf
> +++ b/meta-ti-bsp/conf/machine/am62pxx-evm.conf
> @@ -35,8 +35,10 @@ ECDSA_BOOT_FILES:bsp-mainline = ""
>   
>   UBOOT_MACHINE = ""
>   UBOOT_CONFIG = "${UBOOT_ECDSA_SIGN_CONFIG} main"
> +UBOOT_CONFIG:tie-test-builds = "ethboot ${UBOOT_ECDSA_SIGN_CONFIG} main"

Again, use prepend to avoid duplicating the same entries.


>   UBOOT_CONFIG[main] = "am62px_evm_a53_defconfig"
>   UBOOT_CONFIG[ecdsa] = "am62px_evm_a53_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62px_evm_a53_ethboot_defconfig"
>   
>   UBOOT_CONFIG_MAKE_OPTS[ecdsa] = "${TI_SIGN_WITH_ECDSA_KEY}"
>   
> diff --git a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
> index 9c8147e8..6b707007 100644
> --- a/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am62xx-evm-k3r5.conf
> @@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_evm_r5_defconfig"
>   UBOOT_MACHINE:tie-test-builds = ""
>   
>   UBOOT_CONFIG = ""
> -UBOOT_CONFIG:tie-test-builds = "usbdfu main"
> +UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
>   UBOOT_CONFIG[main] = "am62x_evm_r5_defconfig"
>   UBOOT_CONFIG[usbdfu] = "am62x_evm_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62x_evm_r5_ethboot_defconfig"
>   
>   UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
>   
> diff --git a/meta-ti-bsp/conf/machine/am62xx-evm.conf b/meta-ti-bsp/conf/machine/am62xx-evm.conf
> index 5f75943c..9eaf1a99 100644
> --- a/meta-ti-bsp/conf/machine/am62xx-evm.conf
> +++ b/meta-ti-bsp/conf/machine/am62xx-evm.conf
> @@ -33,3 +33,9 @@ KERNEL_DEVICETREE = " \
>   FIT_CONF_DEFAULT_DTB = "ti/k3-am625-sk.dtb"
>   
>   UBOOT_MACHINE = "am62x_evm_a53_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am62x_evm_a53_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62x_evm_a53_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
> index c65c624c..46a13e3a 100644
> --- a/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm-k3r5.conf
> @@ -8,9 +8,10 @@ UBOOT_MACHINE = "am62x_lpsk_r5_defconfig"
>   UBOOT_MACHINE:tie-test-builds = ""
>   
>   UBOOT_CONFIG = ""
> -UBOOT_CONFIG:tie-test-builds = "usbdfu main"
> +UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
>   UBOOT_CONFIG[main] = "am62x_lpsk_r5_defconfig"
>   UBOOT_CONFIG[usbdfu] = "am62x_lpsk_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62x_lpsk_r5_ethboot_defconfig"
>   
>   UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
>   
> diff --git a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
> index 44fc82ff..10f5e01c 100644
> --- a/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
> +++ b/meta-ti-bsp/conf/machine/am62xx-lp-evm.conf
> @@ -27,3 +27,9 @@ KERNEL_DEVICETREE = " \
>   FIT_CONF_DEFAULT_DTB = "ti/k3-am62-lp-sk.dtb"
>   
>   UBOOT_MACHINE = "am62x_lpsk_a53_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am62x_lpsk_a53_defconfig"
> +UBOOT_CONFIG[ethboot] = "am62x_lpsk_a53_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
> index 4637f7a5..4cfa6d56 100644
> --- a/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am68-sk-k3r5.conf
> @@ -5,3 +5,9 @@
>   require conf/machine/include/k3r5.inc
>   
>   UBOOT_MACHINE = "am68_sk_r5_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am68_sk_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am68_sk_r5_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am68-sk.conf b/meta-ti-bsp/conf/machine/am68-sk.conf
> index feabbfd1..59e9c0cf 100644
> --- a/meta-ti-bsp/conf/machine/am68-sk.conf
> +++ b/meta-ti-bsp/conf/machine/am68-sk.conf
> @@ -21,3 +21,9 @@ KERNEL_DEVICETREE = " \
>   "
>   
>   UBOOT_MACHINE = "am68_sk_a72_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am68_sk_a72_defconfig"
> +UBOOT_CONFIG[ethboot] = "am68_sk_a72_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
> index b989cf98..3d653592 100644
> --- a/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/am69-sk-k3r5.conf
> @@ -5,3 +5,9 @@
>   require conf/machine/include/k3r5.inc
>   
>   UBOOT_MACHINE = "am69_sk_r5_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am69_sk_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "am69_sk_r5_ethboot_defconfig"
> diff --git a/meta-ti-bsp/conf/machine/am69-sk.conf b/meta-ti-bsp/conf/machine/am69-sk.conf
> index 3785dca6..64758b51 100644
> --- a/meta-ti-bsp/conf/machine/am69-sk.conf
> +++ b/meta-ti-bsp/conf/machine/am69-sk.conf
> @@ -22,5 +22,11 @@ KERNEL_DEVICETREE = " \
>   "
>   
>   UBOOT_MACHINE = "am69_sk_a72_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "am69_sk_a72_defconfig"
> +UBOOT_CONFIG[ethboot] = "am69_sk_a72_ethboot_defconfig"
>   
>   MACHINE_ESSENTIAL_EXTRA_RRECOMMENDS += "ti-eth-fw-j784s4"
> diff --git a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
> index 3cb95142..b3ab772b 100644
> --- a/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
> +++ b/meta-ti-bsp/conf/machine/j722s-evm-k3r5.conf
> @@ -8,8 +8,9 @@ UBOOT_MACHINE = "j722s_evm_r5_defconfig"
>   UBOOT_MACHINE:tie-test-builds = ""
>   
>   UBOOT_CONFIG = ""
> -UBOOT_CONFIG:tie-test-builds = "usbdfu main"
> +UBOOT_CONFIG:tie-test-builds = "usbdfu ethboot main"
>   UBOOT_CONFIG[main] = "j722s_evm_r5_defconfig"
>   UBOOT_CONFIG[usbdfu] = "j722s_evm_r5_defconfig"
> +UBOOT_CONFIG[ethboot] = "j722s_evm_r5_ethboot_defconfig"
>   
>   UBOOT_CONFIG_FRAGMENTS[usbdfu] = "am62x_r5_usbdfu.config"
> diff --git a/meta-ti-bsp/conf/machine/j722s-evm.conf b/meta-ti-bsp/conf/machine/j722s-evm.conf
> index 8d69a23e..6df44eae 100644
> --- a/meta-ti-bsp/conf/machine/j722s-evm.conf
> +++ b/meta-ti-bsp/conf/machine/j722s-evm.conf
> @@ -16,3 +16,9 @@ KERNEL_DEVICETREE = " \
>   "
>   
>   UBOOT_MACHINE = "j722s_evm_a53_defconfig"
> +UBOOT_MACHINE:tie-test-builds = ""
> +
> +UBOOT_CONFIG = ""
> +UBOOT_CONFIG:tie-test-builds = "ethboot main"
> +UBOOT_CONFIG[main] = "j722s_evm_a53_defconfig"
> +UBOOT_CONFIG[ethboot] = "j722s_evm_a53_ethboot_defconfig"
> 
> base-commit: 4b52aeb056d58286dd9291be026634b8de134377

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

