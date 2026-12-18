Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12450.1797606559375529293
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 07:09:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=LE8G4FBf;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=HImlJ1N2;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: lcpdbld@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeXXe1035867;
	Fri, 18 Dec 2026 09:09:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=rzt8RGU+p6oRC
	7k6wFVi/c6fsCBBW5JP7ioCA6T6AR0=; b=LE8G4FBf1ZBSbRasOdrYi2yoopqDT
	LdBNhtbNvC97j8mh29we/+dDspl4GoK79b3Ui3ehDzhMtXlzSdXi7Rn84+S3bS6S
	rUqjvzHADT/nN8Kv3q+odeSs6wZ9v8sQG3nh4GL3fQ8iA1/MRa5ejEk06I57iZxa
	/i4VTMLhXoql6X96Iu7VqAxS/bmH+zxjYJ5wWnzBX7J4xjwzW07rpMWaMJPmgSrV
	5Gcj80hS8rHUodKOon1ickMmpUcFdO5uBHvPqJB9oe8519B4EzBY9E8lsWq2+g2Y
	zQEIfXiq1o7k/G5Xv826QkTHiQU6RLcd/4vr0zYAVf4/9r+9HSndUvaYQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010005.outbound.protection.outlook.com [52.101.61.5])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtrpkrym-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:09:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y89a3bNkfuTKsY78NVEhFS8Cr5x6vic6hZyF6T1QE78efvajwmBuS5s5nRsASVHSJMSCocfsxJs1JD0J4vd0EQA7zmvMU01AVfzgypSowLwiKv4eV0AhOse6Ft5OXLt4EaEJm5vpY+PznBrFj35lJ1XH2oiGOGwUp52h6+XEE2y/wf0/6EYbNagWpwbyIc+E55Cfc/mKeog+6nmRdyVoFgjTVsIWI1jeOgwf93yE4rRUiFgnEs1ElSFgBQzA5rh9n26gQOxVBOlONentqgARiP+wX5Ze8N7f/stH5/7XvdsynvskPcymUirlpVOMDvZdgIUooGiHRVo0B50+P1Hm8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rzt8RGU+p6oRC7k6wFVi/c6fsCBBW5JP7ioCA6T6AR0=;
 b=aDJr4v+8CdVnBs+12h8U86wXVq6XbB1n7yRwQB7kBAZXy0Rr8WCY00bXBnshLAPgVfKZS3aYRKBzmABIJCC3kN0WjPornpHsLQFVpSX08+zUdysjYwvfnLKiNYLBY9Dk2buT73cP+QrHpxIl3HQ3Po4v/P1fGiZXMiWnC0fyLyRq9HH2X33PlCvD+ZtYqv+cmBCcRmoiFAFC24ZO5gs6/+PxkBGVYE21NJWa+xCrYrmRXZ3317TqQ3KiWvaMPBH6oOEQhCpp1lAdk2SbosNCogTsNAbR6bOlWQYuCS2le8bOa0otYCjvEbzDyetJcZIenxOjadrQw6HoP5CcghVcqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rzt8RGU+p6oRC7k6wFVi/c6fsCBBW5JP7ioCA6T6AR0=;
 b=HImlJ1N2W0VuW5p+WRdGyetYdchnu2/gnj0Ycppl/bzi+yaPmP+Yv4XXgMbbltni7JdwjSKNUea2ZqKEEn5McUjv2N7eY8MVhmgu6f7cyZtN5dwHu40hJZbGzpePojvl5Ulb7PrsFxDEODpwKdO0iakApLkgxC/n+rF6Sqdu3SSb82Csh6bvIR/F0NGaOdoG9gXUeh0Mo0QcQ+fhzX2P0/sOF6476P8ilgFbZfZToK96ZZ9W0gkhOu2u8000FgxZjxveu+/yLmUZSafIVypoGdjmvehBWjb1VHxPhsLZNC+t+iJMP/+JrhErfM077xm3xy7Eat6/I9f14MXh1OZnCw==
