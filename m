Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3479.1797362534947924112
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:22:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=PE1g7Cpu;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=JXaURzoa;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICskE1373957;
	Tue, 15 Dec 2026 13:22:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=egS/YM9HNj2CpQVAuNu0uebE34PWXwVGInxDhVkg0
	lw=; b=PE1g7CpuM+Ht1BTyNCV2yayT2mKOrQVz7jAR40lZF8D0jcuZ6COFORaQX
	tgzTDT4vEIK0IChruPiQJvE9ILYAn0rn5LRAsaW5wjMJEODmKippKtFKRtyOeGa0
	EKWnkdZrkZoqe6E08J3t+8GgaWPFXQAsM/DACtWsGET8za6aoNaQLB/VHJPAse/P
	BMsLspH59VAIrFfh+KBcAJqS/DANjUjENJR9z6YiFN0GFYZaVUG1PnaMlNuitAB+
	WkoD4a/ltotCI9a2L0dD1rUwDVuarB7Ds8r7W82Gf6TEwUdnT1WZ2RHrPUWa0tAT
	Ea/DxXSX86h2T9MxzsO4ewif4CWKA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7ve6d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:22:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pfi0if0jKyVmRNxS4uSlrWd8+Tf0yFF5seCbKIztnO1TvM6JtcjKGoGMflYHMK9xIXruAq6a4FwJ9dxjQgzbo6w1E6P/rsxpKwi6xahn7KiDiHkieVz2ATstvi+MGJQoxc6qeO6oDqvhx84OjeZ2u5ewX8Qs5EbsGHPL4/CSrnlEqsIwc0FslW0qTI2fO47FAj+fCapC4cXWrW19QXBiefg6Jv/mX3+vUBo6xAMispFqaBFWl1vtfocZa1BivPOdC8mFLj5qbjJildvs70845q+qHjSGWcNjP+7fzmCLKGu2jhFSGRmvxWy9AUuKXzCD0VhIjAQCDcu8nkSLewppog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=egS/YM9HNj2CpQVAuNu0uebE34PWXwVGInxDhVkg0lw=;
 b=oYc++9NApBC5GtdRB8I2BFia0+MaviyRRyy3DxgD/nQUl2QwrFvILSCB3wftd21xaCgv4hd1r5ommy++kKVmw8snErNy49txido78N6tnejMEw7zCqe2XdAwHQLpjMuemX4JLBW4Jj2nGExo0YzU47BN7Ey0XAwEW70VxMToULb/ZHYqOnGDIQJ2RQUly0/UWHcACCSnVFGNDIN++d9lKkMyTc42Je3FyDYbPKFTHsGEjz4akrXjQV8k1OELRyPdGptxQyYbIoCsj53XLC625YnJLj0YoPdpUFoTvnWRqcJYxIh78BcfyrIc2IPeUzfAJvf7KA0m6GfILF0WzS3F8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=egS/YM9HNj2CpQVAuNu0uebE34PWXwVGInxDhVkg0lw=;
 b=JXaURzoaNq48mxwvozsKGKp8XgInTcykghapzxbRauLjGBj/gpDxONqQL5rIB1KEwRCKroamow7UbV1K9xYXmrAEG7N1Id4iAQs8jos/Mk1pE8lmAZqITzd/TVj7epPXf5pAE5RrI/gkA6mTFE3Ada1dmnklxOnSMk5n5IgKziU=
