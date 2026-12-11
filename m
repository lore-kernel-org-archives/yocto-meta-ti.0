Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18354.1797013515622921564
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 10:25:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=oceDqNHS;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=D8rSalwX;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: lcpdbld@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBIK26O3157519;
	Fri, 11 Dec 2026 12:25:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=HadQhle1s0vQK
	oyKbowo8csLvDMwTp645ndi2bCWFJ8=; b=oceDqNHSFsDmZy9CZmqJWEs36fzXI
	JccawztEMIJ8FGDL+Px+CSGkjvJDPEVlLCPrbbF/rCMvxd+IjAfTrK3B+TJGp7Bm
	y72lcwY/2tEnC4jCABgQcGpXLUw1EfGsEIW8ul0mX/Lm9573h+1+g1NZJjurNmgt
	p3xp3g4VSXVW6BgukspA3xz7n2pnd05N+eg3ybbe4GmI1e5oyR/mg0Xp16/dB5ew
	2Z/jnP9ZwgnpAN/kWUFAgj8HFtGkALs6Kg4LajbooYfRMTOy64FeysVCQ7aSzbdM
	qfvi3CzqF5bY4VMfg2MjQHAUb6XfgJQMvd2eFEJ3vUEZVp2BZoUdLBwoA==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010060.outbound.protection.outlook.com [40.93.198.60])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jgea32t1p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:25:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PEidHXhHbC317xSbT6y/rK0/W4S48WHZbD0PU6dfAFqO06LVeqcQGwqfrcf4mRo6BSSOVwcGrJf9GA2KCQWCu6sGvioRevu3RrXl+vTm3/g+hC/cdDbHDCtEZX50PEzFD5vkeYuIwJIQ2uldjDrGJqqzxgo/nzzUHEEtO5M+FulzC1VuryI1PQVnJJGvYzK71IZ2zE88kI9DnqIPlhcWdenz1oXrAUrtDjFuCYoRSXSitCAHQpbXK5hRjVr7IDp+4FtqcmM2j/o8wBzjAsAlby/scRJt+skVDuo8JKKMKfreP7fGLe0KV7Hs+Un38Y9bbVdqYwle+RIOL43kCLoT1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HadQhle1s0vQKoyKbowo8csLvDMwTp645ndi2bCWFJ8=;
 b=ZPPkLGc5DsbWR8szpf9bjydy+L3faMM1tiuSzwkrtkAXDgbwARKkZFzPzbSysA+YfYJQsfgqAP7T99ziL2yyBVe/NTwe2sErvR5cXTBeGFyFk+ZHEN+JH39BOqXTuNTIMNjNBrnbPlM9Cx3GH9GMM3y/eh3mEVT+lqmv3xvF6blSpY8WEwkqfgWLuv8cygZW7YmC0esUh2u0n5m125WcI2BaXbUnwtIRZEgdNmOskhtTTz7/F9GxnBz6Ox4L/qi7J8cdXxlzaBUQhYPXrg9cyLx863z2lFEIHj7Rba7gHUCVy9aJyxkL2dVjpXozxaYa6SHU2nqK1hcjFyGuwfRppg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HadQhle1s0vQKoyKbowo8csLvDMwTp645ndi2bCWFJ8=;
 b=D8rSalwXgyQwJx1lrXBJPjsNdx6k9DCzZxPrL81MXnEczCRX4gO/y8VVl68ct+tBEyH7O3BiD+uIU9k1ELbNsKbsQEENxCWoy0ylHBCrtDVWSt+K0evf/P3M2rUm1qNP7z8yC1C644JsU51iUI1dw8qHEiiFVb5mMxnc8s2ku3aeNhGKG3/q82To5O4igguypwabowlpVAHEJtBQ0bejeRDD106xxeT73+1UY6onPaYBzU7PD9wI3lBHE24FKa1G1Su3eYFDs7bLIQhXdKduDqUcGNqAMMbplMulkmm7jdccd0F9jcLRyaBUaQHqgMExBnjKSDSPV3PtRgSmp0TnrA==
