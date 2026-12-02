Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4721.1796243511852555688
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 12:31:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=pnNlgG8T;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=LWenK5gN;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItY843849063;
	Wed, 2 Dec 2026 14:31:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tpzEPi7AiGJ//GzjZgI/jM4Musxqi9Z6vKHix2Jm3
	v0=; b=pnNlgG8T3Bn8sPwGIWJeD8XsfeDPBmvtaYye37jy1W/OZxAGl63z9Mf65
	3RTdKe9kYErwum/PxyP6YZ0wMYGO+mXw1Y5rlQRMDcfFDdnxVYst4lnxmTOoL2wb
	hbuUQzcZmDPeO/8IlwgL9H3jIS4Mg5GTFNupa0xe6h/AVOLL0Gqc1pBXPHKANn/k
	bybARtb9ME9yk5SNOdiBIHWfwk27N0jZRmT8fBok38eHXpJHgfkrpS/MVx/Ex8/t
	TzFMoBoVB5i+UpAvYojLrQuZeAhsJszA8tefQBtyuAx16fk5isONJIBMG69iblWn
	KXD4ib2Ha7G1+kM9nbouOchQ3JIWQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jant31s1t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:31:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QOYrdJkT0Hikh0HQty4kPwPgxUJrnpQyJkEnsobcaYUW7VgUf9YQG0P3LOKegPoN9NVpjFlfw/GZQ8vcGyixhIA/719+gAsxznFaEVpjH//qWSQ81xAnunizFvxlYgYSuEWxlW97mPoC9C9BK5DL+zKuBuZCbZWQbNj0vnCmisNgXH06UXeWe5xHSeF6Bu8s1zzgwoS8ar2yQiROlSV5k/KaYH/yMO8FNytWb7+2og/DukgfnqLhbbwuQkclkJ00LWjOe8QfYyWuQPcdkrcXod305OJh0+gdk6IKk8ZE+kCr2ebiZmp09I4C796j9bw62jcPMZHvU90bbNBimWmytA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpzEPi7AiGJ//GzjZgI/jM4Musxqi9Z6vKHix2Jm3v0=;
 b=GLB+ZQ7MBwR5iX/zMu7W0eG/owKBSoj3e5V3b9u3X/ce8z1UQ+y/NmzeHYsAYh6uUqAx/VIzMZjSFWvwSts+BxO0b3ZR4xpjURZF1SBs/9zzoVXkkUInSfbmL2R/kYbWMZpBRRNdkEgKXjc41oJXuW/a3w+iVQ/wTM3HzJhx22prUrjz2cY5vpSTXelPSrw+VXIv5wq2V8sZZ0HVOIhQ8gIT8zzr4b1shoVsHO+0toDv4WVW1tWzUHEXUVesnsi/ghqmx9mLosukckFx/sHA4HoZIv1VcZxUOodvTCHL+05sHqn+ffRwg86QpPXDoyskJnR7JNirTMCfg+WmLNBclg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpzEPi7AiGJ//GzjZgI/jM4Musxqi9Z6vKHix2Jm3v0=;
 b=LWenK5gNK0EeZWsBPRUrzkBo4nuy++kJBFQM3OM5Z5aBwbhXo24wewusvcedKI7W1tE1OKpGvhuTY5KY2j50ntCfcG2EzTqfRA63fH3l0xDdGOKgkkOVmDyeQujhJas94Q81SaENpmjKciVnMx6wPln3h/RoxQCBv5dn/lghOm0=
