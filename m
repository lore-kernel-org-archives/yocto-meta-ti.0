Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12275.1797606748671353360
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 07:12:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Ms4zL0kF;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=FkH+hJlT;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeXY61035867;
	Fri, 18 Dec 2026 09:12:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=beeedaK5/UFpmY8v/xh5t8Pjc7v57aNtYSI+zlJIk
	H8=; b=Ms4zL0kF8hbfpV4SdzV1VYq3pwGR/6+bCEhwy+VOABsJU6AieH/joJauw
	EIJElya0vmTi/zcLSR0COxftGxSTSp+/ja2+iED4ksdY99son4Sr9Eu17JMOC8cD
	2dQR9HJAR/qPl3axon8lOiWPdzTxZGIoSZzJg4w5xInhGNoJypMTyn+bsCgAjiNJ
	iJEhJQdVzVY7NG45PrXiMI8DQtH+YhI1lb4A3aNN0WSEWnCupl1Zb6tTCSKG8B+x
	tMqRTOqzZcv+r7afEjyOK4vGRG2Gn1mpvYj1xsztHJvIx3dRWextET3xzxs0pgc1
	3pNClU5O2GDfT97qOnlWMOsSQgDsA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013031.outbound.protection.outlook.com [40.93.201.31])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtrpksp1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:12:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yd38SDS6xOTs+xc+D0N7AiKciUIfg7e7sfNE9UD3TkvNbMSTLsaGftofmMiD7GuXRukIWO03Ik//FTZCy8xWSI5yS2SjfJkL+5ktcI2uq5VM5gWQxs9bnCUKtziA1/17vwqD5zFl5t5+MWM/nmS3QWo3G1gKR/jc2/59Yaq+vAanvWqx08Fchbef0AbL3jRk5kOqx/VBBpvgCdOcKGdQ6D/TTuznqZz1wG39+jgmIysjhnkZ+u6s2CIBPuV/qKXfOWw/4lMoE8pd08xUgErTEb3GgzXJ658PRzDVJ4Ght5Bu5lo9EEOtKCeFlf7Mjkkv6mNaV7FYhozIG2w9pSeEaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=beeedaK5/UFpmY8v/xh5t8Pjc7v57aNtYSI+zlJIkH8=;
 b=n6G6SPbnNXWCaIUQpmbQftmDmw4eejKa9hK0ec4jQvxxJJ96o5B2BpRtT2CpMWi7I7GMveNYxEqo8qOWhy8m8Ot6pfTy3HbM0Ghk/vCQ4XaxDD9QT/76irSmIcnGD+e5fNlv1hjjXg4gnVY7VAWJj+kynhpvp0TF/qb7zdYBl35GkTHStfrrqbIOyKqgg3RgnSGq54QU5FHRqGKntyQWV65RdhfW0Wx119g/cidfZTXmiZZn2gO4tlBy2qNpBsRAkYBo5VCD3lQF1taZQVY6XYNPc63gagRdxrbVBbPt37rQvzQPdj/axhgEmSvqIpFi0r3MTnVt2D8XcQp0O8r0tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=beeedaK5/UFpmY8v/xh5t8Pjc7v57aNtYSI+zlJIkH8=;
 b=FkH+hJlTvkFbPa+isDtKVfC8NmW5BcWEE0ZlhOf62E+q/kOjKyMh56iGUe7I3plgvv9c5HgNrCuwl3fPpWtseQmLjGmUEq4Jyq/rGbQkAs8GRxCekw8tgun2lKT5As0K9yaFq0GAS1fChjzz3ehrRq8VaetYj/X75r+nccFpUGpwN4lttoLoncCRzv+GVbZCExD6kEaiccsAakNMfdp3KelqBn96qt1Cf6bt5e9aLlnd1X5kAYRoQM3MmctWdUPLSKK10RxV7ayJ0VmAhRCigqVFML5kgD1ydp8fY4mmPBQHHf/SlvmWsJ7juynW2rnzn2lZ4it/C4737A/tBUnqWg==
