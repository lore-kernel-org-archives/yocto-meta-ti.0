Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102717.1797348993247572827
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:36:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=O1owd35R;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=nhsLRAnr;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFO0IS1042729;
	Tue, 15 Dec 2026 09:36:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=R/+Cw8nI4uzP+j5zQwNTioUoOBme946OvTpZLyok6
	OM=; b=O1owd35R0x2/+EittincmZChFeK5OYTiB4l5Z2Og3mCUHMwdRc/oC1gkS
	SKmuVSf5tKJhyOrO7iuBu7LFbiDiMb3JzcKpkJVdqXtA1iDaBjLT28LczrB4OZnO
	3yu1N5vlAFYw325wPXIc4R9BdWZ7nY4MflOc9bI5KYNsLcrWbJT59hwIuekMc9QZ
	HHs3k5emcRIbbBv9F16kGzEC8wba8s8tHZakTo5rjD3fO3JLtzqpqLHA5CNUxHsO
	s8+/SSUuDVklyqWink4GvUkFKvdKbDqgx4zUzw8vUCsPbAmGAEQvyE5FwdwA92Qd
	F3leME9LOuxyKb3msScwaD8KhFZaA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7ty5s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:36:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nO9wNrUnpEWBlZQNGZtaGMieI8fBFsJUbPctu7pAbvZOn5NT22kFD8zVxl1rn6iwDDCUI1Z3vfWfLC+y5xUmN7hj4csloiZ0FNoN8GMehcZu+qeOVeEgH9jetJPE67AVG5M+hcqwYVqDprRA0Gf80ynidSqSwEWEy9Fo3wPzgbh/nuT/eLEcLM8REKTjiI2M6+EcnSus6B6GD0Jz+tTiKunnJquAyrYHsU2mfiHFO2kknj/CPx0h4vndwGwCn3MlhjDmDwVrOF5pKumP7ImxDB1cua9dXjMikHrmK92DJ3a/71jVoAF+W/0hY4FmzU5rgLXILcYYun6oPhAce6/fkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R/+Cw8nI4uzP+j5zQwNTioUoOBme946OvTpZLyok6OM=;
 b=EbiLxwTX/pinjZr/IqKg00jl6KFX7kimFlSFu+J/xYmg9Th4MR3J4at+eZS8GZYWVZsgaWq+S9P5idhPpoMUxEIXFP65FNBwPE6rZNdbp8nMCuSRNHtOkjVS8ntE8ePTh1BWB83DQgq7fK4KfcwnMsN/7dl7HWSKBFPCq4csTRO/XS9GXzk1d5VWLqm752JWF61YBhvbOMzIHzndaUvMuyP4yFe0a55B0SdRFUQqt8AqtVNON0UqjPqLSsDTPEwcxcmQXQy80fQFHmM2xNlrpUXjwyQ3KXdXRNVujUF3mNyn1D1kGOd/stZ3C9Fv9QZd7U921FunxRqdOiL2z/B1og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R/+Cw8nI4uzP+j5zQwNTioUoOBme946OvTpZLyok6OM=;
 b=nhsLRAnrV3Zlrfl+gGjv3+LAOUT1Ue0SyRjajb8l3POa05GntApSFahAbIsRCl2GNMXURVZtxOI9TsDl6JloxMuKvUJsF9zN9ZGfbFoKY6pQmOYLgfn1UZAJUthkfsT2fq7pkBxwOoEzHombxsYHPLpclp3WAmb6buz1P2T7g7u8oEG+ThJRsRvfw2btTK1knrM8TPy1IUiFDdXpvL5/h54H0OLT/jBk5h5FQrIKEqdMckhaHnS+zRatFgG94LU/Ek7hWsuhLQUVJx3fftr9+qBtnE9/j36TQE0ZWc+lWDlm44Ls7CEWFOBF2hdYYTvLsGlGXPLvzsvpjDyj2b+3/w==
