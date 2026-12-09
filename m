Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13556.1796832859187228984
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 08:14:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=CMuSog5Q;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=eFaRwrSh;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fo0UE785212;
	Wed, 9 Dec 2026 10:14:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=DYmOpXcQv6Hxg
	hxTgXns4cWWI7HyIHOABHs7aX6I6g4=; b=CMuSog5QMsPKD4qRGnTOO46wwIQpA
	7kdxTBqrKxCNOgi7KJY1wJRZQ1TWJOJCKi6yGLlKiTHccwCFl/ULUgXNK5iV9fIn
	SZw49mehZxvktjwRiPGgHLUo3u8cXj3Q86QB8lpfSjCwKzjESNYiV9kiTebjY1Tj
	Fdc54k/SjrgDwtz/YZ90EIF+SDxhx3yanZ6P9sAAgQab6V6QWJw4fWe/ZXFgcwT7
	KQBB1aVREtlfB5aC0qK5salpbElZ+0BODJZWjxEtj8tYfdCXG8zaylQHmoGvQetb
	SqU7O8Msu90Cfs0Q9zgRNni3r8hVkfZDHp0HAMcyRvqs+AW//lw+s7tlg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010004.outbound.protection.outlook.com [52.101.85.4])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jetd24y1j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V2BqHxI/O3HEsq2rZm+e92N85P/ROs5DF4RFS9R4Vc7WV0jzHQJIBTlyJdZ9adz+hDbaMb/ieh3PdTSTXIuWMZHCmjdpfLyIIFCevzSSNiWqrwNtR2gFw7Ro3IKYF4YBsP3JONrfaPyi/XxfjLRQA55oNLz8rwQXlSufwlgDsK8xpdFY6vjdrBCCrpOE9ENuFs9W00fljBiQabZSzJOAFh+bSt+rgfMLupKWNRSyBfcrwflW9dNd8RdwHED2cYM+2UYh/43lvgkUw+ZX3IzyeP9GMespY0T64NSE9v08UdcoplWbKG/k38hNgOQbTa8YZ6usI26CtO+em9Jd/7qAEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DYmOpXcQv6HxghxTgXns4cWWI7HyIHOABHs7aX6I6g4=;
 b=RDbolfefZwCONtcTqGNSrKNDc6Izh47oZg4Rqwqd9SAKN0tXD0Cz/3Fycf5LAG/UJ0mw+LwlRtkNb9auQQZma5fbjQS1J70vbtqSjJWEUDYUwjDdo4FbwpNs+Xl2oGz8JW8vdBgEPNrGwE7PUMfWJ0SYlBrsZ6jZS8QCoiMlnDLgzNhU0fOPXPj8WnSmos0j6cceXHd4XUu9wdKawqfRYHs9hLDAYwRKSIqa2EI97XWYNItkBE28wVptl74fE4XRmiFh375TUujgyEJO1/kFUsx7fta3ZjyjvRJjvoEZ+Gf2DrFnPJzrS9ELsmM7g4z5FFzlXQEA2HSLTrb5Klvesg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DYmOpXcQv6HxghxTgXns4cWWI7HyIHOABHs7aX6I6g4=;
 b=eFaRwrShqMywcsX7kjlGmYfYPKMh+1Q0nPvdeVkbPzmyg7AkRcMmr/PtUFVwKABAk0HU0j0w9SwtkqfEVkkvLzYyzG2Jls5daIvJggFXkbpisOxe4D8KhjGvOL9reKoyBFNxX+fWf7Gfh57K0jlsbmwk0jI3TA1Rui8NfVPnGaA=