Received: from PH8PR07CA0035.namprd07.prod.outlook.com (2603:10b6:510:2cf::22)
 by SA6PR10MB8208.namprd10.prod.outlook.com (2603:10b6:806:435::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 15:12:17 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:2cf:cafe::46) by PH8PR07CA0035.outlook.office365.com
 (2603:10b6:510:2cf::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 15:12:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 15:12:15 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:11:13 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:11:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 09:11:13 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BIFBDgi3747372;
	Fri, 18 Dec 2026 09:11:13 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id A97B09A9C3; Fri, 18 Dec 2026 09:11:12 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: LCPD Automation Script <lcpdbld@list.ti.com>
CC: Ryan Eatmon <reatmon@ti.com>, Praneeth Bajjuri <praneeth@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612171609
Date: Fri, 18 Dec 2026 09:11:12 -0600
Message-ID: <20261218151112.1718368-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261218150840.2232260-1-lcpdbld@list.ti.com>
References: <20261218150840.2232260-1-lcpdbld@list.ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|SA6PR10MB8208:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f19a352-b142-4584-586b-08df5d194d22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|376014|82310400026|1800799024|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: 6A8nloLzpGLqmu27I5nzRXTUTVSYOAXWRbqcapC9Sho7KF3d3tKEzaQUSYjbGa03uYn2XAXQMhQ8qO12OyDBBhMx/ho6LXou2Hxf8RoKbH3RsYpc8sQ5EzN3YMLzKi2yu7xFhoTkKMi7QiWtWZQje9xCDODO/vVfmdc5MM2bVfIy5TNXjDAqbYf/WGNq+RTKEGL+6ThWLyCHXbvIP1OEiznfXPRFm+vVTYJlnVNwKPHmkhbV5CREUSZWhfUbuXFwQJDlikJh54k+PU2JVAc21EOo57iosdwDFzKThcOxTRn8MT2Dw8427IwolWTSapCObzMaZVwxAn6o0Ka678iYOnIXdTCRCXhoG4Bb8u1utlFmIBKozu4+cD29pOpC6k2QTeIHgWyGq8cQsDF7ZGb/BZb90g1c0I8RpdrJDyS61AzYXlCFw0nhzEujp18y7Et386UM13x1ZBk3uPev2zOOQ/q1bWij91cGDMJ3ycXeH6Ag6UEh3+9AJ7l2c1rDLtyIG8jl97sMrBiavpLeGne9H6qdYxtsIjmX7MLL4/IqGG9wj0QPw3ROabzcVvqFSn48UxfJMuxeF+uL8IZ4bIBtpez14UYYDqMFwwRcwqw/99LcfqRslFQCdKprh4dAX1H7bm1KRVkiQoSam9xG0Nv4cFSQMFeZNJXrjNly5XU13FlxS9JbU6yoRkFSRez7HAxJQgWAE+iHnaTeqca2dJovFw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(82310400026)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: a+sy1iRgCDYDj0AL82CpW+dywcVnedh6Os65TA4VxRCThbdk51O0iSTMhaJsyIKEaQRYiyIMDcSFL5/Vem4nW5XP7/2TWCIgsxkmNVZ4wNvbIR0wwQAPXtXxyC0b1yPVhO4y7elcoyrkQZtfMdgCSpwmTo8VC9nN3b0eWV9Z7U/dhMcp97830GkVjYtL/PLiwt8B9lLIlEVzPHtcSoYt+wXD7318wFM0Y25cCfZVnEoZlmIEKHxnXtMy9EpePMSD9C9nhRWKwl/f05OdWac8UauZFL6stnHqwFd/29kDitAXvsIP9/j/K0fZtP/cOg3npe2aZL3kyl6ZqvnNmJhb07c4Z2gf1NgC6Q/oY1wbZSpKDPI7FnctaELFnZug4R5jmiZOnqnYtzSaXOdXFY7xHLneCNoH/XEUE3wgSyKIvvSbG/7H5TKqrSV+isnlmV/r
X-Exchange-RoutingPolicyChecked: XU2RQxPIumoZ36RS7C2PPsGdVvYyoQIwk1QOc8XVix/X2wkQgvLNk21USvL8enlMYYxjXC9EfCfEEl5qyODiVwzoJXqhDbLgN22DQm9sA7lDdjYlSsF+SNeFib7Ha+8MmJKyk2cXluDWZrfO7L2pto9VsmrzLPSrZWS9bqibkoeDv9mpFm48NteTHvBvA7rmM1UOxiRuE56pGS/OeVJlAa2GcGPOBEeLRKni/ShWc8dbfekXi27ppoy8PnUvxUTJNORowOHSiCuDcGYgIkSSc5/NgISsBD58wiS1LcO777TGz65Gf+YYNlfi75SvOc+yPRcYL3x2LM7w6pe4zOZjoQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:12:15.8638
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f19a352-b142-4584-586b-08df5d194d22
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR10MB8208
X-Authority-Analysis: v=2.4 cv=JNuuIMKb c=1 sm=1 tr=0 ts=6b254d5b cx=c_pps
 a=7NCjPUurWbS4kF9YcBnZ4Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=J4Laa4b4rREi5rUUw7oA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXwfoLmhZ4ASbM
 ZDQBj+gTRQmFjsQyCgY2u+nFJoEJZ7ofKhhGxFosYSpTcTyclrFz6HBRqavyxwBO8w9s+Bpk70l
 s0GBtC2dONdXNVyGnf62iamRJUve2mI=
X-Proofpoint-ORIG-GUID: cXS_b8Setkn5oDhpe945s4c5S6SCJuYK
X-Proofpoint-GUID: cXS_b8Setkn5oDhpe945s4c5S6SCJuYK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX+ey4lDRvj0iQ
 lPiltJ2Tsj9eTK5es3bMq7XpNgbzYXwU/3PIiTzUJ0Dag925Fs8h/pOoxXbqa67wLE+Nj7YM1rQ
 29kX9O0/qSTkqGG/6gSQsPMR9mSJzaQoYKQnp9WR7zprMxCdIe8b4kAAQ8XKN3vJ5bqoU/mtkK6
 kPmXj37qhhYFoOhaGUimm5LWFSRCJ92Qg6xH/G64Mar3N5bPx23YRagdp1l5pQuAkaPaIzFMeAT
 GolPzIxlCjLkaAm7YvO92X63KyHQtnWonDEgBbKjfPoikgO9e6URv+N2O3Y/2fl5Qc24whdt+Qw
 Bw2QUp7+IfEJdAcqu8vpoh1hmWMp0Etg9czlxTLqu+JJLep/nycvbIPcRDOiw8MF+rGzkpf5wKC
 d8z0n8ZTWu0/V/a1sswLTxU9ME65/sHt/u6SdL8YVsdjiotJjjRqb5OaAhdSVuuEmCImWOhJ/9l
 QOuft1uK+YYpNt9wu3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 18 Dec 2026 15:12:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20658
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261218150840.2232260-1-lcpdbld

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
- Patch Series: [meta-ti][master][PATCH] CI/CD Auto-Merger: cicd.master.202612171609
- Submitter: From: LCPD Automation Script <lcpdbld@list.ti.com>
- Date: Date: Fri, 18 Dec 2026 09:08:40 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 8850c461fd2ba3267aee30969f0f782d287f169d

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 7608a058364065c00e7c6de40b99fa1413c290b2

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



