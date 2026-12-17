Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2859.1797530812285386054
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 10:06:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=LMEvqN6o;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=HTeM+C7R;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFApmY2465089;
	Thu, 17 Dec 2026 12:06:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=0slsvTCSw+2njWK8Uwdv00tBrvT2cams9nLyAu1HD
	tE=; b=LMEvqN6oC9o1rpHhMuTtmg+c/UfnjeZJxgt0XEVfXr+3a//KTsZhfxEUb
	KZ1NahCwSnWUAQt+NfizPLnnwAesJiTp9KkO/zrJTEpo1g7AIOoJ+A8U9yzYTBvM
	tTfSuG9p5rriY0L5b5N27S05A84jFQ0oQgXOqD8u10c3LD5/AP9mqNuKYncetAGh
	hMjhcTX6SbOwiGDoJEyCU3CmGRu8OxMXmOnPAocnBoktho3Td4gPEQ2xXWXUhiLk
	i6FSb9+124WEyacS47IQwnHyxKVPBhhXht+6MMIqAGzdB0ekoyA4wsj6UVaTBNuG
	mGSQjw8l3KF2zNacGKzlQ133Ibr/A==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013047.outbound.protection.outlook.com [40.93.196.47])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmfgttfjc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 12:06:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=knQ8+JCzXWXbRZljOkgtvMxewLEKiOhVBBwFcUSYdQkBeoCJuGeD1xNsy650A1Sm5w6A+8LZEveNimh0/UoYUPYB9oHmkEONqQohz9FNy3trffvA+7YekJXVPZp/1I7LKSBsXHoDBko4UuTm57r3vuVX6ATMJTWUrgEVzUirJBwx5np+9q6WNM+Mg/Lv009vREKZEGaKIThn61UwLtoJmFSLejA4uNa2SMpOEla4fq7CF4dnUCxNe102EWHgnW23UrDwj9AjZMn1YnoQDxQ8tfp536ubTVRe5rHoDD5H/Kiy7t1iuvf4MT8qX37FbjGyyll04EzKi/smV1zAEtTPKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0slsvTCSw+2njWK8Uwdv00tBrvT2cams9nLyAu1HDtE=;
 b=rZ/H/0g7ojDiqKbNVd+jZT5Y+Ehn6r9VTP/oZlvRbOoSq6Akm8S0MUXuZEuzCoVJB0GOlVJmGLX+iUW6rjdctYyMfjnWHQOzs9GGmIdILjxZXvMcs84v1JRGsaICRFvoAjh1SiI6O8ULorv1UEDHmBcOO1Q6BhUlhfq+RvrPU+h2d+bpkXdjF+V1GdVwZsOao3zsr7vqOw1mI8+m/YQwxckXArd/oMk6KPbviyq2U4qMAF8OGxkIXxbGxKhpDYwAB/Jc1+LnGHTbXV+JSg85egV4fLrvYq2OYU9hPugr0pZWw0v2xmK+1kqlM5wHFTWy5o+bRR2hcVVZ51582v+3Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0slsvTCSw+2njWK8Uwdv00tBrvT2cams9nLyAu1HDtE=;
 b=HTeM+C7RYWFVcSQUf8s6k/aUk30GnlSw8DiJ9koAOPOAVeGHu9E7abvkkqdrpGEK4sB6DJOmX1KDHI4rOWnKW6Rnh/vl9lq+tmw/d1CB+rlaz1JpvdffwRVPteW8G1Jdk89ZBFz2t4OyfhwMMC8wIFQN/zYR14ylOMjG4KPbl0Y=
