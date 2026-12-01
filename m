Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14908.1796141545316376349
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 08:12:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=AzRJN60d;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=bEQYHGP0;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6cxs281926;
	Tue, 1 Dec 2026 10:12:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnz
	bU=; b=AzRJN60dQpqR982fmNUvLOILduEOZrErTX5RHgHk1tgz10IvoyG6ZXCYh
	C644NnkPREpYnxpolNpY2nLU8uenNB0Q5i9YA2C1xvkK7LIBUwcqZFJfwGYY5gZh
	ahGmhmRNdmHBunVBfQulzslad/8B3EirH7bXVCaCaHYZyWez1Ntk9R97t0jNqy2Y
	oA8qOb6kjxZz2VAGHbfcGOd8FxA7nHI4XQvp1fOausXTwvOd02/RCzYD8u+Phm1w
	YsghPwgswKKPmcOldoXgMlDwmxvnz3yNyM9bD2bt50GnfwxZHwL6bXIQ/6kPpfQy
	TllNq5xBd+G9ZBc2wcFStTqarvtmw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012011.outbound.protection.outlook.com [40.93.195.11])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36bpyv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:12:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QOrV31GuEgtqr1MeKtHkS4l4KFKE4cufpS4oVnIzB3paHvZDoYe7jN0lvl76+eG865Qfe6gV7Ls625S5itYmAcPg0OXEBGep7oD+2uNnAYtW72883AgbkhagTlLe8+m56uNIKFHXAqjBQ1gwSq4MXzJjO1Q+qcLUD+ODmed7rfoVOm7uk0QSPUaygdxBMRQj/ikcd0p8quvgukGaaxE4+9NmZKlXySsMge0IMrrrSUr66NRAhuRwb/6ed+06Hzi6i3IziB4S37tV7GQBgiQqS7JyOWFdCy6l/KVehOX0vzZsJ3C7X4u9Wq8Nz0REQk9YjQx9MIYDFe220VbKdzmx3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=uAdPFReL6blVd1Ag8rANNYMsi7CMs4OyxOS+pFEe2tl48yt7925TI0+PTtYURNmJx2xnIUPei2jAhSF6jFCqZxAqlXuWPIiJbIiW9wzwYvA7eGpn6o1vFdual385FjKVJRitMT6n5CGVBXWxGd8CH4LLS0nb4wc0kc2ygC+9jGCrKAAUJcVnGTniT8kVgxsMddqnx0Z3ITBmYu9sKcsrqQT8VyZBCD9BTWk1QTMkp0xTTmaBZwgO8g9wozF9YVISnGB5chdSa2p8f8hLvslePcmBUqmnYOHgUcAC2VK9C29cwArcdrSfdm5Xp+pHyMYEOcPSk2A72j8rWCFfQ1oW9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wk/sqv0gm64vZaCJMwflvx15iiCtPNv8xIjvHlHnzbU=;
 b=bEQYHGP0W/f0HqjfTOTIuzSWJgb6VVOVPUbpDqMy/5qkORiylAS7xMKtQDXrBWyRF7+5IRKMhY/xr9F1ChNTDJU8LrrA0z1MfkQ5j4YrLnLN1eWyF6K/4N/PgwrwnAXW6ClT/N/e+lSrOO+qaGOVje6AVIrpY6dIxTCIc4G+NQE=
