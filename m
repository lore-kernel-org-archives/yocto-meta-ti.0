Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6886.1797977780908570822
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 14:16:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=RrCtLDvD;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=S25ev++V;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZOI8735551;
	Tue, 22 Dec 2026 16:16:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=q7QT9YE3DWxWQAe4Qhx6Ngi1NsbzIjD4J72QkOAuA
	Iw=; b=RrCtLDvDkEcAiel2xhHAEnqoyE3TYtMAB9XG55KF4xIKf2o9r+46oGY+x
	A3xKcjLSTTm8O91VTQWIw6uYCdT/EtY1IaDx5fgi0oGXLin6AyFvJgKeK2cAfGQo
	onanNxy0EnOZYdA9d3rKZIhs13OwPX8S0w8D5jmwUW/DAAH1cVGQDhQNkDQUal3P
	YikaLm+UueWjenza2tpRXb4qVx87C4596y6vUIAsmcIh1CaWKyipqfb1NL0+Lh09
	ZNVuqNFROWCSyYGgr+2bMJ4f74zgClixTVF6xd8dj0Te3RMNz3jqd2DMRDlZ/6GO
	gIvCztH5FhPSVCJrevAz1LEG87ywg==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010017.outbound.protection.outlook.com [52.101.201.17])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7v4kg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 16:16:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AyqEYBCeu4aoQjGlQJ2tj0UH88+UxjFV2AAEAesXcrvYedSu46N9Mfm0G3pRow4Canvbd1Myeq63f1AnAtRJTPQQsmO2MYwKLRmjQaJW+iNdk9Q2FujD6bZlCdS0z+oGzNUndodSBYmkA/PL7xLvQjFZcu9fRmjOgE5BncxSJed1BD0m3UouHgK602AQDPlGWnZFuXer2LxegUpDxl8WfierHw5/7fZqDlrejoQPWUO6gGPvG9OUSUofTiS10ucaW77LRLmwrfkkvdyC67pheJw1e3A8tDS4UxVs96z5TRslNo3F0t9KWO8zgg8XZuivvoJM/JescoKxqJjBXt3nWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q7QT9YE3DWxWQAe4Qhx6Ngi1NsbzIjD4J72QkOAuAIw=;
 b=ZWv8iKnUhlNX4FK0uPmYSmy08b9ca3jNeLm5SyYf7BYibNlTA7gqAdnGog64i5SQPAdM8E4ucolM8y9NpX2qe9UBYC6wWoBQMyjtY1s2wo/7nCWs12FzUUwQCxOhSSRIM/XL+2dU3JclTU+HRAeztlsqFEY8/OzzVHCCiCYBzdocxmTKgjXeRZqYIgwAWA9B+QkNNqtxiPMf84A5eEa68YBhH5I3xuNaA7dnOLRcnG/g7Bwcn7m7GRCHu6frKBRPBbVWP+EQKUt8uE3liXHXrJpH5tD+WimbOiIPeqbDoP7I1+GPfg63IWmoJJnvsPoD1Jzmu2sr8pA2MHTYrKO4ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=outlook.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q7QT9YE3DWxWQAe4Qhx6Ngi1NsbzIjD4J72QkOAuAIw=;
 b=S25ev++VbZX87g9p9zR4mXwLpoqWBcC++R+Iuc0RL0EsVIIfwPNRmSPc5mkiLXWSmU6UEto9XN46LrB6+X13FQbWsSX/5NeJ2fQZhdJq1CsRpaNlMKysYJ0j6NyQGgfDyX/upS9SQnSiZ5tvOFjBE/rCcb4lnz/M9aRPihbXU5s=
Received: from BN9PR03CA0383.namprd03.prod.outlook.com (2603:10b6:408:f7::28)
 by CH3PR10MB6904.namprd10.prod.outlook.com (2603:10b6:610:145::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 22:16:12 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:408:f7:cafe::2e) by BN9PR03CA0383.outlook.office365.com
 (2603:10b6:408:f7::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 22:16:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 22:16:12 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 16:15:47 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 16:15:46 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 16:15:46 -0600
Received: from [10.249.68.44] ([10.249.68.44])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMMFkkA666333;
	Tue, 22 Dec 2026 16:15:46 -0600
Message-ID: <52a6aa5c-9d90-4b43-b150-e6133eb48f7f@ti.com>
Date: Tue, 22 Dec 2026 16:15:45 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti] [master/wrynose][PATCH] linux-ti-staging: Set
 DEFAULT_PREFERENCE for 7.3
