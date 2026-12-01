Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14963.1796141686340476572
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:14:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=j0aZnswE;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=KoB7gdYT;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6c73281931;
	Tue, 1 Dec 2026 10:14:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=j0aZnswEZmaY/JQCH+/+NznJJx/C/GW+b/6Yvl2WckevWssAcCnYtmZ/r
	x9NiqEhHqSl6RgaUazV4ZMjSUIN4Vccve5oCbrSxMwce9umuQr5YAJs7dHqh1bv1
	/1DkI4DHt8EdSrWF9uKCYzpxyT5twCAWdMPuq+07hfqKPorGX2z5x8CgvEL7xagL
	vW3DKyTAkY+0KmplCgv+WzeEHHsouhROE+FX6jSYx06qXJ6MjI/f1YLeGKU3em8P
	mqE4rZN2qZ8YKkORfnkCR4Z1PoXFerpQYYys+2exYRQDRz4sS6FKvl8Z7L5EM+Ni
	GJWhrbdZeO/cEbqdnvtTUK6DrFB1g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36bqwq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:14:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NhuxtXHOLiWoTgTH2cEHQeey6277e2HjRzI62C2fdcM4g2cibArfd0DO/M7ZltJci0UGJ5u1wSgT+eAst1/Mc4ipspYwm9ImFaM+lXXxzsqZvQmS/EG3QmmGy4KmdZyNQxPMKZIILpk0icRMznw7vkPJTJwdL8McWKD/Tcwkp/QU5sog65745+Sei2CbWmizKL4yrP8LQPbZUtbAYWgwHPS9NGg44Me+IlmWhi7S12bGdjuBxzpr2COQO/m8omAeaWc4S1uZlJtDkE3gVD0o3eTVUd2gjCpFWWN3uMAnzwVPSCyh7uQb+xrNMzsHLv+N34rq/Dn8laNOKHBnH8gu3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=oVCqihkx3Hxmag7lOpEkl/aFLJwGLsUFEM3KyS9EVG+htNMV0KXxGVlPRJOr68/K3ZPO209FBSPGWzjRpRbiTP6SYiVAR1jJy+XWyFHAaIT89GVyKtsstG3kI3TdkOxCTxixQK7znM+eXFLz3GC30KmBo/9MJQW3M3NDIkuGoz7/wIEEhrRhUHGl8e/atfoKqI8rwJqpzDX0SYOub4Y1hzVXhTBRiiSwNjprSgKQ3eCaU62hALLvmpj2Ji6Lo1ySppsGhNgk9oLy7hV4qQG7xCyuzGmF8Ziu1f4Ahku4QmR8soOjlZjTvyWfRkJEfSSRlF4tKL5Zdzzir6raXtfPyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=KoB7gdYTDkNgEJMFsje6waHyRbGkGxntFTxdfe5FZx/m82PNEWiRM7r5tf0rRb4ELFZN7kDIUBD8I9TY0bEF8btW72xKe2hsvrNqkaSlVbcFmVgLltJUtAxH48qZsk40c+hQOQpjczfhbFnPIkZmJhE/fUOzrKeNrHJYTEhYf90=
