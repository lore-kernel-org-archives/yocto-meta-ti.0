Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76342.1797952337672186135
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 07:12:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=gnVVa0fT;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=NCpqGLnr;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMEo3Sm3864496;
	Tue, 22 Dec 2026 09:12:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=2nXiOlcnkUtiMRu8C4KOb72upkrnd8vj0Arn28id8
	aA=; b=gnVVa0fTk0JpKXq/HFKJGfWq+Hb9oNMtO4YqhN/0wiEQK1s/UorA3bZrp
	lszhLwnmp+mWP2qhmpbLH1SfhNPvFYNkU1AbKwad/bJ8Ta04ztmBTLuf4m3P6x8B
	bYusJzsYQ81MBMfOYquj2juaZoG5EJhOuzg2Yp0MPHfmhF007RKYTUEDoSxyUBXq
	XSvd7c+tNtcy6hscMHl73sKK/6Jkaa24+LUtYbLLGZesetaqOOvrfKgfSk7F8hXC
	/TWtXwtEQnnqzrfjc9zTrCPFqv9zF4k6l6epJYH2XukeMrIh4EXOS/Bm0kekeVMu
	NMsZvPyCsCRXjoAj8FIxQURZlCz7Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012064.outbound.protection.outlook.com [52.101.53.64])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jqmvjt4d1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 09:12:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y9xeEkIT6YAieoYcn0JZPTzjX6ADiOm16q2MHSjYYcCfuqRbaSOQH7LnruQ1I8qGR6zyM17zIbWCvq6jEpN8QqYfxrU8+by8kur/jqTlIyJHMtP2F7ia5MSG4VUcV8FqgKcQwC1zlsu644T/RUAftFydG7YJfRYrkIx+hR6uJxZubCm+M1nyu8GfadsLU51ad8mfRliowq57KJRi0d0LV21w7yIE+ALLMSefdGQZ4PRllyehRClbcxmq4Ef/3h8Sehz165wDH9YiCKuUZwAlQL4asiv8UgtqjDKiPM4oKsZb4otXezJ//JoN2XSBpQOPFUmdRgz/szG9iub6p0glGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2nXiOlcnkUtiMRu8C4KOb72upkrnd8vj0Arn28id8aA=;
 b=UbSFxLeZSaXzMjNBSBlvM7AcBpXS9j0szeU218BJae+X9IBtt+Nzffy+B49zvjZIB36XVkei6T4n4jO2IymhkIdTxEcrVAx8flSxuZ2dQ4GSr8b156nLlAXYMTe8GryP0SeBm+Dk8QAx0UqSpub4kt6amIdrMnuM4Xn2cOXka4zTkliuw4WXJUK1c6puE489QQPR2Kzx8B5RnyRybrbnRGrmUt1yKQTw81hAEV5e85YPTEi6nhkskpakfF+508zVOV7zns8XZ7kVfjvBfPgcY2sl5V97RTgHZMiQqLLDuy+TZtoRgPkPqsUbMmMgWFdUMVHtRny2BZKwzkmYQwQSkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=outlook.com smtp.mailfrom=list.ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none
 header.from=list.ti.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2nXiOlcnkUtiMRu8C4KOb72upkrnd8vj0Arn28id8aA=;
 b=NCpqGLnrWYLnA0iz/kH+nuaB2+dJa4xAbAgVZiBzueS667pOdLd88NrkekypgmgmqJ8uOCk+XQd0irT84bsZwC0sgqG1MHhubbb+CtkvSLEybaS3NS6GOqLHTd/pGo/LAov1PTR2fmCVzjpp0i5PJnDcvvP+uKh2EGqlpZQjD1T4uz/1gLRFZPf9lweg4KR9AQNhhEJaKvSPF0V3bU6nvJYtlRCxEp03NeCgToipQCLiBedmw83foHorOm+mfluLH7BR50EYHS3Ao/cN5ReFv7b5yRh/cpAitbKe7fHKgJqMEUi/CepY/lVuupEuiufvejpGhdsIU066W4/OM8O8/g==