Received: from MW4PR03CA0109.namprd03.prod.outlook.com (2603:10b6:303:b7::24)
 by SA2PR10MB4810.namprd10.prod.outlook.com (2603:10b6:806:11c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:31:43 +0000
Received: from SJ5PEPF000001D1.namprd05.prod.outlook.com
 (2603:10b6:303:b7:cafe::a) by MW4PR03CA0109.outlook.office365.com
 (2603:10b6:303:b7::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 20:31:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ5PEPF000001D1.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 20:31:41 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 14:31:03 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 14:31:02 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 14:31:02 -0600
Received: from [10.249.67.23] ([10.249.67.23])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2KV2HL1164327;
	Wed, 2 Dec 2026 14:31:02 -0600
Message-ID: <3f09dd93-4c0d-44ac-9812-5bf61faa9e63@ti.com>
Date: Wed, 2 Dec 2026 14:31:02 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti][wrynose][PATCH v3 3/3] ti-bsp: Add initial ti-7_3
 support
To: Denys Dmytriyenko <denis@denix.org>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
References: <20261201200609.714145-1-reatmon@ti.com>
 <20261201200609.714145-3-reatmon@ti.com> <20261202180817.GK6542@denix.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261202180817.GK6542@denix.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D1:EE_|SA2PR10MB4810:EE_
X-MS-Office365-Filtering-Correlation-Id: f770db15-14d2-4280-b1b8-08df50b34659
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Slg9zfYGrpu6bgylpXwXuyuMsvVBUaOi0dDwcN2Fy4rT2okqBr7Kdm/M2OGjP46hz5z+N4aQemkdJdhUBoHrFNnVD/tiVmYVtbiljgXMyFb1DhEmo8SxbHrwQdSOfSUOxQ+eVVlin4Y/ZIdZOHX38shTxbQO6HqSW2LFIa2xmog8dVOpmm2BqAo2+7l8USPjN2zPSOQGcClmgPxGI6zqIH+iuVTobom0gF8NHo8MPer2fMbmi2HjqvWTdlvKbsg55kyYtTvUJVrAE6z/SIKT3ZiQiMsVgzH7l1UOlz0Sr+tu/iIYaWlm4GcZQa4qW6yl0VzI9c5zTsTPezzKpkrwCo1wxykyQ0eUoPDvFX1f3HBvmbIYGi8whEjJt88Ujt8jLdLJKVFspQXZMm2ieigpPKu3raARmT0AsM1pkP/jroPIQmuKQOOu23ze17Tsnc96A3Ix9aDXbNWGhBit9AfUj/T+LojEfabhogwn5COJxHidpsz2UX2Rl9bixoWuzB+Al8Ifc8U4eisR9kkM8GYmQmmv6n5Vy6EH8ePm0wSKHpFJKfTtXDUJSMMf6Ztez4Y1YjB/zQuaa7dzifIVyDnihoYFmt52J84EpI34qdd+d0TW5SUoiuGINXFLexT1YVPKUrlgow6YbT0fo+TOSkx4J7Ilt97iE/qfNnm0QyJmW/Ac20pV3yad5qrdR+kz4Z92KmZdW/On+Rp66T7R8BoCZw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yRIKtIOJkrbwzn22HBOjW1hzdouu6X3OfqlbxvqlVxtx4FZ/OptAHTHMsd2HkDTUcjUeBbeXm7TGp3oGCmW1uOSNrQa923EnA12ntems1hmR5ebDYeUovZ/gSI0vb5xUSk/q4Mdfad87j0J6z5kAu8lr5383GRzVxouC43mLbMNmM/8q5UtOiwjJBVqk1i+bGmyoGJ4H0Ij7UDn4zsQpJqGnN6pnjlYNaBgGHV+BvAN1kQsAQpI5pqbVUT4eUuGMajJgBo4oQ1EzXIBthT0Dcu3q2MaUuo8C3p/vuQM+FyYA8jVdyt0M4IXr/D4cc2FYAnbigHew4MNFQgOJ8wzQwr/6RQgp5+V4GeNl858caiXjpCRldGgRmzXhUiEYoucmkzumqw38f/uRv3gOlm7wGpIp84MOcXx39UMISgF4qeUIsoAsG/6UcEz7u3LZc81O
X-Exchange-RoutingPolicyChecked: C2mQtcPLYT+473Yb2792h9uwfjR4MnWqmGCsWW3yQrGWBHAOCM3jbAkMpm2/R2Sg11JVYMua4XskFdK99VvsgrAbHA9lij7SRtjqrZSfpvfbmllCIQ5SsiuiqnoqdrK2dCL2hwCwQegCXlwmpHXw472N8f6dznEPQxFgGSzFNvkYPpPdtgPuC8jbL/pYyKt8jidMt8Yv8C0KSoq+4xs3fVq5FKA2rBrJoC270vOzG/L5H3/ZysrfwK97+GhaFDUoR8297/64a8eHjtasr0eHcppo9Ik7qg06mNDwe7aTLkIOuOUr7mTgWDFlE/cBpqqa4e7UotJRwgszYCmirZDzXQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:31:41.8241
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f770db15-14d2-4280-b1b8-08df50b34659
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4810
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MCBTYWx0ZWRfX2IR3vceCqFxS
 htKO740lFqFw3Tu+KZmcgdHMYl4HWbT9nSUmcA1usVFlqwFisBx74hNc0Ogf8Lq9ivnegRvv9v2
 9T+7y4Bxtux9p7JAkE617I2PwVd/1AA=
X-Proofpoint-GUID: wx4rw7RBNMPuYIB1AOiTNHu79l148m08
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MCBTYWx0ZWRfX2gT9MBHUTYwf
 H7IQ+Uc8oAD8Nlu0JP69PyiVLKJ0sKpfEHotnbek1ld5vgS5SYN0YBKb3kMtywYlPL4Yin6dUMc
 9xrIlTgwX8XJJ/CMjTZJBoCdYMMn7C4FI+zCiqVpHZBoo0b7mNvfGsM1jF8r0tk2tiLIonrHzvI
 umun/jx8yi6ICGmWr8EAp9A5mJs59rv4RNTk9s4Lwb2qQ90hN+lQtJThz6G6PzJPrHVdoduaEEt
 sv3222d7XE4qCF6VPEsAEFGl/KjUcJJhT1ekxktucQxd7vmNttZjL6ooWhJX396KY+giauDqHTB
 wdcEpI/U+8JOew5Cp5PruY0b+bSwHmkDEEFlX6c0PY0xieBWxSDc7yn57VUpnCtQJPp7KSTEVFq
 NgbvNk4ShUYOFjcsiIdEMJJno5ctU5ErP/keJrHrT2so9NFVXFOXh8g3nz1UuzXsR+CQjue0UX0
 dwDOGb4q/6WTUUGpnww==
X-Proofpoint-ORIG-GUID: wx4rw7RBNMPuYIB1AOiTNHu79l148m08
X-Authority-Analysis: v=2.4 cv=GOWdgeNK c=1 sm=1 tr=0 ts=6b108034 cx=c_pps
 a=9n5CQ2h0WC+XkeHDVU/11Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=6AcjEkkwmTQvulih4T0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 02 Dec 2026 20:31:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20600



On 12/2/2026 12:08 PM, Denys Dmytriyenko wrote:
> On Tue, Dec 01, 2026 at 02:06:08PM -0600, Ryan Eatmon via meta-ti wrote:
>> We are preparing for our next LTS release, this version is not the default yet.
>>
>> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
>> ---
>>   meta-ti-bsp/conf/machine/include/ti-bsp.inc | 17 ++++++++++++++++-
>>   1 file changed, 16 insertions(+), 1 deletion(-)
>>
>> diff --git a/meta-ti-bsp/conf/machine/include/ti-bsp.inc b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
>> index d9f59159..c55120de 100644
>> --- a/meta-ti-bsp/conf/machine/include/ti-bsp.inc
>> +++ b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
>> @@ -3,7 +3,7 @@
>>   # preferences for kernel, bootloader and graphics components, as
>>   # well as a dedicated machine override.
>>   
>> -# Supported options are: mainline, next, ti-6_18, ti-6_12, ti-6_6
>> +# Supported options are: mainline, next, ti-7_3,ti-6_18, ti-6_12, ti-6_6
>>   TI_PREFERRED_BSP ??= "ti-6_18"
>>   
>>   # Use bsp-* namespace for overrides
>> @@ -33,6 +33,21 @@ BSP_BOOTLOADER_VERSION:bsp-next = "%"
>>   # GC320 support requires out-of-tree drivers not yet available in next
>>   MACHINE_FEATURES:remove:bsp-next = "gc320"
>>   
>> +# ==========
>> +# ti-7_3
>> +# TI staging kernel 7.3, u-boot 2027.01
>> +# ==========
>> +BSP_KERNEL_PROVIDER:bsp-ti-7_3 = "linux-ti-staging"
>> +BSP_KERNEL_VERSION:bsp-ti-7_3 = "7.3%"
>> +BSP_BOOTLOADER_PROVIDER:bsp-ti-7_3 = "u-boot-ti-staging"
>> +BSP_BOOTLOADER_VERSION:bsp-ti-7_3 = "2027.01%"
> 
> Does it mean graphics support from 6.18 works for 7.3?
> Or should it be disabled, as previously?

It should be disabled.  That will come in v4.

> Same question for gc320 - has it get ported to 7.3?

I doubt it has been yet.

> 
>> +BSP_SGX_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-sgx-ddk-km"
>> +BSP_SGX_DRIVER_VERSION:bsp-ti-7_3 = "1.17%"
>> +BSP_ROGUE_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-img-rogue-driver"
>> +BSP_ROGUE_DRIVER_VERSION:bsp-ti-7_3 = "26%"
>> +BSP_MESA_PVR_VERSION:bsp-ti-7_3 = "25%"
>> +
>>   # ==========
>>   # ti-6_18
>>   # TI staging kernel 6.18, u-boot 2026.01
>> -- 
>> 2.43.0

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