To: <charles.embedded@gmail.com>, <meta-ti@lists.yoctoproject.org>
CC: Charles Dias <charlesdias.cd@outlook.com>
References: <20261222150520.56466-1-charles.embedded@gmail.com>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261222150520.56466-1-charles.embedded@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|CH3PR10MB6904:EE_
X-MS-Office365-Filtering-Correlation-Id: 85fc54b3-d274-4f5b-8283-08df60792ff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|4022899009|36860700016|32650700020|376014|82310400026|23010399003|261021121427099003|3023799007|10067099003|261028144727099003|261009223027099003|13003099007|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|56012099006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 48BTBm0+k/xXVPzUqR3L/0MA6xURMXt7d+19loTLsZd/ItMAAre/wp3Y7sDIAWtUpPjyepyInAydGPGFfKAz/BbYfuMZzW0dxxJEkwwHoBoueZTuhayzzNcqHXh34XhoCZVz0EhobMmpfDY9VeNVt7CIcnLopidi7KTjjwspqITs/a3o6FzDUnjD3FXQ/CB9fFJjN3bxDZVlIxGb0l0VUclYhpKvm20wk57xFKZQlOZvzgWTPKvowT7CdLO33s4PPf0JozWO0yS6pImU7erdo64wS1BkyqTowstl7UeZPV0ckIK5PwcX49ZFNZv0YS8drQA1mtYLxo4aWmWQh4D/+Ic+UGFdT1j9bgLacyI5NhU4OwbrekvhcTkknkOCDTzIaJibLk27HNNqzxSCsPeHsfQmippJPLJFQSH/cAUldqaxflTJ8NtCfofWAo6iOaA5Cm75oCM2El7viTh7VpghaCwqWPxI4LZnOevioHOpdODQl0Taq2FAPUvVShFcpjH8hhrA2LzMdcdSE0IGCLkE8aaiUnokdNVZPQ/SbW61Y2jHeMRXqGIbWBDDOcFnEpTPZsRy5ecP0XO38hmkam9niCb/9f5l0gKlQB6YCJ8dwMSQSnFYGe4xc8bk65r8g+3COKSHFqQxSYvan/6YIEMF4A==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(4022899009)(36860700016)(32650700020)(376014)(82310400026)(23010399003)(261021121427099003)(3023799007)(10067099003)(261028144727099003)(261009223027099003)(13003099007)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y3lrndrrX2bT9yagu2BgR/tzQPzidyfKJXMdR6J/FMj/Ydwo5wYxrdUtzoCHgkr6zfaYUEV90gXdPPsiMNhhLk3s9tlLnAfKLvVlk1QjOUr7mKvIjFe0fTkQ7GILoSgX/cmig8HcGDgYQLuFF3sWgt38L6MPQtzf/PoGp6vJP7aO4pMy5A6lohd6DjDoG2kq2KgyOkkgoF9ax/9Wc9KTCz8qvwIMCwvcKDsRth8NreY8pJh5qViYkGyuM2fLriY+W+bEGbSDJuUCgTMBJtDn69CCsGCNC7bm4NSrh+zTBivhbtXqrTbmA/2j1+mNABJlRKmYTpGCRRIxdMPBWGdhKpSsycTJ4hemEAwsiS3br8sk1if3I3E8LgobZnwFVUvrBDaEPPeKk/9S4CgVdKl6sF0OImOqvQXHaMx3vCh1cj9Rq8D8xVZPNS+4kfQoAF2c
X-Exchange-RoutingPolicyChecked: Bi8psD5BFMTZQyqBzAYyOtn98+QbmjQ/XTrEwCRPfghso+PrHoWhWU+1kDsByjQdlx77FxQpgtnvrO7f2rV5q655Fzdrg6zsfaZk7f5Shet4Q53r9QQGbmHd3TV1we/9NJPFW3RRkSs7fwDzNLMNvG1OLsKnhnXPigevG+GB+LE9zyXZiCmPHI5JCh06+hw/RHqjk7v1Tcw4JsGsA0jO529ZGbq45NfmRIafoumLoBPG2f00DZPUVVPj1WO73nAH7wUBA7Ur9t5nCC1r5YRgLSrpb6DbqE1AOw3RSVmvDirwI3HSY5yHr46dhf/Ro58vNaCgZkNu9lRK/Lh7t34jjA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:16:12.0337
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 85fc54b3-d274-4f5b-8283-08df60792ff1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6904
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA3MiBTYWx0ZWRfX0/vwFsvjcfMx
 jNpvKV/SZPEDk7ehMLk1te0HDzFIWqMWbzp0bIGGZtY/K7/4BxcdOGx5fOtFohX5sLH1LqJtfh8
 kO/ZdbBg17A3kTB0L6ukJdmVWjePtuYB2IUNC+1SMQUySyWXLbmKTaOLLPDUXj49TVBMQXX2F+F
 UcA9jquWdf8AlOoRbdJtfA/xdxNa9J9n9Vh8ocpSSPBjVytfG9LkBb71nf8nZ8pacoqy64nN2xo
 PgQwPKfBJSrIewJyzY6VuKtitld2lEjBi/42FxxXXR0d1sLnNC4TY/2xULCxNja87wA+kmPTneP
 2Fc9Rfihm63N7SQl+Ck5H2ew8iVJe/Sc7dQYI6BXVo5vc/uf0S1/yh3waE675sD7RbIYLVgtcDz
 Ae8lQKUm99zUqM0yG4Av2MYjUq80+8aa6KM/Ld1i7n0rfE7UZxfLU9gYfjj73kswLCNU05//nhE
 ptHE3petZqqlfrJTYEg==