Received: from DS7PR06CA0003.namprd06.prod.outlook.com (2603:10b6:8:2a::27) by
 DS0PR10MB997674.namprd10.prod.outlook.com (2603:10b6:8:311::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 16:14:15 +0000
Received: from DM3PEPF000265AF.namprd02.prod.outlook.com
 (2603:10b6:8:2a:cafe::2f) by DS7PR06CA0003.outlook.office365.com
 (2603:10b6:8:2a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DM3PEPF000265AF.mail.protection.outlook.com (10.167.23.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:14:13 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 10:13:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 10:13:13 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9GDDLs2645628;
	Wed, 9 Dec 2026 10:13:13 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbKI5-0000000B00w-1xxY;
	Wed, 09 Dec 2026 10:13:13 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v4 1/5] linux-ti-staging: Add initial 7.3 support
Date: Wed, 9 Dec 2026 10:13:09 -0600
Message-ID: <20261209161313.2621647-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AF:EE_|DS0PR10MB997674:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d1e968f-5ec6-43fd-89a7-08df560f7738
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261102123227099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|18002099003|56012099006;
X-Microsoft-Antispam-Message-Info: FfkZNFCjVqVAGk9C0MbidO9EKYCX73hZFcsWxakFyezNOdACW9iutJL6jJgdCLwqAiQdGhdZDLENUooi3muyV/QfRaNZtYB3rBmajuyg+/gcZHp0g45XO4fpOKHGJGfiU+RM78fN9Y2rUCvlIzj797d6J1ZHF9gCUi+Z3PBR5yj1lS6kpZDXBIq7PjhiepPBYksQdlotzmD0Z9NJPqRmEDmcfQ6C+LExl9lY3ZnPo9UQ5bFHlGT2V7ytQexTWNEPaE0DEUGBk+GHiU9RoJGwuRS1IzDnPfhZD0u8hvtcvw0P/H0JuD5GJKfdFO97UR7+ydt0cZWupTyCSjYTfttbCFbEFO+9uhGfd0aNRUkeR8iC4z29sczz4Q7L/4CWXrJJtHRazbGIyQjXOKTdw+FT9UL0xIukV8yLWNA3TL3uKcEyvKkMQlXl1HtdXQCKeNGi2GOakOOi5zUkG/RiXfsD3WkahddiGBRP5IT2ZhMEePIDwz13TayuvPHH0EMNjjpgOabGl1INMF5fKSYjKoViAZkA40NNHijyPo7LLDViUDely+J6nDD9KeQW/dlRGTihvlsm8es3nCWAsebOyJS+l5dlGyut3rNJMEDEL+rnZs5kbeUwchQNcGGLWMEwHSaT5zPC8sibkAUm7lS9Kh9XrymWR20gjHpwfkYp388cVnYQC9zHX8ZYevOHguyxoEPG
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:sr;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261102123227099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(18002099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ff+EuQYpuUwek3rroWWHjdJf215FMTBfM9tOW6MAmnqvnry4C8j1Lrxuy2OogMefHRWwLWR9z27mtbS7DRKEOS90LKZIdHhpOCst3bqAeQgKjldZJTHVcPuT3cHEEX0CBnlirLOx/GbnaLVMFwHhrcwACdFY/T5ekBV7zif+KSFm+zBFpiXAAC9YBfzk8z3OQYfrvLS8VvFwEOWw0miXdVwGoxZEYQ+9r8u1VXlW3WEPZgEDhL0PqHCIDnrefy278I860Z6lnzswhMhkfDxShW5J7KgVba9wExarr/ijOL7vkR58RNK4Orx8X9pWTqF4dQhyWHHNnnp8mDj4fdpAkuLvp/hRh8mToz+Iop4lV+waoKVC9vRNey0UvPuoGJ15clZPi5OZHfmElyaMVq+vE1Y8F4GoE/pI/8o/KotN7Eccq//Dn3LQfL6RXF2ZJFm3
X-Exchange-RoutingPolicyChecked: FjDEAouzL+RKAJCxDKrSvZBqqeHIapTd9FwzhNyIOihVkuyGG3zS6NJzT1KP7ODdecbXEG9xShDt9crNE/f2z+6a6Af8Niw6qd9Mm2wqI+Ef4srgNMqpNS8laT5FhG+yMCF6iNTji3X+DAzLgYNYeOcV+9Ft9ZDIhiaN40+Y+Wq/qNGpKFZ/oGpBGQ66fKTdsfrCc3WbCiBjfcIn7qiWHvXxvThCt1d5UQNYZeJlKr5j1uDtIWCPlUHUfI1/SLIqX+FHMVcIaDLaw9eaH07/9VeINAu9ruIW5jTzfnlEFKUSe0E2yLm33CrkQThPYdmbiNyNatE4wvtzhLfHGg4guw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:14:13.3709
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d1e968f-5ec6-43fd-89a7-08df560f7738
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265AF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997674
X-Authority-Analysis: v=2.4 cv=TtRzFzXh c=1 sm=1 tr=0 ts=6b197e59 cx=c_pps
 a=GX94MXth5n4ySrE0IhOemQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=DGLvavrkCpSNKidogjIA:9
X-Proofpoint-ORIG-GUID: yphOT8OoctQzpN0ZHX7LknZTFvsVDkqD
X-Proofpoint-GUID: yphOT8OoctQzpN0ZHX7LknZTFvsVDkqD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXzqfqEAs4ossv
 hlHMx8ehoCyPDSobWEkgELU8tEFgDyMdNkIV6N6dPbn+WZ+uj+9rCqc+v/eS1IeisM/HsIz7ZNJ
 EJ5IEwt4uYOkz87y7ZfzN9x6h/SScoUq6k0bucoLeEp2Mr0uuUsUAYkmV8G3t6nxLttYTFfyijq
 3G3+dLTQ1cRY3a2iC9kA9QjwlOPgEj1qkU+HT4mpiCMgGlmDMVCFbfvdRmkAJ7DKZaXtc77y1Sc
 OfIZYbsYBAxt+Ssh6uShx/gbetBPZFGvvUbwabdcd8MQcGv8DQlTNE9cHNxgOt+oQXvfkPCNbgD
 mgT0/zzo1KkMj86rBckCe5NeEjzztN3oy5qoMeLHu/vtQqM+kiKivKVA+q7eTgMhuq/PwJ9IZ2f
 TZOpMpvJmfR2m6jyJ59cdDZEpeH+0PUqaCRXVi/PCbDKYsXIR5Pg4L/vEiM5dSf/U3iiOcCp1fa
 yZgAVDiACArTjyrAIHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX+iTDVCMoAlk7
 zQx2dHL5w0QY3d9yIIgGxeXuMyLp/d0rSae9FN7ZdqI+0q9wz1cGXhGA9ssV44v4VTYc/O23FmE
 YZHoUbmgvUbKQfo/lOsjIcXHbjTLVVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 09 Dec 2026 16:14:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20616
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v3: Add mising rt recipe and remove patch that does not apply.
v2: Add mising defconfig files.

 .../defconfig                                          |  0
 .../k3/defconfig                                       |  0
 .../luks-ftpm.cfg                                      |  0
 .../omapl138/defconfig                                 |  0
 .../ti33x}/defconfig                                   |  0
 .../ti43x}/defconfig                                   |  0
 .../defconfig                                          |  0
 .../k3/defconfig                                       |  0
 .../omapl138/defconfig                                 |  0
 .../ti33x}/defconfig                                   |  0
 .../ti43x}/defconfig                                   |  0
 ...ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} | 10 ++--------
 ...inux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} |  9 ++++-----
 13 files changed, 6 insertions(+), 13 deletions(-)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/k3/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.18 => linux-ti-staging-7.3}/luks-ftpm.cfg (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3}/omapl138/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3/ti33x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-6.12 => linux-ti-staging-7.3/ti43x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/k3/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3}/omapl138/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3/ti33x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt-6.12 => linux-ti-staging-rt-7.3/ti43x}/defconfig (100%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging-rt_6.6.bb => linux-ti-staging-rt_7.3.bb} (55%)
 copy meta-ti-bsp/recipes-kernel/linux/{linux-ti-staging_6.18.bb => linux-ti-staging_7.3.bb} (86%)

diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/k3/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/k3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/k3/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/k3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.18/luks-ftpm.cfg b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/luks-ftpm.cfg
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.18/luks-ftpm.cfg
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/luks-ftpm.cfg
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/omapl138/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/omapl138/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/omapl138/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/omapl138/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti33x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti33x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti43x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-7.3/ti43x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/k3/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/k3/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/k3/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/k3/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/omapl138/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/omapl138/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/omapl138/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/omapl138/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti33x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti33x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti43x/defconfig
similarity index 100%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-6.12/defconfig
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt-7.3/ti43x/defconfig
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
similarity index 55%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
index e817b530..e5c3ed7a 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_6.6.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging-rt_7.3.bb
@@ -1,15 +1,9 @@
-require linux-ti-staging_6.6.bb
+require linux-ti-staging_7.3.bb
 
 KERNEL_LOCALVERSION:append = "-rt"
 
 # Look in the generic major.minor directory for files
 # This will have priority over generic non-rt path
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.6:"
-
-BRANCH = "ti-rt-linux-6.6.y"
-
-SRCREV = "c79d7ef3a56ff61dd83d5527520b419a4f0e32e2"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 include ${@ 'recipes-kernel/linux/ti-extras-rt.inc' if d.getVar('TI_EXTRAS') else ''}
-
-PV = "6.6.58+git"
diff --git a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
similarity index 86%
copy from meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
copy to meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
index 3597110c..87a937e0 100644
--- a/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_6.18.bb
+++ b/meta-ti-bsp/recipes-kernel/linux/linux-ti-staging_7.3.bb
@@ -13,20 +13,19 @@ include ${@ 'recipes-kernel/linux/ti-extras.inc' if d.getVar('TI_EXTRAS') else '
 DEPENDS += "gmp-native libmpc-native"
 
 # Look in the generic major.minor directory for files
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.18:"
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-7.3:"
 
 KERNEL_EXTRA_ARGS += "LOADADDR=${UBOOT_ENTRYPOINT} \
 		      ${EXTRA_DTC_ARGS}"
 
 S = "${UNPACKDIR}/${BB_GIT_DEFAULT_DESTSUFFIX}"
 
-BRANCH ?= "ti-linux-6.18.y"
+BRANCH ?= "ti-linux-7.3.y"
 
-SRCREV ?= "63ef7e2f5df9b37eb96b346335c01a11d90f7b7d"
-PV = "6.18.63+git"
+SRCREV ?= "fa4ed13d547a975e744e82ab210ac8c3729e77bc"
+PV = "7.3.5+git"
 
 KERNEL_REPRODUCIBILITY_PATCHES = " \
-    file://0001-perf-python-Fix-compile-for-32bit-platforms.patch \
     file://0001-arm-Remove-build-path-from-generated-mach-types.h.patch \
 "
 
-- 
2.43.0