Received: from BL1PR13CA0112.namprd13.prod.outlook.com (2603:10b6:208:2b9::27)
 by CO6PR10MB5601.namprd10.prod.outlook.com (2603:10b6:303:148::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:12:19 +0000
Received: from BL2PEPF000352D8.namprd02.prod.outlook.com
 (2603:10b6:208:2b9:cafe::24) by BL1PR13CA0112.outlook.office365.com
 (2603:10b6:208:2b9::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:12:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL2PEPF000352D8.mail.protection.outlook.com (10.167.254.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:12:18 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 10:11:19 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 10:11:19 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1GBJ6t3734595;
	Tue, 1 Dec 2026 10:11:19 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYQRr-0000000HTqx-1MRL;
	Tue, 01 Dec 2026 10:11:19 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH v2 2/3] u-boot-ti-staging: Add initial 2027.01 support
Date: Tue, 1 Dec 2026 10:11:18 -0600
Message-ID: <20261201161119.4166317-2-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161119.4166317-1-reatmon@ti.com>
References: <20261201161119.4166317-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D8:EE_|CO6PR10MB5601:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a5d124a-d357-42d7-14d2-08df4fc5df32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: T3jNAJbSE1of2ikW2mRzyjUyFi1GLewX+ppkDdyx6mqYzvAj28lKzooz4JBKppDUPXiq3Cg7QXl0TkZWhZ3BVOqTYwM3rzxRF+gxSNHeJGvoU9GgVTDyTDy6rY2vUupgbf3E8dKBI8xaSGrTlEtUcqHZum6/egSN7j+RgXluiNMLUDxtUuv3c2KjhaoNAfnTPJn5c9FgGEF7zcvBLOkrDrMPWb7Bt1Sq2ftSHvMi227GRc0mIVrGYt7tkrtOVg/M4Mbq+RnQ62mSCpXJgm2GHAPb/vRk1hKi09UQr/R70sZkVaivH67kQ+lalFm/jNBflUQHmgrV9o1kMkfddSIvWf28mmtCeTrKHq8D7MpaD2VqScV+P91expYhsInvw0Jz63yt48rhQ9xmtTc1U9jQrWeSwxRRpBc+bbz6YZ01suaGIuXGXc3/his+h1uxW2AaA4LVe8/ufXVn5pfu+H4cFttBtRYssVTmFfZR7xLEP8JJhhAacnwRrCq/cLnVSSs78q7uI3V3YgAfe/dFg280hiHJ82PQN1W9sj7wd5EHEH5z2EpA76FT4vcpqNLB9rsa/KfU3Pv9J7XLQ08S9kjY2KKZ0apCrNiJlUfIgCkqAgghmanioTHm78sggrPJPDmCFd9WKCyKiHIT9uirMvOSrwDUkgFMdO76hWsEJHnyPefIBlrHGlzzHldDw7YR1XmZBBlvRyWLBLX6ksCHHyHXag==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zf6H/A0++r/9cb5V3/+/EaQfShypAYzbYkyB86wXKgNtJ3a9m8ibosdoerL2p3XE0jf8sE2g5pwlnjVDrxTCQqZYi52EBS19a9AZn8wVqZEgYFAchP+2sEPV+B7dbDuzN6jngqBZz/NKTWSiWTqTgwbamRsZXl4L9+DkoK2HKyoVfaU/52JxdHJV1S1IDI72SvPtU9AWJTCGEmmcwLCBrTWvlzSn4ufnVtpeSQXp6E54LRTozgxd+ma97pj0GmJRbosB2Zwr3r+msQtwYb2TA29M5Imol1VI9sJ2vm0oQWRmhAR9oB2mG2wn8Cdyhyy6XiPsiuwq05kgsRwC5odMQygzWoRIXHWAn4pTvNqmUv0ey+lXtRWkFkqryOUSgmhyDFX2DKUhXkGCSai81lDeKaIyw8Tma/2Vtxm433EGP1dTUp1mK3iePVyo4bQnuurk
X-Exchange-RoutingPolicyChecked: l+HIU2QTq3w0/1Ao0XytmCbMwhcgfHjuNpZuG9lhjSmQlv6dkllA6+hhuoRLOWE1/qUhumh+WHO6N3xGtLkX/mOTVdbTqB0VIrDorvzKjUb2yNO0aOcsKYh3dvn5MCn8cdsRe35t2d58zqMhaH18X36t0sKH3onYg2XiwN/L7YDEmNYEGVFdDff2tAcm1E9SXKIs4jagTWIXy3SLaigSRG/hTibPKoOuvRzkKcphF45PV7O5R0gwRfHoDuDDE8uZV8Dh3cRmiLoccbZ+h8UDAchUI/LrdWbGKU+hdp+MxkozIKkxgob2IhGsK5kgPxQHVjcHXUN3UP+AivU4swmo8g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:12:18.0413
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a5d124a-d357-42d7-14d2-08df4fc5df32
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D8.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5601
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX33CRAPjC4jde
 k2BRoZSGMjga43XMMr72UWJnOeRBnF/N4LNYnjHCHI/TA9Ai0VjgODe+p/LbUkI5GKRPXQTPH1t
 XRNXho1DacCoG0iQVxWMkQwF+2dVIb48uBZYwjmwVvuPrmE7CmvoS0Hb/HsX23+ffO/r1dw7bye
 Pc3LFw6ct+q200v8oMe6f7UyDm8UCDYEPHSbIcstus5AZKoNnS8BlqqkKbrIoLQEsqlvkeBtrHm
 YoXMV8gXsZU3YoSGg6h8IThvR4WqlIeEMFJ9lcOihYPC+BrNXEt8d44iPRAUTl/yPLwgul8qsXz
 i2oCrhdTz6+lyUf66QLT8fTtukmU3alTStlngbE4FplZ3vgt0s+ta4SKQtWISkBZU0vaLFdjG4I
 ZJ/kj0hdMSzFQqYmCYngdfXqwk0IJd/Xea07/mbnKcT7Cs1ts1WrUfHzr1njcRJivxLPk7w00TK
 1SWtS26zd/RQIM5IapQ==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0ef1e7 cx=c_pps
 a=ekzRQQX7ZilozLPATeYkEg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=RnZVlDH26j_f-ppcquwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXws5/dCjVo0jk
 kOj4QA1HdcGiLwlNfFw7vNJYQK7yE4UKypZhoYu7RS2+EGD8atm1X11SVgZ/ApNgdeCjEOABA2q
 cu8fsi8EcfdSnh4x07YOZDcOHbkW8Mk=
X-Proofpoint-ORIG-GUID: nrW6VuO1BmxuBngHqtk65u1rQs7NQv23
X-Proofpoint-GUID: nrW6VuO1BmxuBngHqtk65u1rQs7NQv23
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 16:12:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20583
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