Received: from MN0PR04CA0014.namprd04.prod.outlook.com (2603:10b6:208:52d::20)
 by LV8PR10MB7870.namprd10.prod.outlook.com (2603:10b6:408:1e8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:14:34 +0000
Received: from MN7PEPF0000014A.namprd04.prod.outlook.com
 (2603:10b6:208:52d:cafe::84) by MN0PR04CA0014.outlook.office365.com
 (2603:10b6:208:52d::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:14:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MN7PEPF0000014A.mail.protection.outlook.com (10.167.254.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:14:32 +0000
Received: from DFLE212.ent.ti.com (10.64.6.70) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:40 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:13:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:13:39 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GDdhU3738013;
	Tue, 1 Dec 2026 10:13:39 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQU7-0000000HTxM-328r;
	Tue, 01 Dec 2026 10:13:39 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][wrynose][PATCH v2 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 10:13:38 -0600
Message-ID: <20261201161339.4166714-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161339.4166714-1-reatmon@ti.com>
References: <20261201161339.4166714-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014A:EE_|LV8PR10MB7870:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e8041bb-24a9-4556-8f3d-08df4fc62f3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1D7oyKb3HYySt+hcoEtMdC4qU8NL2BqF3rL6UWExXjgWiXQS90sBr22wLT8NWwNXGkkNGOcp5Lh/xBJhjG+yP11ErBw9EvhY1XN0jqWE/yjxZ6EyM8H7kvDA+/b21VMqzs/BLVSHyZSbq1WWLTSYG0Xn7dCEQQUmufEBxa3U3DK6tHXAEmZ9l6kN58qcM8ZS2lqPw9ZjqWfTe+P4u8ob3rDcAU41Gtgz716rVlOug5LSDsE0WJK8mjDOmFSbTF6AYcEhhn6PaeXrGMR+uQF7OfwYhk882QPKVu14rfIGtW5ezzTnRGjWd5ELAb+86AaxwrpKUWrD2WBVf+h1vesNn54J7c+zPnccVB+A0dmqd3M8hJ+xo0Iofamt6NdW0rjpiJrZqdxHFlfO9/Ns6zF9a1f2dSfJsWiJKy4RXxIy9UEBaQHUCNBqm9y0FfuEaC+cgz0j96IPoDHHoh/NsbLAaIrBCtw66fFPU3/PzPuvQs5KIMIOs7phjSm9hwLsToZ9xhOs0hp6JrDOa2dyhmppzKIzxCUU1dcGQwuwEGadDR7iJycCmItvKkA/Zxl1aEocq46Um8IXSWqF6A8t+6qOMyZQeL9UY2zISiAx7Q0GeBO1WwXmMJBDCJIQT3yLgYOlLOCoM1TZbMSeEzFIUASwLHMLxsP8ljN2QnPnyW1c3JwVLjmeGx604P8YwjoTN/VeMo/dunr/OJdy+ITazA9KHg==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zA5wgnKn2LPz/VM1lq8ugA84dWBbrXx0KZo4tB4N2Z9W+vURUv4dbNBzoQMxEvJxC3aY1wuYTArLPl2Ls2CWtOzy//gz2KcV6eleU3wd1uZER09PZY/Sw5L6n6tNRVph+JVgPtm1NLryizYyNjVqOh1ziNnib95lN1tDr6ipCW/NOYH9HpQXdKEMSnK7fWFLMw2jA5kKgsanJA3CBrly6Wquqy0w91zcprrNZfRX+GrM/fEqR15UR8oOqy0gKIb0ydxrg/JRdKIvEn2LVC2uuAG2gajZGkgkXmBQmBTsEwoLEpJ+16nWNy/Zt3wysOBKX+Kyfylz9gZFKGEa/k8fLIulmk/LnOdBjEgsjf6Ez3veWWmslaS3wgr7Q/vwFYI23Az1L+9coFDLL2UbiusG14+grxG8kzHNpwMJl1XJyOZmhGbgCEhaGVU1bC19RbaB
X-Exchange-RoutingPolicyChecked: ITl3OEiz0ZfHYZpGBQ5r7T69oQzTFyCUMQRD81I0sLc6rryZLlHTTJ6RDgQTU7xmWf78OdtYT+6m0WCSbvPpMy7imC8tPpeSRBqArmHpbl+xf9RDXIglo/r1+Bz3yckDM6KMuElr7nsm7JQ0sa2wb4J0i9UFDb5zNPEG4PkchEFk8UpIKggLqa0lPXmr+b1XiEwGzxoa/23cY6kwSwyvHpWJ7oBIuGxQHINTlYc9a1B55quI3vlLO5emIJ0dat/Ds4reTWWy+EolBqxk5HAsVzh+JSGZKCOv3z4gowUxJeyv5PDwao3KdgBvEdBOPT2gXwXOLUMhDuVnFlLT08Bc+g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:14:32.3600
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e8041bb-24a9-4556-8f3d-08df4fc62f3f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7870
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXxvH4xbvhzQbL
 3jNhX5ktHFUbFOmuq9Fr5wFRGDuUDsExdosgvDmBiIdqoW5q3qZAAmYxlMU6ig/fUvMmqT0sAt7
 S4zhqhjGup6fSb8iOjJ0jX0PPdFZpsWXahWyM+v2nyFkUFESwYVnoDusmmM6rIfmU4AzTZOnaBq
 tI6Kl2tCoA6S9siwbDqosVB5urYjfdvvrFusna6sRUTgQfnkBjmO9eh5KY5QLLD07Bza2OealD7
 0icjZs3YMFTql0RFi92tL3RFpoWvtTlqmdmBhKzxSW7UcZMTi1zU4rLENk7KHlqHL8NGeOAnOWo
 2xhmSReB7+WToo9E3EIO79xy5hyK5qwlZQzIIJiYpzERaHc1PJnI0qQcZANhm/hBVB1I8+jrR5y
 OJ3UeuNbC5w+gN4B8dl+mY0k8XmZk9blVxOKqms5MXYS1DJuyYyTmfUN3joa6nvxZDWHiX7hrrd
 qAMdZdBUzmcPDW5HxIg==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0ef274 cx=c_pps
 a=n8wvYzHE7/phCzIUoQmMUw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXxfCvd3+kShGl
 uCsQt83AIiub/hjJkKBCT0I9AqEsY3a0VjbdLGxEAJk0ub2vHIR6M6Vb6+pJZygxnGlqcZ3CZp3
 nf6wftuYKgBf//57Z8SzhLT1/fAMlxE=
X-Proofpoint-ORIG-GUID: xYcpvWKtVTdngggEOr79HejmHaL5gVEY
X-Proofpoint-GUID: xYcpvWKtVTdngggEOr79HejmHaL5gVEY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010064
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:14:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20586
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release, this version is not the default yet.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 .../recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb      | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb

diff --git a/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
new file mode 100644
index 00000000..9b7d2eb6
--- /dev/null
+++ b/meta-ti-bsp/recipes-bsp/u-boot/u-boot-ti-staging_2027.01.bb
@@ -0,0 +1,9 @@
+require u-boot-ti.inc
+
+DEFAULT_PREFERENCE = "-1"
+
+PR = "r0"
+
+BRANCH = "ti-u-boot-2027.01"
+
+SRCREV_uboot = "ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6"
-- 
2.43.0