X-Proofpoint-ORIG-GUID: BHs5GFudZOTxRbE3UJIHO9uJeIw5LVe5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA3MiBTYWx0ZWRfX73Ptf0kX3Q7u
 RzdVUQt5LF/p/K691aAD+7r4M0ras/V3yGwJBwcdTITKdaG+42lMmagmGS1cW52GqJuovWUZeBg
 fSXohoe3OEDDajJdryPbsnOrpc0yGqo=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2af6b3 cx=c_pps
 a=EaWthEyNNaJ7GkMLLYePaw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=iGHA9ds3AAAA:8
 a=UqCG9HQmAAAA:8 a=sozttTNsAAAA:8 a=N0M3oguJJiPcGy2zRjoA:9 a=QEXdDO2ut3YA:10
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: BHs5GFudZOTxRbE3UJIHO9uJeIw5LVe5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220072
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 22:16:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20663


Oops.  Sorry about that.


On 12/22/2026 9:05 AM, Charles Dias via meta-ti wrote:
> From: Charles Dias <charlesdias.cd@outlook.com>
> 
> The 7.3 recipe was added to prepare for the next LTS and is not the
> default yet, but unlike u-boot-ti-staging 2027.01 it does not lower
> its DEFAULT_PREFERENCE.
> 
> This makes "devtool modify linux-ti-staging" select 7.3 and fail with
> the default ti-6_18 BSP. Normal builds are not affected.
> 
> Signed-off-by: Charles Dias <charlesdias.cd@outlook.com>
> ---
>   meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
> index d41dbbd9..f171645a 100644
> --- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
> +++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
> @@ -38,6 +38,8 @@ module_conf_ti_k3_r5_remoteproc = "softdep ti_k3_r5_remoteproc pre: virtio_rpmsg
>   module_conf_ti_k3_dsp_remoteproc = "softdep ti_k3_dsp_remoteproc pre: virtio_rpmsg_bus"
>   KERNEL_MODULE_PROBECONF += "rpmsg_client_sample ti_k3_r5_remoteproc ti_k3_dsp_remoteproc"
>   
> +DEFAULT_PREFERENCE = "-1"
> +
>   # LUKS encryption with fTPM kernel configuration
>   SRC_URI:append:k3 = " \
>       ${@bb.utils.contains('DISTRO_FEATURES', 'luks', 'file://luks-ftpm.cfg', '', d)} \
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#20661): https://lists.yoctoproject.org/g/meta-ti/message/20661
> Mute This Topic: https://lists.yoctoproject.org/mt/122897706/6551054
> Group Owner: meta-ti+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/meta-ti/unsub [reatmon@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

