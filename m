Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23014.1797520900866896064
 for <meta-ti@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 07:21:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=khYbg9g3;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=f/0PjJPI;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFAnaP2465062;
	Thu, 17 Dec 2026 09:21:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=kB9fL4PdFHm0E95VpAHT3n61+sR6z5T1Z/rLcT62z
	y4=; b=khYbg9g3q9YSDDF+bBjPqXb4t9T+++6idOm7FnLOKOuiBpW1tXrMK4F9q
	32fYLDxOUFHzlVUhridC0n7pwW4DWtS3b1ad7/ayX3bpseaS1FrL8ox4WeBg3yxQ
	b7tneHU9OnOARD5IBStqIZUxueaYo8gp84GKxb56uDkCBxdrPGt2LXfhlbDGOcIO
	5he5MwIGkBj5LVQTEONo9AZvbk+H3iyGXxtJDsSrFPePS/IbKDNQ2jwFx/VXXmqa
	XI1z0D8y9d03mdnKp/TYrZnulNDv/SBbXOlMBtmAh82pOLurBJz5XGzWeGMaiXcS
	ZawEHGpHQE4V0Drwh2r9UaA12Htxw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013055.outbound.protection.outlook.com [40.93.201.55])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmfgts61a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 09:21:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qym6QbxNnOmQQUxmn3kHQmZ5a/lEodrf8yFzMXbpz5LUyPEySyCOWapfU0mi3Y5IDv7HcmHEFFjod2BRfx6TqlRQCnxjQcqg/HcB66staTX/3rV6+QAemCQ8ue2L0BE8v+g3K64Qs7RjW7AzrXXejYodNuchOdQGi8LNuvTPay8OUepugTQPQeyBHydCTRLWQJ5i2c+WqtLBqrVFzT4DYkeaH+JjDVz1pkW18WUWSDjKOUXkc7rNcBr3qmaCzOQxSkVMqiSrywosmw4625/ez+iohEBZsiAHtTkQoEyIfS7JLlZ17fpQHVjwwtP4e2YF7Y/PX96PI+oJ0mghfX/hvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kB9fL4PdFHm0E95VpAHT3n61+sR6z5T1Z/rLcT62zy4=;
 b=Jf4vZUoq7z2kJJza3MEKpoSrWJIzQCnGXEYn6+JmUPyii1rdnFTPaDjqlO5R8K5eUbSJMxSSkQri6/1PaqB9FiogePcHp1H2ZrASf3nTdR5lVjEMYmc5k6TUKL5QgpbFYXnvE2jGuXJfOjE79pM0GpXlMD9bGPKMQbpfVP/JzaQuSi4kM9iyf6CHFZEajpXq+loMgljba17jJeA+cabnSvTg6kn9BBop+36Cbh3MUurxBAe8muLYxe65UHCQZs7XoSH33kXO/5oYJUJUXO97ujqHoFGMnEDiv5Eb0YLzhk8BihelQA594FDKlwNjCGNtsR1aAmGn3VAhntPbx58MBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kB9fL4PdFHm0E95VpAHT3n61+sR6z5T1Z/rLcT62zy4=;
 b=f/0PjJPIA0vsa0UXW2HHMWgAQeoD8LXRMCbq5dl8pBA2kwLNDuRh22wDG/9edYE1H0LofMaPDdIhuHFloRG2qtxLvmai0Q2IG+LcGF+/RRH0KPA32O+QY+92ggQv3OnADVWmLlDZDbNiktAGJbnJqpD/bVelYqJjBRdxV6vfyymDGUb3494LGuYg/PhoK3P8nwcWUFl6OEwBUepc5RcXbG1oAaPhxV6PvIwIJ022twsSmGaPyZNvle6whmwStS90zLkOkSnBSmFtoGTh3etREjPMH9m8E9RJwYzDA/r+07MCoL5251QIWt2X3skyEHSPjealh3MtQ9ZUkt41h6abig==
