Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20368.1796155795115140065
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 12:09:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=n3DdJqYB;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=gmsgzHWq;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0DWr1381411;
	Tue, 1 Dec 2026 14:09:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=n3DdJqYBjFQgDMsQUna0Dk3Q2lfw5SS6Uc5G80li1gHJor1osGpC+tQt9
	N5CzI1Ygn6BKPf1fRMkA8j9CeG1P5+dUXhBz7MVTk7zrefm1DAQznPvKyqRoyUIM
	i0bbvtsW61lw+ygn2kdBy346fcjWUj0Q++6s8VqHBn66d2MXd6uQmYNUon6teDZ4
	Y/k0m0/pscY7PT5XjYwjTC149bYieorZp4rXXUNf5ZTzDtf+xEhAaoB+u/PcmTmL
	PCOTvUnKIaar6UBvYKRiwJpmWS+fX7TegxefD6II8KUVevcZAET6C4z0j8r5wAkt
	ZL1WaL1aQ0SIxAUuYMbZKl3Jk+nRg==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012057.outbound.protection.outlook.com [52.101.53.57])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4ja2sjrtkt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 14:09:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KrROQp7RKJLjcAs/1NOAr0mzSvt5NgZf5NHw0HH4Zxq1iFpen1ly2JowZoZp0cJ6gLeCYjRaVU7I0ZblUd9NZvxlEnYiD4yg1PvY4yUU8TNR5KVr4DNbF5WZlC9ayeaIjwG6XTGIManH31dUcmOl2bQjFyZ+XlV+zbCTu2FEe4EH3+p+ykHmyrFi1T9uD5RNp2RNY2eqE1sZh0RygLXHW0Tkyx8ICkDlOTtRs1LxNPSoi6BFUhu1XlTVmGlCazaxurADAKtMhntIotaDt5GrcHxGjiHXRk+oWOC83cc88TV6ndv0l/KhI+iv1Cha7uNX3Rb4Cp81HErXx4oP360KpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=sqVfMNTWyvFVdkfnCc9C9LZyFdyr2CyjAEpTsqzBB6b8aCOnb2oFfXeBjMs2LpWoULwrHNXlX5+TO53vMgh4osYZ8Eg0qChRTtD38F1C3ztOWVwDa0EfBDxhlbfq2VzV7+CKBrI3toBgisq/9+PN7HZB94g6PxGU84//1iW0gs/KCTXMaRoaT4/XEKIN+a9odOjVH8vmyq4D1D+NOKcr2MCHNW0XifhL23fQJ3NtasYhSOf8WBHh6z0Z4ipW4EOwR4woPgstLsW6aaUZnMtuhEf5jLJmsbVYWyTNFGfunAkzCUJrMCT5NUmu5rrF1ykZQnGd7pl6Hgag7XoeSTgANA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=gmsgzHWqSDn7Zu85gHW/lHIG139rFi8UEN+Op6SYZvn1Fy2VClbHln/d92GbhRE1Z4xdToJCOhfmHcsHoH+UzL8fXu62j+zQt59JMYHjkvYwOW+4YlsYFKh3RGYpbduc5izSUeKkCMaUAyqgG3hjlwQnW7KhWw7ciwyLPkqkVfU=