Received: from DS1PR02CA0026.namprd02.prod.outlook.com (2603:10b6:8:44a::8) by
 IA3PR10MB309064.namprd10.prod.outlook.com (2603:10b6:208:70b::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 15:36:24 +0000
Received: from DM3PEPF000265C5.namprd03.prod.outlook.com
 (2603:10b6:8:44a:cafe::19) by DS1PR02CA0026.outlook.office365.com
 (2603:10b6:8:44a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:36:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DM3PEPF000265C5.mail.protection.outlook.com (10.167.23.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:36:23 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:35:57 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:35:57 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 09:35:57 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFFZurc1731480;
	Tue, 15 Dec 2026 09:35:56 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 3431E9ADAD; Tue, 15 Dec 2026 09:35:56 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] layervars: prepend github to MIRRORS
Date: Tue, 15 Dec 2026 09:35:56 -0600
Message-ID: <20261215153556.3347812-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215153436.1608225-1-denis@denix.org>
References: <20261215153436.1608225-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C5:EE_|IA3PR10MB309064:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f5de948-8170-4224-3aa4-08df5ac12cd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|261026135527099003|56012099006;
X-Microsoft-Antispam-Message-Info: UntHlqNe7Wg9zH1LDlfnOO9pWGqmdViANcsf+w2PWb3jPevYbyfV46IC28OGpXhL5NRM7CajXqYYR67qod1unATYVZ3nq4mpPb4WXelOmR59FHyMjGx5hu1JBMgICT89MFCvBU/JJ4ftor/ZFlWDz/GYRKCwQuZBACvDFU9fuO6jUK7buCdVDuYsiueZery2fo4DPHBJEGWT34Y2RyuJt9rFZvvrkD9uPtoxy/vC5pzcs09GFFMpcw8xGbcH1Q85wzGdDlLWh4tNhWY1a2kEnbJRrG3DqmWdTb1FgSLMOuP/NxlD55LS4nMlkwGynn+SXVRtPB4xiDZfAwfV4V7C+QOYCV8sJWrIc5rsam7/498hsBj1Dc9V5yf7BdXpu/b/B4iL5Q/Yc2MPBfnsdbMsotXzkuIGZyB40spCcghelStT/ejO0ik6VsD7dGXdu3MJn/FWMClgsbcyqvBk7pGjQyTCEosMG1N6up/RjIw4rkcHEJ1GWcNYXzJr5XZUPAXrLN0jV9/c3CuLAdDrks/BhUFfmcBFPq0GgX7aZyl0Gl8+MQikxUr0q3E/Obgq17fKj3q2X1l71/+dZxedOofhzcbIpemAeLdi6CkA7qg9x76rPhWGxXJzmccfk1+QkP7WfkVD89kmATn6wcQWJ5eCUw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026135527099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EP0wcsx9qzZ+M0C3Crk3OV8sig42EueMj4S9cN8UfNAZIbRX/abvLgzlFAh1Os4akLtQiQK6oZP32gPN/OkjtAr7MWl0FLJSlihMa+ky5JmBhY1LQBbF+nnbZwETbTFI3igdpVHkovC/9kkNFQe0ONpHGdCl+VsxRQS7q2786eLzrLhgAkdYBsJ96iY/kOPqyaRw5/AR0M4VYA3mpyiZjtpDaKv6mINmFTqx5afafVPkxYkaDNdBSJtVyrhbdl3WA9vHT2uLPNB11rZCRA9tNUgzcBU54wyl5Cl2k/EAfFLC8FTpIs5YLAipjKUP/U51F/auJCH/AZhhl9gs1lDCAD/bhOHNvlRyQXTrtkv4qTEYQdLlBCivNXSzj0kWB3eP1UkVEncCCcsXy6I3qgCavweHxLbFkD8Zmlu98YtFPRwOGhX7x+bwhCMWM2VesI8K
X-Exchange-RoutingPolicyChecked: BOR6Rop2qo+bEnE+zgGrofVb5xL/1PbhnRl+OYK/V34F/c8TaXqOPiNb4RMw8VbdGhhAb0O+SCT8B/g8pxWpW8lnImGWT0j39O9FvUZJLb4Fcb2nDChys0X5406KNv1lj+pnzy2Dk9dwg6xROusk6rszCpLskY+20rWOeouULv7BSZ18dIZcZjx4XOU4cmnqGIkCi2U9P1/sYxvjse2HMUC2twh1unvoTa5PLRLSlyZyKXqQfhxIMKK2/kFooPKv1uDB8piZYL0L+qiNnaWMXvq8UCm+obGUUvg/O1UF2JEK0sAjoGGZQINLXgaTUjPeCziYWS9ZXcPGT9mlNb5tNQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:36:23.6209
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f5de948-8170-4224-3aa4-08df5ac12cd0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB309064
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX4XYpN9xc8VoV
 S4QVarNTPPXxVUBQ07N0QdTdzDiWxFXmi6TheFqluho3gHI2KzqrWcq+pdKBGmqULt6InWK+CXo
 CHgjKTcivsTaft/Bk6Z+Q8ZPPxCoU2doAH64ulMxAUB7a8aYd/juvTJXvYmqGQ/oeH9x3qiP88R
 jzGAHawVtmOklCtqq/Uo9NPkcYeGJQXrAv4s1FF+Z4OhxNM4ackR+618+mJtTl0mYyD/pCTL8GA
 N3dKf/Tm0k0y+dGM4n7irFYKJB/qy8+pO/nLl1+31GOejc/JBMlD5gGN0VaE+VlJaIjQlra67L7
 XiDiI8rjFdvlKqXt0ut18y2K4/JHFhQ1yHOfYjPcIBosS/vj266X9O9LGDtCkZ5DxWWzJsA2286
 IXdyPDVLyF5i4lk72pTVFUoIqRkJ4dXGipaIb6lBsIgW3lFFuZ9Jufm7vqatX4UsukrAuOGAE10
 LxZYVlktUZc+Kv08Vaw==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b215e7c cx=c_pps
 a=AG4d6nCg1awo7HAtkzPOig==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=xyIf2etlEaU2S28fEI8A:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-GUID: _Hawpgv0nIYnQKV5aLSkaMM8S5I8RQvD
X-Proofpoint-ORIG-GUID: _Hawpgv0nIYnQKV5aLSkaMM8S5I8RQvD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXxJjk+YvYsUDT
 haC3BTMTMr0Tw0BAhqD0A46m+H6pIaVGA5igMC159Jon4b7uIeExkBgKWaYhHX3/6LUr05WV9RY
 VvthCm5TJkGlcKxe0RBviu5rGydA23U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:36:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20629
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215153436.1608225-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] layervars: prepend github to MIRRORS
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] layervars: prepend github to MIRRORS
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 10:34:36 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: ef882d54caf782318d2bf4c87fd0d2deea86512a

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 5fecc80d6db1dbe61150a7abfbd94bc2e6d64e4c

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