Received: from SJ0PR13CA0070.namprd13.prod.outlook.com (2603:10b6:a03:2c4::15)
 by IA1PR10MB7514.namprd10.prod.outlook.com (2603:10b6:208:44e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 15:12:10 +0000
Received: from CO1PEPF0001886A.namprd03.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::46) by SJ0PR13CA0070.outlook.office365.com
 (2603:10b6:a03:2c4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 15:12:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CO1PEPF0001886A.mail.protection.outlook.com (10.167.249.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 15:12:08 +0000
Received: from DFLE214.ent.ti.com (10.64.6.72) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 09:11:10 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 09:11:10 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 09:11:10 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMFBAAg061628;
	Tue, 22 Dec 2026 09:11:10 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 57B0F9A9C4; Tue, 22 Dec 2026 09:11:09 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Charles Dias <charles.embedded@gmail.com>
CC: <meta-ti@lists.yoctoproject.org>,
        Charles Dias
	<charlesdias.cd@outlook.com>
Subject: Re: [master/wrynose][PATCH] linux-ti-staging: Set DEFAULT_PREFERENCE for 7.3
Date: Tue, 22 Dec 2026 09:11:09 -0600
Message-ID: <20261222151109.2408421-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261222150520.56466-1-charles.embedded@gmail.com>
References: <20261222150520.56466-1-charles.embedded@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001886A:EE_|IA1PR10MB7514:EE_
X-MS-Office365-Filtering-Correlation-Id: 49fdc16c-6a25-4b56-b458-08df603df292
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|36860700016|32650700020|82310400026|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261009223027099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: K/GJ58iXbQ89SKGgHqNOhhuO8kxsmU+7zxF6by5Q/uBvKWLG9Mtf426x5l0DVmbGScj66yPaW+xxnkdnzLqaGvCmJOSOF7ItWzhzC5L6AqJU0kjWtIjCsI3O1FV1XyorQXj17qrQ/M76HLVodvGFYV6nJhYdwPSqC4YFa7dehIRod1is+dGMPKB+o+dzXjJJlRSQSzJI7Njwre2xkFG1XgaBrEHvsoJGI3xO+OLBQIxNKKUd/pJdVXHDzhu6EHFWF8fHuJF6kuJb58QesEXjbq04pDsjq1wH7QtTniDekFLBtXXsMQ9PXHz1fEUXM+0CXQdgm317SIPeuD0XwQxWnks7yexrrwF2gBGXmitus+P+cXQYSy9E3pY8MQdKiH3o865L2nFVu7RzxwLkXBbcktNDucvpctRGh4h5YpuE15nK1Lt75eXDCjeL5MmwjhTfBbYDMRmTKs0G4m5uv3DKVDe+YBLEENZUu1g+/1qS5bIwKoYJjdWHc1vbsGNlEU2SFEED07yrUpLlkt6JaNA7VyHQdLCu2OdvD8aLy2v1ZuWYSxUwXy/Y0MjJYxBHYANY/oZUq8t7EYcGHTuPARxFZQnuzD7wt3WZn14imneowLIBpPGKUKsSesz/GkhAY5JrWD/LRt9rk4bO4Wh0Vq0l7Tpp4sAU4gVcrKHWwcIqbyTRXfCd/BPnAXnRn0zLkGIzcAqyDcpVeu5y4jZfD5H9rw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(32650700020)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DtDyziJcFP/q0HHYJxC0KWG4Y/K9IMF/Me8IvTqZz8TVAvGsLZe2TftRgLXc622ZBGZID4E44iXjusvOBg+mQL3DsTvDZ12RUaW0EkMKNxrYd25tEoz80RZpbiFEiYcHWFug0dkpW5+nF/8KMQrcJjFG/nq2aVZ6u0YDy0HTNkYzX1+5M4RxwgmD9GV+8w7m4BOwYWPlkMCup8Ux/+PjAwxT2R86Y0sDq27F7NMSlsVB9lFx+xBysQtOvKFeZd7fsuPFDIS7llbixlGYFKhjSUNQe4TCDAvO+jyBJfAQXAoqXsFqDxehQER4mRza4WwXcpz0VWPWFpJviJYIzpWman3tcVVGElg1sIpwpjArhmWuM1JzICvoFtqE8YWdedhZSxNMGMDtdm6bDYDwKX5bkT+a8GZMUpj5VBdHYdodAB4PdQ5QKEtjJ3vd2uj0GWqu
X-Exchange-RoutingPolicyChecked: QV96cBQck1fgiDEq/iR9N0tcOEf5ZR1lEbPBaF5Qs+34GZB7GNTypijAOVZiPLg1AjrAShejfrqxi7jJiQa+5RgYFbbNzsoyvfs+2zxNVPbaxAyL6Z0DKK8yALc72iYax9hakBIHiPYbRIYjKs4ufA7K0IdqnjJ3xpDHvJdsVTQUuj3VITf59AA0+mJe4TxXiBruvR2saP3qUTUksehNUUZw3bffuSmOXA+PeqiDC91oRO681ix9wlXAdFtzAuvLpft16tVKgXGhW8FIAxXCKeTTRI5FV0IINEG9ZIEjrIIKxo975lkmeRVTQwtZUcS1Pws9BlmN8DukSo8UKjrc+w==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:12:08.7605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49fdc16c-6a25-4b56-b458-08df603df292
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF0001886A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7514
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX/182i3TtM9CL
 E0NBtVyfEghFo7J7m93iDTW3igmCZFag+qiQQtwF1i0KAC8S3BFJokjhHHGO+RCreg7jIz2zBo5
 VYaf1vBp6HOgp1tSE2dAkWOKNJdjz0Q=
X-Authority-Analysis: v=2.4 cv=YLIKWhGx c=1 sm=1 tr=0 ts=6b2a934f cx=c_pps
 a=BYzTVJwijQ+wlo0xVi9Hgw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=pGLkceISAAAA:8 a=UqCG9HQmAAAA:8 a=sozttTNsAAAA:8 a=k-42gJp3AAAA:8
 a=ua07g4R5VrlwYZZx3RcA:9 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX1AwxsdvIegWT
 AybrK6qhHbIEI0udjGnQ8J4uzIfo2Oa2fXfqchFXSA26hyDCi4joyLCH+XP5nWLqA055shkkACn
 wMdC0jTjDXOmh768aUoRbO3CcLMwloj1tveY7/u7mP28JJBhq8+iU5VJ7bXQDyn6gyI42XiROlW
 1jBy0l9gXXgFZIDhg3baEHafUXjPHEP1EilxTvzl++CtQ22f3UAMyISimXva/xiHVODKMquCDGo
 aqiJ0XKTkqAmXNwPCtkLq8RI116g6hyCk6Q2DOJFmEcvYTY4yksQoZqzpspcs8h8gDQcreoNeYe
 kRmz/8xjZ7UowKAGM5OSQ7VVHPMDeH8142w5WVtg87UW/oHbaMYGmFQun17Hikxmn+sjgiHPFjW
 kkfpT5kRkwSbl+G5iju1weSCHrqoHp4ODmfRrD9tAmgbd+lz+A1VMvcmt4XEGyTZ/L62JJdTRW1
 MNpvWme9vS7u7sU+iJg==
X-Proofpoint-ORIG-GUID: iKkAMHU5_SrUUZOPhCaUKAw4k1P8e-gE
X-Proofpoint-GUID: iKkAMHU5_SrUUZOPhCaUKAw4k1P8e-gE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 priorityscore=1501 clxscore=1011
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 22 Dec 2026 15:12:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20662
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261222150520.56466-1-charles.embedded

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
All patches passed



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master/wrynose][PATCH] linux-ti-staging: Set DEFAULT_PREFERENCE for 7.3
- Submitter: From: Charles Dias <charles.embedded@gmail.com>
From: Charles Dias <charlesdias.cd@outlook.com>
- Date: Date: Tue, 22 Dec 2026 12:05:20 -0300
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 1399500e0b139f040f89abd8b691a4ed1835205f

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: ae7dc3d3171ef2ceb632ec2b4c812fff5d5fef74

Patches
----------------------------------------
All patches applied

wrynose
=====================
Summary:
- Patch Series: [master/wrynose][PATCH] linux-ti-staging: Set DEFAULT_PREFERENCE for 7.3
- Submitter: From: Charles Dias <charles.embedded@gmail.com>
From: Charles Dias <charlesdias.cd@outlook.com>
- Date: Date: Tue, 22 Dec 2026 12:05:20 -0300
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 1399500e0b139f040f89abd8b691a4ed1835205f

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Denys Dmytriyenko (TI) <denys@konsulko.com>
- Commit Subject: layer: prepend github to MIRRORS
- Commit SHA: 43bfedef6eca53f170a3037ed92a4e5c21ef5f7c

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
master
=====================
PASS

wrynose
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
master - PASS
=====================
All checks passed

wrynose - PASS
=====================
All checks passed