Received: from CYXPR03CA0047.namprd03.prod.outlook.com (2603:10b6:930:d2::8)
 by DM3PPF76BAA8D48.namprd10.prod.outlook.com (2603:10b6:f:fc00::c31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:06:44 +0000
Received: from CY8PEPF00000051.namprd05.prod.outlook.com
 (2603:10b6:930:d2:cafe::22) by CYXPR03CA0047.outlook.office365.com
 (2603:10b6:930:d2::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:06:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY8PEPF00000051.mail.protection.outlook.com (10.167.247.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:06:44 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 12:06:13 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 12:06:13 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 12:06:13 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHI6DBs2896763;
	Thu, 17 Dec 2026 12:06:13 -0600
Message-ID: <d2dd698b-d0e5-4db2-9a5b-9358e5ad2d84@ti.com>
Date: Thu, 17 Dec 2026 12:06:12 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware
 sync for gl
To: Denys Dmytriyenko <denis@denix.org>, <rs@ti.com>
CC: <meta-ti@lists.yoctoproject.org>
References: <20261211173030.3752995-2-rs@ti.com>
 <20261217174409.GP6542@denix.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261217174409.GP6542@denix.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000051:EE_|DM3PPF76BAA8D48:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c466fc3-0b52-49c1-fd8a-08df5c688268
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|4143699003|261009223027099003|3023799007|13003099007|18002099003|22082099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261022115727099003|261022075727099003|261028144727099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6J67m0T3npt5IlIGAtS9ZO9znB7g+pbmDhmLLgvv0R9Kau2yLk4BDIwz2HFb+uBqDv3UKzJHZ2j+tHblbZhf6YOjt+yltn8lkqcfu5Ii0iPsL2cl59b7BiEoWNoiZylZDnQsAajJj+T8jLOrHNnvL7Ro30uvl642BvMMx7cLAdyk8SD+Y4FsW6u+TW9p6m5Uq840jYuzhv4ndECEelNbod5aIPmoejBFXzeCT1UjkrjPnEjQM/U4M0wsYASSlxm5xw8+DNK4rQY6niWLi9bc5jZuwRHUR+vJc6Bfbh6pWLCv+KPj9j4766xFLTz9MGEdEIGcGWm/vVxH2ElqqFW/UXphcMKe+szWP5dSNEdeOO8S7nMNcI/7xfFnEbcZLqwJXnaAOSnF64ViJ+GG8KqJdv+XoO+Fju3UntCH/vmHFt8+fW45pn6/ZCF3rlkbJDoyqfYl/1TpipswdDG82srz4MXH5L/quVW0ZjD7a+Sp7dwu5c5d2brJG6E5CoBI6y6Tk58ERjuAWRSOnSDfhPTFiA73GJVoZYygT19Kf5dRMwenauqUCxJ96Fm3+uspJwaFkCPVHi0/tdKZNuO9Q8TfVntxEEgAf9WbKguNzUNryWCVZgW1HN7X22SJhKIEWCHWoWzh9MnppezEnDQcE3A9VnvFVBM/IUyvP1UXHBPa1fV7RSwYr4mX30aO0ygWqBRKsnTthmhKlRx29LR1PN3g+g==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(4143699003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yaViYQcOD7pZT2b0Pk4fTPJRZnRctjqghf81X7r+VGMBN43+0FEI9jRdfBmz5WRuUiYERF8rPbtyOh+6u2ETru75CtPZROGiYDSJyBVwubSGsLrCgq0wJY6mxr0fz+HzRHnJOxVKoXHu/h2M90X0xZVoA1wEcrxkz5U+oNZ7aJJm83HzdUcVbA9/pYJTVOk/wMj4ed6fGT3wPxXbKOK4dgdqFJBJp5k42NHWSKU4JII9uBlPb+72lOovKoWk2G0N2eMKwYkE6qlKNVUVCBB4irXxWNWch2BtBBYcIcfqOMZ54wr/zbDjcDo5Z1jB/NE9Xp/FDtXk20y3p23nk0KXCLHmVvp6lgc8G3tpFfBneOPTkxW0XmopNY/IzKLNDj/KCN4w52LvdEnSEVYMjWgskhkyPtl6qZSDi3MNe3RquEt0zFJdALv+H+UuJo5wm6Na
X-Exchange-RoutingPolicyChecked: Mu+R/iTe/mfrSVTEtQPObu8uInRjgCLPygEawPjxxEKEpmFkMwJnXm1Bhc7TG9XMZ302rAzqN1Gqh92rgc+iU5VwITtVUcHB1mJ9RLJoxCT5YqDuoThF9hUAgx3GC7/7bZBTPRQ410blKdhhNucEuTGPrZeaGeYCUEGGZYYZwq8qTQEYKejeT3jaE57MfK5/deFInoDZlqX0ELBIyg0raU4JhlCMQE0rTSLyNF5EZT996D+PUYkvp8DN82i+DF+UiZqKrqT7BMfjKteVAvMQWXG/i86xJ1GWmliOKf+Gedbi5wpAzTKcQmd9BBaOTQJxRn1Q9iKSZea6JD49twbG2Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:06:44.3360
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c466fc3-0b52-49c1-fd8a-08df5c688268
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000051.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF76BAA8D48
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX+yM3MoxrpatL
 kbchjAR2qihWpZOSYmKCaH5ASK0J7wOr3LPA+r2iiV1B6BJ+vHggZWKBgxLHQvHJ4k4tGGe4fh3
 PTQU2qgxn4OyOzHnFXP0QsCJxf0FEWmZsG2pkyC3GQrPDFlCrdaFUByuAnZBzCtjOKeiWuH9fhs
 e+/zs2NOaI+/K+W68dTEZX5NxZg/8CZKaKJOOJvSWJEQyKq3tUBZH6qealRzilXbi3k8BuE35v2
 gNS9JgqZSxwHqy6YQxC3pIczJKx8f5cDukvPSCoivH0wYrtlavYAil4rtwzs70wz3Nq+GapEgzD
 oq6ewdYL9euPKO1spi+ucnDSPcsPd8uAVjbWv058qOhlpD97s/qcfKI389TRFSAZfA9nEpz6xyl
 oF7DVAFTrAD0PfsI4KYZOyuUf1tpatN9TBM5/JEbn4LDhEoWhzVkp7POf7UtyOgShgGwCivC9fi
 oXYvusIvnt46wEOwaeg==
X-Authority-Analysis: v=2.4 cv=H9VOUOYi c=1 sm=1 tr=0 ts=6b2424b9 cx=c_pps
 a=AE2032bzocsdReLOztW59A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=NEAV23lmAAAA:8
 a=sozttTNsAAAA:8 a=BLWXxtAtDT96Yo0t6aUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX9e2NReScPgsA
 l2v8INuEwotA471K0TtkBZ1Ypc2iW087HfBvXAuiUuopKAuxIkP5wyOfTB/2zekV0zkFkxgCigB
 tSyhm0uCaJSTLf6p67KB7p9jTPr+/FY=
X-Proofpoint-GUID: O4cD7QoqoF_XSN_xwS_iaofT-g_8ENSt
X-Proofpoint-ORIG-GUID: O4cD7QoqoF_XSN_xwS_iaofT-g_8ENSt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170072
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 18:06:56 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20654



On 12/17/2026 11:44 AM, Denys Dmytriyenko wrote:
> On Fri, Dec 11, 2026 at 11:30:31AM -0600, rs@ti.com wrote:
>> From: Randolph Sapp <rs@ti.com>
>>
>> Fix the spurious hardware recovery issue. This should be the last of the
>> known issues with this porting effort.
>>
>> There are still pixel format negotiation issues with tilcdc and omapdrm,
>> but these seem to be applications failing to query and limit render
>> buffer formats based on display buffer formats. Performance problems
>> with Weston 15 are actually related to invalid vblank timing information
>> on these legacy display controllers.
>>
>> This concludes my SGX work for this year. Unless I magically get more time.
>> Final results are a ~15% performance improvement (platform dependent) and a 1%
>> EGL conformance improvement. No known regressions at this time.
>>
>> Signed-off-by: Randolph Sapp <rs@ti.com>
>> ---
>>   .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb                | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
>> index 98ffc2cb61af..87e8fef27f43 100644
>> --- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
>> +++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
>> @@ -13,7 +13,7 @@ BRANCH = "${PV}/mesa/glibc-2.35"
>>   SRC_URI = " \
>>       git://git.ti.com/git/graphics/omap5-sgx-ddk-um-linux.git;protocol=https;branch=${BRANCH} \
> 
> Unlike ti-img-rogue-umlibs, this repo doesn't appear to be mirrored to
> https://github.com/TexasInstruments/
> 
> Since all other existing mirrors or local snapshots are now outdated due
> to this change, and git.ti.com having issues serving git repos externally,
> nobody can build for SGX platforms.
> 
> In reality, there are other repos (like wilink, etc.) that are used in
> the build and not mirrored to github, but those haven't changed in a
> while and local snapshots still work for those who keep them...

Good call.  I haven't taken this patch yet.  So I'll hold off until 
January when we are back and look at getting this repo mirrored over to 
github as well.


> 
>>   "
>> -SRCREV = "28394219309a381612c49d94d9cb1bd85fd23b10"
>> +SRCREV = "6bb4ff4941cb6e8c7d9efa2789cd409b3adc4c81"
>>   
>>   INITSCRIPT_NAME = "rc.pvr"
>>   INITSCRIPT_PARAMS = "defaults 8"
>> -- 
>> 2.56.1

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