Received: from BN1PR13CA0014.namprd13.prod.outlook.com (2603:10b6:408:e2::19)
 by DS0PR10MB998126.namprd10.prod.outlook.com (2603:10b6:8:393::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:09:51 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:e2:cafe::57) by BN1PR13CA0014.outlook.office365.com
 (2603:10b6:408:e2::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:09:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:09:50 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 14:09:27 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 14:09:27 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1K9Qw24103611;
	Tue, 1 Dec 2026 14:09:26 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYUAI-00000002zve-3VxB;
	Tue, 01 Dec 2026 14:09:26 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v3 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 14:09:25 -0600
Message-ID: <20261201200926.714696-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201200926.714696-1-reatmon@ti.com>
References: <20261201200926.714696-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|DS0PR10MB998126:EE_
X-MS-Office365-Filtering-Correlation-Id: 409b485f-03b6-4607-5d6b-08df4fe70e93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261021121427099003|10067099003|56012099006|261102123227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: xHWSwWe7hDrC/SP5NEzayJU+hL3GkAeQIBHkZHtetk0rAIKNoHYaAWmrxEhKeMZhYyIIb69SolqpcXYrGxeMaZbyzPy+mAsH6zfS4DomDoZT11PPYMGivEwKH4Zq+niVp0R6db+P1enomYKexFhOMriCD+fo1X2OmUWEV5qif3jWoQL3XdZkJOSr9RHsO9xnqI5FPcYt3khRjhV2bnXq0tdMgjce6L+2afFLSTK+iz+0mBHtnJiWznUZHHOmmr2nBI0ZYF2g27O1uhojZVSAmSr99tul64Ze8OfX0GPzUaaLjbCGuR8zEvZZnEol/WRXK26N0aKm4ROKCazmIRglM/Nu7JMlqoin6tAmdvo7DM6Hivbl8MiU4MbSc6KE1gJPjxD+b04VQMahUTwcCGGHtNHOB8DYxb8rpmG4mhZVo0h8xQV+pOtQm4ZxbrOU4Jxa/pPCiWm52q48nse3twyUwZQQW+HX54rY5Tt+PQlOt8ld7YSKew9HfjMT2k0lBUfQik/3Oezpg10kWhqOvssnR6Cm0AJaFCaqAz9Q+EMxc4Paz3CEsGJZMevVmFohGXymZI5zq6QLiRE+RYZDtrK44cNUqMapsBWAsV+wMS+WeCDbb3UsNH4Pfpprod78cjxDDbsdanYK06uy8l87F1XcGdZbVKLRzS7V7S/oU53iQbPHBzH+rZ413fCdmCVaqDBeFByUSZhG86ZXjmqB6z1+Cw==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kTpnYGDy+UlxiDhdXSJr75b/2+OG5UAInfy2KX6BQIDXj1iK2pWvQIznAWOeMtWlu+BgSFGLneJM0mhFOHjGimtZimm5RmDVl0jp50JBxIOnHFCF3kmJfPOR5RYHDXxBlZvgsrakLrWRRbowj+ru4pUXc6sVTVqsXDcVXi+RntuQu7EbozRTj1PxaLlpN3o5+EDuawtt3A0HpTxDwYy6EWVwtXCvGXQ/vS8W3hwjtPsVzC7Er/J+aq1y+Jg6t1xhXPeSrfYEMfkGAgaO6DhfFP5b4t7v5NywMadYfwDds+DP7YnPeFHJ4gLcFVFNicCVgNOZAm+qB8euhIKIVbaRSmmpbDRGADtn57XUphpbIBPRBBDNDib5P6B9KEl61MCmVWcQuIyNe9vEEh6a8/NFJAITNuJ8lXiWVmtc2iQC167+xLb2pCmNjWKkVNX7SC6z
X-Exchange-RoutingPolicyChecked: QMDyoKWaDCi9zu7b5yO7J45hmRCVJg07GWZejkDue1qS3s4yBuVw4drlyPagFGrODSZRzMbLC0un7g7cuVdioIU2y1NhSWeaDX2j9/JVKqGLRgVW3nvxU/MB938l9CIHKsquQEYZEqV1dBjnPNSp8haf3NvJ3AobUZfwPPnNOmzsAx0q0r+2IgW16mMo8EVgPHHaUTNObqVIIUx5MOOJidwES861zmYsPzIuDkVKnRS/K8Rtes5fyE0VLpQIl0g2d+c//V4zzu67vzv4hlbCKApcF/AJrayQbWrSqVpF5qIVGT15Ag9wCAfIeuQssUoKgJtMjaJDljDkENHGknHKtA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:09:50.9266
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 409b485f-03b6-4607-5d6b-08df4fe70e93
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB998126
X-Proofpoint-GUID: Gv3m05LNmihCDRdGENVJouKmW_MEswX3
X-Authority-Analysis: v=2.4 cv=XsFvqlF9 c=1 sm=1 tr=0 ts=6b0f2991 cx=c_pps
 a=tGmZTgOEbyl7bSJKA46FEg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfXxNMVZcBSd7Gn
 XUkbUzIn4ztofOkqqMQ1cLNvOmZuX5MExjRXceTm1Jbdr62Ss22tf0skUe0zYLJAWE1FJdnlJPD
 EBX2ungPOu+GTRaHm908nNh+gq5WbXqHf7AZQwXhRoIX+NrYI44CIlYNe8QWAxNCzDiVZ0WkOZJ
 KrxXB3AODkwJeAW1zm9wbcKpuXCaCZQPVMEXFPUtmZDBnbld9jjUSgsxo8OaHTK+6cq85Q62PCp
 KKL5/0j2E/iykUnaYHD+Ru7B6b9c7CVF1z/LDID74F9cUDMhMp1BSJTMMehnfXVLb0sEJ9uGAdI
 AlSJWz5WmjTdj15vKK8/jhPdeGCC+SUMslM3tG05h7FHVn33tPA7ciPZfPB79l2EP7dRype4ABa
 KIg/iM5P0HWFGOQ4JdF6FlSm8ldHCLPpOv+vEw9hjg7obutX450vdIp2qMDAsY5PwBrxR0hI6xM
 IYWw3h2MiTqPoA0pelw==
X-Proofpoint-ORIG-GUID: Gv3m05LNmihCDRdGENVJouKmW_MEswX3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX4tRyh4ALeRy9
 ra1njEp6NhRDDWkfpyc5hNC9qzs1VDVmTGsBPcY9JDVTWBljHl6we+BJHCIwX7QdLIKJn+kryXr
 DBPR0sNTV/OehMwskzB4sKIcJ/jGB7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 impostorscore=0 phishscore=0 spamscore=0
 clxscore=1015 priorityscore=1501 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010080
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 20:09:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20594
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

