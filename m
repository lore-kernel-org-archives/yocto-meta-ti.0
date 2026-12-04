Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3395.1796349124786219563
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 17:52:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=iYNKL3FK;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=goRstClU;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40jb903537437;
	Thu, 3 Dec 2026 19:52:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=O3vP7j/4iAiQiIAq+UF9+EYz/BwFdA2vbjh/jkuQ5
	VQ=; b=iYNKL3FKLkrrMTqZI+PqVe03GSlCxFwemfyfEJjUAHzW1mSGcwK5LxzVi
	XJSRA9BRA/7onw3pFPyBFfqmngi6q9eJ0bhx5idtlcRCn93Ivf75TfqFOxGfotgw
	fnwxjMLyO3rVeCgkeGd5FIDAErJbQpCSe1IFntgp9ZH8rkBrgWepEALJDScOTuu3
	+BosBxRITyomKCk4AD0+o6fA5VaQtsUcb7ekWcRczV/ZDO/NIKzf8pA6/9mWKwnI
	XRbWd7myvDVjTvV72ueNxR6AyU3iyXFEtR5Q/2NEP3o6ciiAmtOa9Z1TAQNa70mf
	sVsl/pR9xFmyC2MGMxY3zWk154Bxw==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010020.outbound.protection.outlook.com [52.101.193.20])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbg44ryte-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 19:52:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNnzyC8nMJCoX0fyVJ5md5U6WcohJJQriiBibtjY2uxXH5DdwniHqfAB98sHiUZYBQJ0vQtGGCXc9eGpJwdKbcwyWDJyuW+IwZQyOLc2/ZI9qssvINDN6Nd8Lt7qJS7K9rZ0w7BI5coXrcW/h75vQZQbxJkYzXCmZTExODFxd2aqVkTUX7kZmsr/iUVBEFJnCeDF95RvcZkBup75y33YEUH43baZdtJJy94ppA9DV7XWEszqHP7MG9pSKeOidnqsxbBkOvtvRKycwuNX5ms0SNJFJHjHYhq7aBkzzR5VuKPZUluzmvbHYT0EoZjZvZAAHWay8yk6VJ8lP7rKBTiFjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3vP7j/4iAiQiIAq+UF9+EYz/BwFdA2vbjh/jkuQ5VQ=;
 b=t8q623PV1i92NHjCGm9BTR42FcZz9HH5ZbiCXYrHFGVKlBO+SxdKArTBDv5pPk/CGURA21+jkPle2WTFpa1cjylYX3WRhC8wA1EzLgQO/keB5hKtf2yiO4NiSB6qhiuukw7poLwPSf21YRnh8mqnrAODZi2vwbMeCmm277gpQU0397/YkM6t9YhS6tSMioNdw5DSgpp5FHopVbC/RBuRiUT3/AFOEeiWItsClJ9AXiWn/sCwMbkGlfoOyf0GhDgSWEbZYGn5usCJ0wTk3/EpD26I5PXyglwgkQpFEPKMTXvsLbtKYtumuO5gO8Kjk/C+bH0YqHDcPDSBgxFGdzubDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3vP7j/4iAiQiIAq+UF9+EYz/BwFdA2vbjh/jkuQ5VQ=;
 b=goRstClUR5MikbnAfuECbNTne8DeiDi3RIr0NG7ntjQ9PUH2osJxcfSYPjBLagCiVUfadnxGsTfev1VdjIHqukF5JK1P/CfGdAbUiI+xH36Vlz6WuT0iMQ7n4L9/UQ2UVT/svmfkIiyOiOG8LSQZ+eo2NdaU9d2FrNoHOZLhkO9E6jU7s9DGnhCzPARbQ3VHvYoZVH6zPkFxk15Y4Z5QsBt01Nln8PMSftkqFRCt1M7M652x9OTl/O79qw5UkX/eH/qEriG9tE1Ki1GrGwG8thDWW2PmCLtvBFhh7kC4DuS8atT3D4Gr/PtqTkAP8j3ol94nP+PcsEodFrb9EFGrng==
