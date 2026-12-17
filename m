Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11090.1797470472852528979
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:21:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=U7EGR8N5;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=IPjCj/hN;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtBNb3630210;
	Wed, 16 Dec 2026 19:21:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ibdB560EkbZhT
	ZM/jX5O7soHoKbEFAzm5SDToSnhEfI=; b=U7EGR8N59Gj7Ew92yLu5+ulpL+ZzW
	RjRUtSUrfmVkmk5p1b4qakdlvWBTVZcP5gS8456dLM5s0U7+6Ys2xP1kar4SVm+q
	Zg0WEWdy1jmPTQwTzCqb7sIHkpSuodiXusiilN4c81UaAeP4K2vt+TtsJty5nXrW
	TSuEBlCza/Bd1Mw4ceZSjOzd/9IGqb//53C4AjidwdMDz0VSEuqirIbREFhSfyaL
	TskEB+2gnSQuQVPIlLf5AWgu2neZzcrbezejaAmpxhG9E2kZ0sAweGx64Z04tYY4
	abxQ3lurgUELrFcfc5aG6so592zEUgO2ZAsYTfv0IPEllRsrbB07zerQA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3fj40-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:21:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nzbl7j3FjsNEhiQWXtit2inUCjBQwfrpWtVXcqSDc2BFtYmaTK0seFtnwuF9AOnEFG1Xf0XY8yY347QvUzBnP/wlkz+FvXvPRlYRvdWCyeFr9O+Tt35fPrwJOmTqcACzmb+btgm9IEysIQNVBIjcCsENY+Htj1C/wrhNq9rGTnEWMJgzNWv42dU6NTSikGC/xO7xKy2XEJzJ9urtlQ3QwrUHBpoWJZa8U9s0SSPbjNrd223Gh5L0Oo6tz3WLn0wWBAl1enznRPVfcFuzYoysqSOqDlEM+VrzW707bk6nmRGmqS7ftIIXVNNEojunmP8ozaehfLVbsvAQ+GzpuLktgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ibdB560EkbZhTZM/jX5O7soHoKbEFAzm5SDToSnhEfI=;
 b=EnsOvjHSuK6Ft9buCD9w2aBBo7bbq4fzbL11JBppR4VVwgagcdYfzSeLj+NYCaMrpQRopO4k2En/9JMFT3xh+4BuH2ScrjMxHrGqrCfZ1gWIgkheEaQX4nb86ygUB6h16DBFp2or1wsw4O4N/hsnxGBoYzb3UGuTFz+R2TAZC/n0HoKH77HsWNYKvUNOeizsstMO/oDFsQ+Vs8+h+uBPLeETQTOmrovfhqe/UU9YcGtezbKt2ueyebMErm04+5HJeMFqqweL6fDzbZWcENjrvj8gBVEZu8G15NkPU8DuV34c1iUqi5+vlARmfoFxZyquxwSI44zCEfe1PqPsafyr5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ibdB560EkbZhTZM/jX5O7soHoKbEFAzm5SDToSnhEfI=;
 b=IPjCj/hNnSJWMPUmGRTG6uTWl4AKAxmwkvC5z8nQjMvLDq7a6EuntZo357r29syK5id06mMNqvezZBN437c+zPGwoXDS8ROcxpkDd/rSIUToddbe+IhjXOR6pcxp7vR2vryTj9cj3b13CrINNE1hd5A0p6KU0AP/higeWHPSBHo=