Received: from DS7PR03CA0287.namprd03.prod.outlook.com (2603:10b6:5:3ad::22)
 by MN2PR10MB4382.namprd10.prod.outlook.com (2603:10b6:208:1d7::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 19:22:08 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:5:3ad:cafe::6e) by DS7PR03CA0287.outlook.office365.com
 (2603:10b6:5:3ad::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:22:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:22:08 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:21:25 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:21:24 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:21:24 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJLOmR2063701;
	Tue, 15 Dec 2026 13:21:24 -0600
Message-ID: <e2599845-3a1b-4dd3-b0b5-f45805c646f2@ti.com>
Date: Tue, 15 Dec 2026 13:21:24 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-ti][master][PATCH v2] classes,recipes: Adapt to new boolean
 variables
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
References: <18F183365D6E750A.928337@lists.yoctoproject.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <18F183365D6E750A.928337@lists.yoctoproject.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|MN2PR10MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f98b511-6a6e-485f-076b-08df5ae0b63f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|23010399003|82310400026|1800799024|36860700016|376014|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: uSZjxw4hkyJ41Gx2mVkCrni0AFTb9mdfHPE4dZky+cyFc5gz9dskFVKD8t3jIG5EiKsADZkIhc9aNp6tI3nhJv8FRw3MLwne8v6rCuxd9EwrDaGV6fho0aeYF4og1ETX+jRq4MRD4/dwejxdoLHR7WAlCkDflhHUxgOWQSxQIugEpyEo7iPk9rKXfiWp0dXinjswSYYgEX3oriQ1CZJqP07UR92yTZKRcQUoVThge4+IaoTOtjbjw3q1tgUFlsoFbIab1emTZWv5XV04VCHb2PO5StBSPsEWNsr8bM+aZfJPzVCmimet1/J0Q1qinPaofHdkuhPjK5jHkTIsOV6mehACsv9iNuCZbkwqnKK1dHSpeTdlea3t4JZWy12G4Dx5KZQ0IrgH6Rx1eoFJ8DVITfNGhte1FQPYSFS78Ko61Q38TRFXaqBuTYRg98oAteXbDyleH9znccyDk5GIBnd9n1f6lBpJzIVH2mT1tBClxStwitOPE2G7xk5gOkYHn14IACt6UB4bT8JGqC2bIUG/LjHAkQJxLUkgF90JigcX2hlUANY6FmUfuOaXBoiTy36JOiIjUN8Wq6w0FHOCjq3or+UKGnYMgf8LpCQxJNpk6v4=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(4022899009)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(22082099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: efwyJZwPJtoxsKKC+f85kg0Pb5OXOwJxRswp0Aio+Q5IXv3DNjbm1zxnYsBCuxmCZsYsxAzTUjQTtouKPQqxCfdI8WoKD7hnMw1GSRV7Uty+p4z050oI8I8Z2N9WnC5k7j+jTR6A8jS6nYXIGgxM0PjP2yURZF9TS5VaASXQtEd1iQSiHtYWyxMICnW5YBKyb9E7qelNG/FWpg4l0Iz94OdX1JJ3NDtJ8Slj7uIBHcdy0C8I/SsVhW5wYqUeALYt4HX9+44S2NQ+Zkq/DFdIQQz668jiG/m51Tl0D5jqLT1K1V+Dv5p9DgvBsD8VCGyLO3E1X/9oZ9MQHdr/M7MTtT590G2rOZJnwVfN0sudoYiivuqE5sH3XMz9wqshGs48UZV7yNm6zszsGtFhOjEIcq1F0/AY8f1nCDIeA+dhjhfbfIjKTdwpHmNKI63lPqsY
X-Exchange-RoutingPolicyChecked: bChgQFlLOR8yGiSd6NqOxIS4aYr0+utCXkaYYA+NEOjnzvum1v21SiOXQnDAj6hvrHWO+SWij+fTsP9eb/zeaTasGHsFtTgyol0fMmBOE4lgqgXT0qgNK2XYYP3QLAF7SXDudotnP5WCIgluTBDGZ+db67qA+BsdFl7XS3EyeE5PsFp4d6i7pySOT0J+bmxK3VD94GInG2hbSJTG1dQrRRjzf5zamugYfIaGA69r/X8Bg6c8Nf+Ix4abEmCVYw/Q8a2FqpjEnoAIPeLNGWjAGpIvZncHS1RJDNM5HjFZ59gdFoHt8K12l2EFD8MT/o/LheKrSLs1JLWJxl3G3TkoAg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:22:08.5608
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f98b511-6a6e-485f-076b-08df5ae0b63f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4382
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfXzwR6PXMvmwFU
 nPuA0LQ13nK2Y8Fijhzn84Tw0LXSVUr7LNFz6R3sYzqeNbDN80qKuSFMbZJIVov/UmwnSXNHnDu
 rm1/+jDEYatz+r06f4fCkaagI5JpRJ3bgZcn57tDQK44XjXxFgGvrUsr8krMWPj1M8TYMSBIUVR
 4BF0GMc+52VAKMSVMpNlE8wvXEbq/ZFJ9Ci/uVL96Eo2wGerkcsN8gzYUu5KnC68glACLjS9dwq
 4pfgiLOVe8E+VJ/U/+zpCrrVHbI699C9k9zsHRFhGQTPLsCTMJw6/zgNI2X3Q9cWqMyzhCyP8b9
 huaS9KU/5Qj32l2N7h4M2BkSweUCQkrZRaLAQFmJ/fSxxxPboYaUAIRiFwdjFflPJM6Zv6cludA
 U3P2Qycth7t4IrOEUsx8bm6X096CxHCsizKMHwtEftO22e3sS5b5L3SWn4/n+FYe9Tdkj0vRymc
 y5/OiwlwXNRB3KAWXOw==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b219365 cx=c_pps
 a=Ess5LnjAiV6zB+80YbJDlg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=Q4-j1AaZAAAA:8
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=BkeOBHJQt56X6XIjVc4A:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: -qF-lX2-PjX01Ie6F7cSQCp-EhjS0ZUw
X-Proofpoint-ORIG-GUID: -qF-lX2-PjX01Ie6F7cSQCp-EhjS0ZUw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfXxU4+NbYuWzZu
 XwgHKRtJ3b1QmK1c4wK6ATKSYlrpN42aCgbB73igMtdTbTOg0hSwLIdakNWe/obKU0zEFUBxMzV
 GDlvNdlOhXAttBF+qFG+jWlok6lzgkY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150077
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:22:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20638

v3 incoming.  I dropped a manual change by accident.


On 12/15/2026 1:12 PM, Ryan Eatmon via meta-ti wrote:
> A recent change in bitbake [1] introduced support for boolean variables
> and follow on patches started requiring the use of boolean True/False
> for certain settings.
> 
> [1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
> v2: Fix bug in script.
> 
>   .../recipes-ti/initramfs/ti-core-initramfs.bbappend         | 6 +++---
>   meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb  | 4 ++--
>   meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc         | 4 ++--
>   .../recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb    | 4 ++--
>   .../powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb      | 4 ++--
>   .../powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb      | 4 ++--
>   .../powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb            | 4 ++--
>   7 files changed, 15 insertions(+), 15 deletions(-)
> 
> diff --git a/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend b/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
> index 25fe775f..48264bd6 100644
> --- a/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
> +++ b/meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
> @@ -2,15 +2,15 @@
>   TI_CORE_INITRAMFS_EXTRA_INSTALL:append = "${@' initramfs-module-dmverity cryptsetup util-linux-mount' if d.getVar('DM_VERITY_IMAGE') else ''}"
>   
>   # Ensure dm-verity.env is updated also when rebuilding DM_VERITY_IMAGE
> -do_image[nostamp] = "1"
> -do_rootfs[nostamp] = "1"
> +do_image[nostamp] = True
> +do_rootfs[nostamp] = True
>   
>   IMAGE_FSTYPES = "${INITRAMFS_FSTYPES}"
>   
>   deploy_verity_hash() {
>       # The .verity.env file is created by the DM_VERITY_IMAGE build (e.g., arago-base-image).
>       # On the first pass, it won't exist yet because the initramfs is built before the rootfs
> -    # (due to INITRAMFS_IMAGE dependency). The do_rootfs[nostamp] = "1" causes this task
> +    # (due to INITRAMFS_IMAGE dependency). The do_rootfs[nostamp] = True causes this task
>       # to re-run after the rootfs is built, at which point the file will exist.
>       if [ -f ${STAGING_VERITY_DIR}/${DM_VERITY_IMAGE}.${DM_VERITY_IMAGE_TYPE}.verity.env ]; then
>           install -D -m 0644 \
> diff --git a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
> index 272b850b..68b61f03 100755
> --- a/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
> +++ b/meta-ti-bsp/recipes-bsp/cpsw9g-eth-fw/cpsw9g-eth-fw_git.bb
> @@ -35,5 +35,5 @@ INHIBIT_PACKAGE_STRIP = "1"
>   INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
>   INSANE_SKIP:${PN} += "arch"
>   
> -do_compile[noexec] = "1"
> -do_configure[noexec] = "1"
> +do_compile[noexec] = True
> +do_configure[noexec] = True
> diff --git a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
> index 474a5569..9d200dcb 100644
> --- a/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
> +++ b/meta-ti-bsp/recipes-bsp/ti-linux-fw/ti-linux-fw.inc
> @@ -52,5 +52,5 @@ INHIBIT_DEFAULT_DEPS = "1"
>   INSANE_SKIP:${PN} += "arch"
>   
>   # Firmware in Linux Firmware has no configure nor build steps
> -do_compile[noexec] = "1"
> -do_configure[noexec] = "1"
> +do_compile[noexec] = True
> +do_configure[noexec] = True
> diff --git a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
> index c7287e1f..89ef1b2f 100644
> --- a/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
> +++ b/meta-ti-bsp/recipes-bsp/zephyr-fw/zephyr-openamp-rsc-table-fw.bb
> @@ -54,8 +54,8 @@ INHIBIT_DEFAULT_DEPS = "1"
>   INSANE_SKIP:${PN} += "arch"
>   
>   # Zephyr-Firmware has no configure, compile, nor clean steps
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>   CLEANBROKEN = "1"
>   
>   inherit update-alternatives
> diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
> index f5f01633..afcefa20 100644
> --- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
> +++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_25.3.6908880.bb
> @@ -49,8 +49,8 @@ def get_file_list(package_list_var, d):
>   
>   EXTRA_OEMAKE += 'BUILD=${PVR_BUILD} TARGET_PRODUCT=${TARGET_PRODUCT} WINDOW_SYSTEM=${PVR_WS}'
>   
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>   do_install() {
>       oe_runmake 'DESTDIR=${D}' install
>       if ${@bb.utils.contains('PACKAGECONFIG', 'opengl', 'false', 'true', d)}; then
> diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
> index a3c3c08a..93fa0ffb 100644
> --- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
> +++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-img-rogue-umlibs_26.1.6967606.bb
> @@ -49,8 +49,8 @@ def get_file_list(package_list_var, d):
>   
>   EXTRA_OEMAKE += 'BUILD=${PVR_BUILD} TARGET_PRODUCT=${TARGET_PRODUCT} WINDOW_SYSTEM=${PVR_WS}'
>   
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>   do_install() {
>       oe_runmake 'DESTDIR=${D}' install
>       if ${@bb.utils.contains('PACKAGECONFIG', 'opengl', 'false', 'true', d)}; then
> diff --git a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> index cf17e10b..2ed14b0d 100644
> --- a/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> +++ b/meta-ti-bsp/recipes-graphics/powervr-umlibs/ti-sgx-ddk-um_1.17.4948957.bb
> @@ -44,8 +44,8 @@ RDEPENDS:${PN} += "libdrm ti-sgx-ddk-km"
>   
>   EXTRA_OEMAKE += "DESTDIR=${D} TARGET_PRODUCT=${TARGET_PRODUCT} ${PACKAGECONFIG_CONFARGS}"
>   
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>   do_install() {
>       oe_runmake install
>   }
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#20634): https://lists.yoctoproject.org/g/meta-ti/message/20634
> Mute This Topic: https://lists.yoctoproject.org/mt/122780100/6551054
> Group Owner: meta-ti+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/meta-ti/unsub [reatmon@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