Received: from DS1P223CA0019.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:44e::11) by
 PH0PR10MB997688.namprd10.prod.outlook.com (2603:10b6:510:384::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 15:09:15 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:8:44e:cafe::1b) by DS1P223CA0019.outlook.office365.com
 (2603:10b6:8:44e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 15:09:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 15:09:14 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:08:41 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:08:40 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 09:08:40 -0600
Received: from fllvdckhpci102.itg.ti.com (fllvdckhpci102.itg.ti.com [10.64.72.97])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BIF8eHx3913905;
	Fri, 18 Dec 2026 09:08:40 -0600
Received: by fllvdckhpci102.itg.ti.com (Postfix, from userid 60899)
	id 1872A136626; Fri, 18 Dec 2026 09:08:40 -0600 (CST)
From: LCPD Automation Script <lcpdbld@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612171609
Date: Fri, 18 Dec 2026 09:08:40 -0600
Message-ID: <20261218150840.2232260-1-lcpdbld@list.ti.com>
X-Mailer: git-send-email 2.43.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|PH0PR10MB997688:EE_
X-MS-Office365-Filtering-Correlation-Id: aa7752eb-f291-448a-69d7-08df5d18e12b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|82310400026|376014|1800799024|18002099003|261021123027099003|10067099003|261102123227099003|261009221227099003|261009223027099003|261021121427099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: ARvLC/dWREjx0uaLOufw70h/rTua7OwmL24rg30Z6qbuaob8jTQXP5ydPtPV+3PUKmOqCU1h22n4fdlloohb5P8+ndiyntag5WWc5JUgZ4qJOQ6Y7TtKBFI2Z+f0JWRRNUcpuuJgdUyOoMqSNnoQ20YN1wigGgMOJIE5WvK6klaBQMpBqZG/y3zWV4yANP0NbiJe0GrUumGLU/rXRKXl1Q1l8MDgs2vze2sHq2K3Y0S2Kp2p9a62cYICeWRm7X+jYMFRsGrJCMtD/knK+/hWd/Vf+Iais44xGV/tPHXsO5TSGIBnqeB3xFwoKaeuu0QNvm6GBh36ZCS1E0ufx0DLS1inCU+wZUB+hA86LDG6RNkknYlQbAeBpj5NEMQkhWgcT6eQrt4nbgTh8LUTfOmIJXoiZLdKXweWSGrjbau070rhMifOkxuWOknDFJd7DODSUImi2mEtrzobs318tu6pxKVRc8AiRlJUdZEY/UpEde1pQjQ0NAvQEykn/b30RzSmN6dzNAfPqAoDWk4chKTAdBp6DRmpT34PaeVAAbbpZKBXyE4a4Rv3WxPUZZCBJ8smFrWjfDf3OPcVm7WyaYMnmpzkmuJNafbZqoB7WY1a0mY6oxT+lmzyz2jSPvjA0a5T+v4vC5eW1E6sORZ1p4rRZwChzcZswMspLXWCsZJHiLwr/D4sHIfJ66p85bY2Gti3hxM1XVluU6BoP0hHQS6SRw==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(1800799024)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(261009221227099003)(261009223027099003)(261021121427099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hZsdAKFR2ddUnDBeswYHmJrvd0PNCK+5tEd5vcO6hGeIJOOYaxaoYy65EH7SDNVDngKDg9MrqHxGdvZa+S8CZCLcvDWPzaxO7GHWISuBH+m11VDymzQYb8hQdo3sAH+hxuADvbiHFz6JGEDge18HaICHEd+x7in88VZEr2Bgn/6iTw9tkIvdBYE1os52MmdgzXRImbbNIES2OOQdSUFLsjgvLPFwFiJaeRraXYeapPrrwuB+3Re85ePrA9nr7yLhBEsaIG2QtSTLnWtDa5eh4bAXOTZmZY+2ij6g0AGKpl3N7Ch7XjeLRWP9H+noFL2OPQAEN+38aQLr/mgqQSM8Ev42Ixy9dSUPBHkz/oMPrNyCBzWRtupfhOfbslSBzyYXSC/Q8wmMx3EGHKxSVMS6qHCuIkCrWbZaRhZurreTJPJzUr62sQzRx+wQRQ5X4lhU
X-Exchange-RoutingPolicyChecked: c6aCtxohXLhM/3NPcv5uHKYhQPDkPb9MM1W+JpCU3zKtZEEiCSrj7y8TPlf87AwhKQsLt2tshP6nMaGD9FKVZnjnOC7mSfBBrERgemdHb8PqmqjeasnOBrVI6YVwDvVzeII0S1xJnrw3iygUHfdCxzQLiH6rsyunpRHU0Bg2yrDzcymIeLpWYh2HwE3dDze1movjRfgpELD/4tDv5RyzXz3CmsVpTLRy1YeCHCgTvU6yoc4h1Y+pNl6sPPZ4PGJDFr2gwoy2gXpDAfbdT5e8ZHirVNkE0mIfyE0qdI83SDjxX2A0gdjqbQGr/kUUfMkBBBuSGDXwG653Yx5jOJBh3w==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:09:14.7324
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa7752eb-f291-448a-69d7-08df5d18e12b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB997688
X-Authority-Analysis: v=2.4 cv=JNuuIMKb c=1 sm=1 tr=0 ts=6b254c9d cx=c_pps
 a=FYyDd4Hx0FY4jkPLXAZhlw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=f7IdgyKtn90A:10 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=NEAV23lmAAAA:8 a=KInUy-sBaZiWula4JHoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9dWWFOJogfds
 6Wve3W8ZC67+DBFVZcJMlggIFxjXfBWrx54bFjbG80n4NPkkLRGjNAbUSPvGv87X+YJtvQuylE+
 AtOS2dzh3U3gNk/ZXeGNscCBJIW7adU=
X-Proofpoint-ORIG-GUID: dZawJwKP_JWxCkwKNov6ppO2ouo-I5MT
X-Proofpoint-GUID: dZawJwKP_JWxCkwKNov6ppO2ouo-I5MT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX4W5fdn9Z5oDD
 f/+NSKN+eIQyciyRI+isFjkKJB63W+udiHEwLYAur6gqQ0dief0Q0M/Wa+/u6VjGdIxc3PYGBdz
 xmhOtKaZOr2H/PzzJwNWPsI+GlUs92K91SeGsEPEkEHn/q1RrHF07Me4FfpJNmxc1pKQ2vwkc02
 hMm3ZZC0i2tQuE229cPQP4zuYpMZ0YPz5Zi4ZaRXBeDEuQ7S8GpAPAJAfoU12a86bo0ZIrr04PY
 kVKVkCkX7wf7xxI9Roew0YBwyZAn9lRJxtsd7gVglm02CTruP3VOulMp0A8+g9x+011h0eRRpTy
 Rld/VswmuJ3fwpz2HbwLL2BwAW0ZFBcZPCJLci2BzY+Zoyp2skM8DilpGBFpp6YRJ+Fo/hv3mkQ
 d9kUbwdJR9ITL1mpcHzniOvMO+t5B1r9mQPs/9NVEG6JdYJp9JunG6TnEBtdcvLjvW9yV20ulel
 B6z3fGsi4sPqlisbtvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 18 Dec 2026 15:09:27 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20657
Content-Type: text/plain; charset="utf-8"

Updated the value(s) for:
  ltp-ddt: SRCREV

Changelogs:
  ltp-ddt: https://git.ti.com/cgit/test-automation/ltp-ddt/log/?qt=range&q=464588b87d136040042ab7b4d5d8a1bae8b354f0..33609d8d65f2ed2c09b2993974e0f6303ce7a239

Signed-off-by: LCPD Automation Script <lcpdbld@list.ti.com>
---
 meta-ti-test/recipes-devtools/ltp-ddt/ltp-ddt_20260130.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-ti-test/recipes-devtools/ltp-ddt/ltp-ddt_20260130.bb b/meta-ti-test/recipes-devtools/ltp-ddt/ltp-ddt_20260130.bb
index 0ad5b606..0e18644d 100644
--- a/meta-ti-test/recipes-devtools/ltp-ddt/ltp-ddt_20260130.bb
+++ b/meta-ti-test/recipes-devtools/ltp-ddt/ltp-ddt_20260130.bb
@@ -11,7 +11,7 @@ PE = "1"
 PR = "r1"
 PV:append = "+git"
 
-SRCREV = "464588b87d136040042ab7b4d5d8a1bae8b354f0"
+SRCREV = "33609d8d65f2ed2c09b2993974e0f6303ce7a239"
 BRANCH ?= "master"
 
 SRC_URI:remove = "git://github.com/linux-test-project/ltp.git;branch=master;protocol=https"
-- 
2.43.5