Received: from MN2PR11CA0009.namprd11.prod.outlook.com (2603:10b6:208:23b::14)
 by SA1PR10MB7661.namprd10.prod.outlook.com (2603:10b6:806:386::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 01:21:07 +0000
Received: from IA0PEPF00000044.namprd04.prod.outlook.com
 (2603:10b6:208:23b:cafe::4b) by MN2PR11CA0009.outlook.office365.com
 (2603:10b6:208:23b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:21:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF00000044.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:21:06 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:20:19 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:20:19 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:20:19 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1KJK11363081;
	Wed, 16 Dec 2026 19:20:19 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xe0AM-00000008Zzp-3r62;
	Wed, 16 Dec 2026 19:20:18 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] check_yocto_rules: Update rules for meta-tpm
Date: Wed, 16 Dec 2026 19:20:18 -0600
Message-ID: <20261217012018.2044986-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000044:EE_|SA1PR10MB7661:EE_
X-MS-Office365-Filtering-Correlation-Id: ed598c2c-d3a5-4670-0213-08df5bdc062c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|56012099006|18002099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: JWIaC46PlOZOSqWEfrbMZimTgDl59dD75uzYeXeN1ztG8hsy7D7chPcygRFhFhyM27ROx2fKESq5T62CxjrM41Kn7cTVd/qJQ9ZTHN0lb96bLu8f4G/haPKo/fsARjyG9VTp6c7JFCO1Ya814hG5V2CauvSYrFk8QaCY45CEpcBp2aVPPeKdXB3noxXdWZ0p8s1+T+BUQ6/ooY/CRD5xPzO9aY1gqicTTAM6hPNDYEK1Btj8JE1PZWzyeNIEpZWujYHHyg1lPoQuqFUziCqqNF3eqYRk0mcm4T51TNPtpmpz3UQHzzu48MPDcrwGq+wIUgb1kXmhqd2Z0dWWcV8OE+quup7Vy4A+rz4nDPNTL3DBWOOT7dOSXi1ImhoDFbATEj5HD9IhLnVBsFGX/uEtYyOgMJSgXoqdrMs7lPHi4oIMlYfbGdOjGTjXBzHqdbzd9b+4EvkZDtNvr3Z+BCgtnPCP65PVN1282Kqocerrof/eo83svycX4fHjCKld3jedyEb88/5e/kWc1OUklXEXz88z0BaY78Io06veBGmH7BD2hrxszCzjqgx4UUdxO6xqwyNuH6ajELSHzYaofmMG8/G2zTnt6iVxLQmmFid7+W2pyVFqhq09E/QCob+zz1R8Rg7AJE67bRJyB6TXMhiKGTA21FMyYsSlXzjZQ5ZWPIcWWIjaccO5ezKHiuGMc6TF9Dj9BnkCU9/81jmc0jll5A==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(56012099006)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cUs61BhX8iOZzRH5QlzFdMeKUO7HWET3J1rBbzdShV91dxmuiWPfzSrYN2vb8w/5aBKSKyUCj5gvCT1nfjYOqTAStKaTOY1T/tsxE1ZfqG3Kx6gQWUOVx/R/PKeOaG/jJiDG47QwZmBdQZ+HSoMP+UhDY9ZxJGPfZy8w/Q1+jnGHOVDVqXa6eo++fPD8HycWr+6Q/RzZzyj7v3hAwPxf/t14UsasPu+nSy+uOPMaIR2frqSVIamg8sOBSo6dvfYMxv47baAulpRyOpD7KZLqgOkr8DKl+W8SEPbSLfnN1ym2ofuHIDS8oxtBjxvv6TFL4kRT4qf8PLbptvCPo3Yhxqr5DOeCFicYP7G10UibAAgcf66k78kmFVXIlKmnzWGLjcpXpiTnrdOjt2dGDFwzHp61v+cutK6q2VNE4qaH0e7ZHC0MdlgbWM1hTBuPP3tl
X-Exchange-RoutingPolicyChecked: EpMlHR9vKxWn5FNSe9Aj2oNgxseI14WjIW6OgFCEyPsPeAiQRLASca8uYlWYykd7oYPSEpPnfBhc+R2G7rGxQnQfuJVtTCi1YjaKSwbXLk1wVOtFn3oybsewhe3RUMRUyQ+vMbZOT3hn8IE69z/Yi0NbTGS/OG4pAVhkl4k2lrBPyZQV8fpAk48FhufaM5E1Ynpwy9STSuqhw+Y/106eZ8vtOe+tA6Hz/Rqf7ux4zUs//XglAnmtS5TeK3bTZMKn0muBZEHiMzKZDoe75nSoZG7r3M3JqSPqzxi7O3IhVJhiNvSQG7BDP0p62SVXi1fEQmuOjF5Aonar89wFd1Xmxg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:21:06.3178
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed598c2c-d3a5-4670-0213-08df5bdc062c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000044.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7661
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNSBTYWx0ZWRfX+gSzf0yTCAh3
 1j2A4lFeky7nI1b9AiJT0sPvPlR01Oo+vHGjpZO1H1rcv4xKVEuILzMoeSrWP5btO4c6ybAJr6h
 Y+ZPvDoZ1zppWhLb7D9n0iR64TiCN9IfLsP2IuO4B5zTVjuXBVLPlY43m9gmlDoQ20GuVAPJ9tn
 AJhl5RH2zduRPUdLD+kso/KXqnB2TdwFFvhkZ9/1jB+hTEAsY+1AqXD0qu00iX6egRxzRUBWliL
 q366HokNkqEz/MY7thkqE3nCLtJo7wZFMbXflFis7r7FFOrCmIMM6CR29Zad5BGF47paqwyJOPR
 ho6pE9CveZk9YaFIAxDq81cD92bVlkOydXxhVOmAImSihjym4rt8E06ymIt9K/kTKpZkHjxHPMM
 qtdKbNA6lDIxu0L61QgB8SPhvL8On7Ve1GaUIMLNUKjtZGQ2OsPUG6nZLH3PEB7VRyMXtZPBhTn
 NSx56cPg/q2jhZr0oZg==
X-Proofpoint-ORIG-GUID: _3ZNrOR0LkdiCQE42-IeppJSxckWYV0J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNSBTYWx0ZWRfXz//8nMRAc3qi
 zmg6u6yBer3Hf78AhWAPvgWKeME7yByrgD6W/2D1/pdxC64z9JkcPn1zjbZtrZVDACVPYVpgIBa
 IUGzbEy6fx75ZWZMDcmGf93EYYNQeeM=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b233907 cx=c_pps
 a=jA10WLhXiBAWrDGJQFCh7w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=lJjCnQ7HVabkAjdTUB0A:9
X-Proofpoint-GUID: _3ZNrOR0LkdiCQE42-IeppJSxckWYV0J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170005
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:21:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20649
Content-Type: text/plain; charset="utf-8"

The recetn patch [1] named the meta-tpm layer with their final choice of
name.  We just need to adapt to this final name.

[1] https://git.ti.com/cgit/arago-project/meta-ti/commit/?id=ece51e7217fa65c564188d79a59a57ab8108e4d5

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 check_yocto_rules.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index e110cf72..d5500f69 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -28,8 +28,8 @@
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend",
             "meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
-            "meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend",
+            "meta-ti-bsp/dynamic-recipes/meta-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend",
             "meta-ti-test/dynamic-recipes/meta-qt6/recipes-core/packagegroups/ti-test.bbappend",
             "meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flutter/flutter-wayland-client_%.bbappend",
             "meta-ti-test/dynamic-recipes/meta-flutter/recipes-graphics/flutter/flutter-samples-material-3-demo_%.bbappend",
-- 
2.43.0