Received: from CY8PR11CA0026.namprd11.prod.outlook.com (2603:10b6:930:4a::24)
 by DS7PR10MB5071.namprd10.prod.outlook.com (2603:10b6:5:3a1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:51:58 +0000
Received: from PH2PEPF00048918.namprd05.prod.outlook.com
 (2603:10b6:930:4a:cafe::c) by CY8PR11CA0026.outlook.office365.com
 (2603:10b6:930:4a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 01:51:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH2PEPF00048918.mail.protection.outlook.com (10.167.243.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 01:51:56 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 19:51:12 -0600
Received: from DFLE201.ent.ti.com (10.64.6.59) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 19:51:11 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 19:51:11 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B41pBCC2984408;
	Thu, 3 Dec 2026 19:51:11 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 21ACB9ACF4; Thu,  3 Dec 2026 19:51:11 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] meta-ti: migrate to the new layer config format
Date: Thu, 3 Dec 2026 19:51:11 -0600
Message-ID: <20261204015111.2818689-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204014520.33418-1-denis@denix.org>
References: <20261204014520.33418-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048918:EE_|DS7PR10MB5071:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de5a940-d31e-4c67-0247-08df51a92dbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|13003099007|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261021121427099003|261022115727099003|261102123227099003|261026135527099003|261022105027099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info: 4Xa8POKRPBQYVAyig+sZqahjfh0Gj8BMo298mBIZHTnISpSN42DYuUTmdeSw1J1WHGeyX5Rw+YEHsz9sT4Ztr3QIQohTbDJsVKf5Z6bVDtQjLX5SJ1/CXn6jbbw1d7VTiQ73vmibBVZlR9U9Vf5Gp8V0txJh88geQWHQi0a4gXDKbO+96slau/MgHbEVec9LfPpFx47tJMla9ZdisYcVjLa6tuXiEIeRAyJWMObbm5pU9eiYe+roavccjcyUd7feVHmfc+C7ZBhWp1fhnRXQyn9dbxxrS7tai3ooAqujod9aswYvlB+m/Qh86WvTJckHurz3vLukFvZ0no3BR/OxFwJrn7l0uBaB382W1d8eCuAS9bOwCruGLZVpXx9nT1Cq3pYfIvrwZDZZV4cn8DrAFxVg3M+xNJ9CH+1fF+YJp/c/a56YmTfPkkiKOgAMr5dtbhp5fpDBMt1aqFvq7likT7QeqOS/9u94WzaeO3knXnD0RTNz9E6F0l/y36pAsWSJ5+ih0jDCZzbNCwj/g8ESFY5Sd2vESV7CjcAGz81z4ykNSSArwNirq4vyaimVQquLkiSXnLyllyTTl93djeC0G5/ZzInSh8VyH8eqbxqoJMNvxR/0c9NQ20gmN232VcnSgsKfs/QhzM8Kp+CAxLt61A==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(13003099007)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022115727099003)(261102123227099003)(261026135527099003)(261022105027099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N5LSurY7xLyU4q/cdA8Y2RCVs941PVZVZsAhQ3qDZ1JL2d1sm3Qmfjt/vYtNwUjPjD8sQ53n1JMfnhHbme4bA75z/0CQ96CLpb2X6atnzdJUWCBWRmqp3DvyfuWmWoOOhQIZWO+UgVjjk6GtFcB8vwrkDkgIkiH7K6wxfLcTf7f48a++vyHu6+RMg2Civ0KWFI2mPUQ+ZVQnvnAcXOXxN1ASEcLSigYvm7U9nw3ZN7ubeOMld16sZHDJuP1nJ50HB68arTQ1B70guc3KeDYrABMj+pDoJAzM8uE9EZ6Y055emacVtKJGtp672cnL7nPntVIeTKNVhId/JiwReXOItT1PSHCoSSaroc+eUFwG/9GSlbUPxnyqJ3Ap8Jeya//uzulNUb1tLR/Ey5/m6ezqnv2wzqBYu1Q0h8bGJX+imOwtYp7VUvCmyKz0TwN8zDfw
X-Exchange-RoutingPolicyChecked: m2ZO6XLFnTV5zC4wYrDMbmzDGovs2ETsoOKesLMfaJGNod7dhb+9FJCuZl2XGHW9tNl7sX+Shry8Xfs/qn4LP73tBEvFJ4EsADHcEvTId66lvP4TFwiHSttDjE5XwlllHy33OB8AgPoNAlCLCfLuacXBNPisu65V8u0I7O32TVNpHNtKvgveRQ+Vb6CqycvCobiLrnJa2iHf6BSSvA7/zBGzS/jkndQ12NjoFEqTJAT8ziF6bF9XUn8UYvjRL8jzE6+dkawfCHgROLmIgAFD066Q0v5sb/svNXGuAYWnV6F6x6X/b4+0vY7SThmMCfqOHDkjaLFA6Q0jRy2gZhUhvQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:51:56.7620
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de5a940-d31e-4c67-0247-08df51a92dbe
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048918.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5071
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwNyBTYWx0ZWRfX/9ybYkksk2Wk
 Bc9aDJB8bgyjHWUCzTcW8nH0y4yQHvoLhtt+w2OtlhRiCDpRdnmKoqLbQqPSj0xbps3W+JfbAR2
 u8fPVGivnJnKvgfsb17TVPH8Y9dvwfZGNJv8r8bP4PCaLgc5svWfFKx93ylwu4uzTASYu9ny4rL
 ut6r5dI6qNGQQOl7wUy+wS89BAkvSE1a8jxV561gzhSYjP0/zKELHPN478nwTABBKtE7dmLmydn
 yoKLhjMcnSKgMZJsf3Mtyp+xc4Zk+YnYifYwNNmin1JDo101U57LGrBZNZ6VDAouFgJ5z/1gEM3
 EmPnxfWbRZruA+JT4t9XDMFpnpQmmpJud41BE1s55Vf2+esaestI9+C1BHWSnyCsYnuJk+7pel9
 2W4mAdbdhshYu1I39110guScnz5JOlbI3ue3zJGEhyexGJZen4Md/YeeOOryZ/5y5w/sDBzUJJb
 NF3qYGSBXR+guJDqmPg==
X-Proofpoint-GUID: 14iy9nd0rxoMeZpK7CLGwY3D1LKt_uI5
X-Proofpoint-ORIG-GUID: 14iy9nd0rxoMeZpK7CLGwY3D1LKt_uI5
X-Authority-Analysis: v=2.4 cv=FJqOVOos c=1 sm=1 tr=0 ts=6b121cc1 cx=c_pps
 a=Qq37X6yQjtlUzqIQK1H1Rg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8 a=sozttTNsAAAA:8
 a=a-CGDwnwlSQS433fJNQA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=f5sM90hAhNS9OGT-JDKn:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwNyBTYWx0ZWRfX00QBfWULpBZ5
 dN0+fgjVx7zJV4nNaZp5rsiHMgqGF9tzPfzWIzmYAofJUMP6vD8g10H34sff/hh+p+L5D1/264Z
 pfaHwc1i1kOaAHVTlCGKz1wt4+lPA5E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 lowpriorityscore=0 suspectscore=0 impostorscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040007
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 04 Dec 2026 01:52:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20602
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261204014520.33418-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] meta-ti: migrate to the new layer config format
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] meta-ti: migrate to the new layer config format
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Thu,  3 Dec 2026 20:45:20 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 5c5aab2ee8c0791ac58f1b400b3416a64f8b2917

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-next
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.master.202612022200
- Commit SHA: 0e62c3df024f275e8e82339f0e2df6ee6a0d4cef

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
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-ti-%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend
    
    WARN: You might need a " " as the first character for the :append. (APPEND-2)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend:2
            TI_CORE_INITRAMFS_EXTRA_INSTALL:append = "${@' initramfs-module-dmverity cryptsetup util-linux-mount' if d.getVar('DM_VERITY_IMAGE') else ''}"
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