Received: from CH0P221CA0032.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::11)
 by SJ5PPF87E558B7D.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::7b3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 18:25:10 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:11d:cafe::6f) by CH0P221CA0032.outlook.office365.com
 (2603:10b6:610:11d::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 18:25:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 18:25:08 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 12:24:38 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 12:24:38 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 12:24:38 -0600
Received: from fllvdckhpci102.itg.ti.com (fllvdckhpci102.itg.ti.com [10.64.72.97])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBIOcUC477521;
	Fri, 11 Dec 2026 12:24:38 -0600
Received: by fllvdckhpci102.itg.ti.com (Postfix, from userid 60899)
	id 74D8B2A6E; Fri, 11 Dec 2026 12:24:37 -0600 (CST)
From: LCPD Automation Script <lcpdbld@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612110612
Date: Fri, 11 Dec 2026 12:24:37 -0600
Message-ID: <20261211182437.1783865-1-lcpdbld@list.ti.com>
X-Mailer: git-send-email 2.43.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|SJ5PPF87E558B7D:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c93bee2-1494-4a3a-59ee-08df57b415d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|56012099006|18002099003|3023799007|260925022911599003|260925021911599003|10067099003|260925021311599003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: TEXOge3ZVPlDKqKoXBAoH+1GI5FCZKmYADwJx9JYrSpP87S6ADdjs5bwInivFg6fZzCikAheIJDNXYTr3ONxKcZD/Td/fcL2hPIdVjrCV6bTJ5GMxogCTMhBcSKKswjdse28nQYgEOw4s68fBFjifYOJW4NNP2H6G+Bcakatl2FKvmj8L40De+QuK5Sr6D9mqxvISmTZg5Un37eQXnPkRrjlBxG9QG452z1aHG+P5ucWj8vQfwOLxUxguExtWpdD+Av2wnYe5ORrwmmfa//aoYn6zyCRgxrezuiLleQV+R5JLbUTbk7Nh9zD2gPdJPwkOYnVcUv35YB4SBNam5Aw6lC1euOFunxBGlNzH/G6m64KK3sV3cTRpmmMaC/lGgRfAmmrknWObxm0osRMih+MEkdzlywCgGNE86P/k7m8aTE/AmyPR/xOP+Imxq7jPJcIpI5Tv+L2hsXuI3+6clZ8GLsSIvCQ62DIP2RFLZH/IROmMKFoF+SmrSgMg4NpDeuwNTkzXcu5GNd3KJ/L6xyAu7qNRm5XEtH9NXMUgt4HLXYC6tzGuKdF0hEOXQYawEQC2yWTr4mZ35zsI9+L2UiqxwuBHQ0LG4L4XapiPki2AA9iJeN88OF7i6RvrUs5GlHJx+Yp+pILzAEA1V0ik+KAsc8T70Zk5kQFlo1REoKgdaVBvM7vxsgty1mzDOvnuMDMNef6iDuhVkUHQJ5WXQ0p+Q==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(56012099006)(18002099003)(3023799007)(260925022911599003)(260925021911599003)(10067099003)(260925021311599003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: O4kwccOIcB5lsPZ4RZRkF6qM9Kn3RK+/qQbZ2c21Mae0NqNJ48UWbV91+G0RFuwTPSTJwCcRU7AfeFt8uIy2xI6igdTLoxa7k/P8N1cMj7unXl5FerX6YO8aSF0e99V9XoastynIc0kqSORFB8o7g9JlFOSe2CCJw028BKWtqXGNmTmFvVKvzGK+C+dU965W9hb6yucM/cIQrwGA6FMpOthpSpblG5huuj6ne7dGnu0YGPM5he0Mybl5YJTsIsV0vLuXaGecPIWxj/kViQy619XK3ENuFNpzqRhNvn5Y+V808jus/b7mQLDde1WA45G1aviPMbrEM0acwCXKgzahf5QyizNmzgaeagSYfOu3CKxEA7sqmoPJFLJbtWpmpRGEo+4lUGq0icFyWuvbe++qgusyawZwlaapHLERXZfJvTBCPn2QbaMP4KxuzJZ2LHv5
X-Exchange-RoutingPolicyChecked: pSow64/OMLzxdNsVZBGN/Fp+o4mClIlErueXxcFz+Mj1DkFvQ6T+5e3wNlXMsCXkOD4rwFBLLKZpmSPMjtaNmgY8HnoOolXWHy8GiVQmaQMRs6RqrS78u4AyEAdIPxYjVv4tzacNUyt+nD751qvRlunfCQRml/Am0SDvBSAA38xk9bzMrRJ/t/udHfwM2GZYT4qKWP1NnCzh+Z9+V+lKfUi+YOyZhCW0GKdRJJRTFXo8B8r9cafu32b58XBo5hDbWQyeKJ3FnlIRCZFe7hNWsVmEQ6/ttqZJr9P7YKYaPUAGQMk+jCmhuc3l8Df2igtm2R+FBg75EzgZYb7YywY2Dg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:25:08.0843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c93bee2-1494-4a3a-59ee-08df57b415d7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF87E558B7D
X-Proofpoint-ORIG-GUID: WVkH1objIgx9z2kPbt23gmf7GzF9HA0T
X-Authority-Analysis: v=2.4 cv=eLSGH3p1 c=1 sm=1 tr=0 ts=6b1c4009 cx=c_pps
 a=9D7zFwNo98o+tMWDMQIn6w==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=f7IdgyKtn90A:10 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=b45o4kL6AAAA:8 a=NEAV23lmAAAA:8 a=nwN-jmht36QbOlrX_o8A:9
 a=dhdsR-PFWuPJUldTnwXm:22
X-Proofpoint-GUID: WVkH1objIgx9z2kPbt23gmf7GzF9HA0T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX3WWCDd58MHB0
 9UJAh7x+Tnd2vHrpaByypRhcwOcgVFrd2Vgr6v2PIizTzb5AFy2EMSNh0IxetB7tlri2f3SfvTS
 b4IH9XdjH0WQkz2PM4bIe4O2rC5/nGWDkN/mvjblJ2MD5hzqRvNF4tKizBwObcEQJFUuRRCy3Dq
 O9qCFlHRvNjlLj9uadjnhLTFfh9wz1l5ymhtsDNbek56jULPKbrSzgEB9S21E/+lC9YzSDhMEEK
 bkhVYIWZpBE+eVdaNiY+48SyqdK5YQnlrZR+bCb/U6Dlp8+smnridoMzdcxMQl0UZ4uMgjVijIq
 boO8ZZq/2xLjag/OABPe4yf7meqPBQXRWOIXTTaRDCdFYZnjfPQepcMDdGdEn4VFKuogVGLtwYd
 vMBePWUgnajZiIuuY7STegvIRWBt0EriwXV1F98HSAAHAwFva0t0XMWgIN5kJdiPujDkB9TLmD4
 KtG890yhfaj4Xp54VDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX0Rcmd4r6Fn0I
 JqIuQfUjM2ruF9ScZAsCgp+GhTfHRIPRRf1+Fy2BJrgMPNWLscgo6DLzhqRVphj55p3J940bhFU
 XhGAtR6noKekTZfwDStgkB44U2dCaoI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 11 Dec 2026 18:25:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20624
Content-Type: text/plain; charset="utf-8"

Updated the value(s) for:
  atf: SRCREV_tfa:am62lxx

Signed-off-by: LCPD Automation Script <lcpdbld@list.ti.com>
---
 .../recipes-bsp/trusted-firmware-a/trusted-firmware-a-ti.inc    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-ti-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-ti.inc b/meta-ti-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-ti.inc
index 0bc9d717..8fc74e17 100644
--- a/meta-ti-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-ti.inc
+++ b/meta-ti-bsp/recipes-bsp/trusted-firmware-a/trusted-firmware-a-ti.inc
@@ -10,7 +10,7 @@ SRC_URI_TRUSTED_FIRMWARE_A = "git://git.trustedfirmware.org/TF-A/trusted-firmwar
 SRCBRANCH = "master"
 
 LIC_FILES_CHKSUM:am62lxx = "file://docs/license.rst;md5=6ed7bace7b0bc63021c6eba7b524039e"
-SRCREV_tfa:am62lxx = "4606f78ef878a640e9b7fd412a2afb0837057972"
+SRCREV_tfa:am62lxx = "337766272f5322fa2089215510dc763a0b004e41"
 SRC_URI_TRUSTED_FIRMWARE_A:am62lxx = "git://github.com/TexasInstruments/arm-trusted-firmware.git;protocol=https"
 SRCBRANCH:am62lxx = "ti-tfa-2.14.y"
 
-- 
2.43.5