Received: from PH8P220CA0031.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::14)
 by CH3PR10MB7960.namprd10.prod.outlook.com (2603:10b6:610:1c2::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 15:21:34 +0000
Received: from MW2PEPF00014674.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::16) by PH8P220CA0031.outlook.office365.com
 (2603:10b6:510:348::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:21:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MW2PEPF00014674.mail.protection.outlook.com (10.167.249.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 15:21:33 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 09:20:56 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 09:20:56 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 09:20:56 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHFKthS2766279;
	Thu, 17 Dec 2026 09:20:55 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 3AC0D9A9C3; Thu, 17 Dec 2026 09:20:55 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] mtd-utils: Remove SRC_URI changes
Date: Thu, 17 Dec 2026 09:20:55 -0600
Message-ID: <20261217152055.3119066-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261217151604.2088707-1-reatmon@ti.com>
References: <20261217151604.2088707-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014674:EE_|CH3PR10MB7960:EE_
X-MS-Office365-Filtering-Correlation-Id: c271b686-3c13-4de0-bae1-08df5c516f4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: S6yPTfpTCIrE4EUhECw+iRaBvBkT2vXFvQUKzRqQVOFtGp3/uaDMzynISYxN1i+bvUvh2YceEBZNPVO+LNFWMvfBI4qEEj3jtskrlUHu/A4Yby/pofUBEcL8q3R02seCPCfkgwkujKAYSPU3bvpCEh0viRQaUByxkZnh39acW3/9UDcMW/fv1X35B0bx2J/VLb7k0YqQ4V7AiBLG/ObzBj71X3s6i1P7uZ+UwPq68JzaY2tt3xIb4We0Ggunh4fQ5Y5lPAEv7X3wQdOFU0+zG5XF4tMBZp0T6Iue31cIsAyEdWUbuA3Ps8Tq1uj84BRvI91JTGs7BUxd+oIhBrc70efCfRj0c8aAdslxFTsOYJ4RqHJcrUStzbCSlQbTgkp4AypjsaW42w0tA2il4HnMpx1twotfhEQEKTZ33BmyH8V59o1WGqim6mTkcYlDuIxH/TPjG4skGT/P7imt1+2rhQ877g1kJWG9VVzv3akbBupU5tmw0w8XJiHvDquGyUbx8Sks23ValVn7eMgJmbsPRXGS0hTSAFAPbEVI1SnfNyXcJfNV9F/Rc6dLp2iJOASiVbegGCMdA2BZMna4HqNQWJi2Du/Ks1mDXmlu7bOK5jvcecUw7mlY/LdaKWhqJLa3/DqSmJaUZwrbCjHLxWpzge8awU2jU88p8FyXuTbLezlMOhH0B6cA7rGMOvTlCeN0U/4wks+1IaX2kCOoOhuczQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 92L93wE/rizBHQKlfpkI+FCTc/zErck8aMKNcwXvSMteXdnMU1NenkKomgbPsGv9RHX5/z8MVIH01zcNJEiiCzdy+l0P2qgiqE/XHkW1d+trNRn5wK244dg7mXmZj4Nt5tX87ghrPK2XyZDA1F5fwFZNsYq0WQvyDw64+TYsnMEaGSMC6byInJ1KkoCbN4xxyQQRgQ+0ibm4GjGIJHc2q9vioen3uT4EFTPnyWekwMWyL+Mys7XePHs0fSftGcbgGZVR2XlT3oBIJZnX6CKZUt2XxE44EC0t5A6mxl/6fsjFOMBw+iV3qHjQFyIhGx7y9me6jDco+Ay67hV1/8nQmtkpGKsWmyDzBtbc1UIvXfh7Nuaqa1qZau+qIHfCzrntaLEQkkKge1uAS9LjsAGqq8k309NMOq+1iQ7WxdUaysYERxjeUTb33eHLqzZm1s6m
X-Exchange-RoutingPolicyChecked: dVwGGE9KLQ5eOY006N3fqU4sfE8Hvu2pfNZHirSDdsaqN31GGRsBqsh72ZB3HTEs/OUgT64FC9l7bxNPtgxoFqSFwtgoHwvNByacF/EHzCm762zVv69zckt9muYTu28AwduYlE1Z9KRBW2X9kbpLoIqhsasVqXWzBhlj3QT3yvJgEc0FnyN2Lf7EUuTxYV+s2uoRLKe35J2EDOzEPcnLpNcmYdOwFbGNfy6jQca7TWRVdS3MdkOZYdAEKTz6BXGmKPE+D0q2srVxHqIEF8N7GaiKlcTbk2FWdd9Ma99zJb4X79bfaLiAz/ONZpd1ug/rYqdwsvsF2X+QVjVc3YTDIQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:21:33.7907
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c271b686-3c13-4de0-bae1-08df5c516f4c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW2PEPF00014674.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7960
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX1vrvu4FLdVnU
 DwhafVYjDwTJPZ1IsV3o6xtam/sy+vzY37q73mcVCK+Y3c3TtKxjErk0WbflEmUEEvzeQjikaIL
 /eLXJlgGyrC2WGJ7GzjKQVdfyq7+FxgE2n+K2My5vTN4DR0YE3Zr+n32PEaudQfDLmLschEbEsG
 yyCT5E3EMW6uyon/BlZ3pSReJXC7NRmUNn1xhpgVV+yqKPpbvdhnCuex+UYRCzG/v1oZuQ1JzZK
 EEUF+F7gtfyiLlTcD6hhiH99WyjaWOiyrG0A8jLqAGYwe7yQ9M2+DmXhzuwriBktNBqba8onHmH
 qnVC2b0fQnlhZx9/lQEIVAfXtn/hncnw6YIJY9lUAcP4uEOt0sKo8ydpIxlQwWZyS1OqTyDQBRN
 wQpjSm3ddR8g/Pb8LpeXRAG1eeO8OsS8wX4uKPrWJ2JdH8t34P36ajnss2g4+tG3qpvkFuO6el5
 4k8AWeqHepT6/o15kzw==
X-Authority-Analysis: v=2.4 cv=H9VOUOYi c=1 sm=1 tr=0 ts=6b23fe03 cx=c_pps
 a=lT9N4OFqmOca6tf2P0aJdw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=iJf1eVBrg7zMaqIWTKwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX9jH/YRnHUVHU
 sgkZ4St4aFLN5IVUenAlMkbSW60Z670MbHm9/byRsNexz9cBnN8iQ1CAE4k3zmThbZmQyX79Qed
 oPhCejkJoi6dyQhcf8w3StLd7Rq6GjQ=
X-Proofpoint-GUID: jmQMkJEAdbMnv1RMrePEFE7ubddFhqd6
X-Proofpoint-ORIG-GUID: jmQMkJEAdbMnv1RMrePEFE7ubddFhqd6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 15:21:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20652
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261217151604.2088707-1-reatmon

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
- Patch Series: [meta-ti][master][PATCH] mtd-utils: Remove SRC_URI changes
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Thu, 17 Dec 2026 09:16:04 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: ed864ae64d67d60e2fbab0b47267db6dc7d7eb3a

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: mtd-utils: Remove SRC_URI changes
- Commit SHA: 44a88d160c6f0bbee0cae39aba98dbd77d099302

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
master
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
master - PASS
=====================
All checks passed



