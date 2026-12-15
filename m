Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3418.1797362242084135445
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:17:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=JAvtII/8;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=nGpRcFwe;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgXp1373240;
	Tue, 15 Dec 2026 13:17:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Omvv8wXH3LXR6jc3v0vXiM6ryfXYKsZ1GersLyZNk
	g8=; b=JAvtII/8hDmhefoQhGH7lQ/O4gaoCV4Bydku0xQZP+241YM8jOT7KlA5m
	oyVhv2sc7ue2tTg+UCNkSnaiN8fLeCsUFPAOPIT7OXnRMDZVbSChqby0SAv8UUR1
	/LilOZURBLcz/zNYGH2JK6dNrzYwmw/W6Uo5/VqpNADgp5hWMi8IWeJj/b/mVZLE
	tR98nzGnawX+G8Ac5mdL3npX1OamNdGppTk19LZdGyPy2TTGDJnqdZ5q9uXlqiMf
	+ZjI93rejCQpvSzol0fbfvXMlqDaKveDCK6+xIPZQ3rOy7elc84A9Db4213mZKfA
	Zf/dIFuu4dMyCPB15LiKrNWb+5g2w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012006.outbound.protection.outlook.com [52.101.53.6])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7vdb2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:17:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nFLBr5ZTm5Q+UNAwKfwiySURYHf79DXTvQLsZApa5ibNbkQhkZjEeTlryyTq6MwJaU+V89OvUSekTiLT58en8Y0XqM3EKq+Jf/WhTnprdTcgs/3ErJTwveS0Zb1YUuc5eTVE0uEMnFdiPvhRcY5JyKJWwKZkPysqH7oY5LXPDaSmGGWJ21sKP50n1aqWO2vw+cH++vqx0ZR2PN4jNPctpytIRBUdijv9Qvr1t34l9fAAnvreY+d/sbGB9aNOiU/osoAWUlLDbJuBwr1u0T5IdUwRaXTiyHGOFyzwfH6bugTMzZ47ecxhfIuuxJHM3FnyVNST3cAA1iWHdoKjPY3Bcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Omvv8wXH3LXR6jc3v0vXiM6ryfXYKsZ1GersLyZNkg8=;
 b=OD46urY2yfG6XMjUI7bjAR0X27R4PiOEit58TzS/t+pJ8g2GYEoUP2oVaY8R8vrJvaN5+SS6Z//jagBX8XEpxmSyIxFLs6d+bhmDoUkhKKoaocin3i+q3D/WshW+fER5wS14EiDQ2fy7sc9OiyicIqb4SumOvYZDUS2Z8N3iaBZ9E9g7dHbltT3LwF75onQVAIW9GGMBSi3RiJT6ugeEEbBy7oBy3UAoMRkJjKLGtzoR84Ej+qel/El8ytPPquytemd6Al7r0JDjef713B+8Y5fc8woc5gIQDXW1gk0SF/qtru2a4UAK6PxapMZuu4EEVhRwype10OxuuMYKb/QzNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Omvv8wXH3LXR6jc3v0vXiM6ryfXYKsZ1GersLyZNkg8=;
 b=nGpRcFweM62ocB3jLA73562+O12RY789gb7+nBTegrP9PHrx/KhR07uvFuTGv5N1DFbEB5IDSDtYaFhe839MutxETJLuG2WSwsHoj0T8XCiRkbLnPM4egO2cx5NxT3Tep4rlrMHF19Lmx/0Th+vchBthX3UFbVZCWOQCCup1QXdMU3op1GKs8Pfa/j/Iaz1coQqzYnLg08sut+hPorl3XYpV+ydNto3bJTrrWGAcHFp+mNdimfkOl6/b4tVR/WbG63ovyBat5u94YNH2dUZIwUiQLUfT8qRdVWBJcRtW83aIAaCQljRy8hMoCDHuhsG+1p7c+nUcmEQzyEQxvKW9VQ==
Received: from LV3P220CA0032.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c7::9)
 by PH7PR10MB6377.namprd10.prod.outlook.com (2603:10b6:510:1a7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 19:17:15 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:408:2c7:cafe::74) by LV3P220CA0032.outlook.office365.com
 (2603:10b6:408:2c7::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:17:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:17:13 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:16:09 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:16:09 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:16:09 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJG8Mc2959951;
	Tue, 15 Dec 2026 13:16:08 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 4701B9ADAD; Tue, 15 Dec 2026 13:16:08 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH v2] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:16:08 -0600
Message-ID: <20261215191608.3411758-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215191243.2735686-1-reatmon@ti.com>
References: <20261215191243.2735686-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|PH7PR10MB6377:EE_
X-MS-Office365-Filtering-Correlation-Id: 11675a03-6ad7-40f9-c1a6-08df5ae00638
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|56012099006|260925021911599003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|13003099007;
X-Microsoft-Antispam-Message-Info: j5+2KN03lpA+c04frnGKk8sLMfMYWYpW7/hQKNHTzW2V9T5Dpm46JrLXNQqz7+xwTKYUD2SOSk4baRofyxxiX8NirEP4Tg01pYIQwts4ZoLEt4XsauOK4y2hF17teOZCLheL5gac73Qt0ogN45tnc4AjfZd20GYYaXgsvnPYHQoXqYckZrybF6vCHKdScsgYPbJ0PzoqaBBmJKhyovM/16yXHbcPNqV/baMjxdRL1T5COGTIKS1B1iWnRdKSCOondb478RftPffNMJX68gU9mZ7Hu/oG2FReXUNA5BIlM138abFXFTlhIrRx4hCkeXCODgpr5JruGS5U6Br5K0mFHCUC3zSOrka/3pdgQsIP1htfue9foIi3EwJ5MCHPDGkVf5WtkaNJvyAtlmXberCXdU5HCMHDvgAPRaZ6tHECjtEibDesEEeONWDRHgQNdW63Y4SQIuMXTr6J1RnLmIR86tPPlCgAdtKOShArjq7MDiw8A1TjUuVwaMNa54qtlLMQ6dhRxXo263XkILPqiSa9jzAXPva0O5StQvOY2vwFs6cqSM54YzTPjEHyNpobiTBdW7Y8Y0SxnqqPb4FoclDS625vqK07oawI6EfPNT3JPMBfquJQ8u9oLadTlhEGK0ct3+YP06PCvKPt1KY00wAETA==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(56012099006)(260925021911599003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cQhrWmPlWLe/6JEc57Cmpa8nN7FCP11BehO1S+yGP9Uw4n4EjRnBfx4xuLB70uzTMqnqhkpnctPFzhFPa94vTY5XeRE3X+GozCrR525H8UerqRpi9Evvgb+PO/wt5FCEEqysQozvt/Xt/vtwEdkCefmWOI5gxSNZrPnOBut/1JSSA/ZbAzwaDx0AS9kc+/N+x80uC/FOWxONS34wYUSXENLRvyJn8UkM1IdtJ1OdKnilxJ5pR9sdGx0l5lr7jWk+p+KilSVI2b5ZWRFIHV21mD1Z7xth3ZAohEbmM2EpYLC978w9vM/bvsVOLT4gFfnxyCeTAGDTskrf3EtDQms79xKU6kysuz7+DVM2kz8RdySnO7AyPgkZVFft0dl2g790OuprrIrKnxf3VWUpjL0Scx8mAU9g1x0Fgf6AsLL4WDkln5ucrV2+XUqlK1A0rSNO
X-Exchange-RoutingPolicyChecked: S03n/hqy7yq9N4QbBDfSSPBTK+TC0UoZIRcU6RsRts3mg1+yER2y8ax2MNSCp6PpudFF+mp0m3kC6sWpEmsMIGZKIxeCRbyAo5ztEmvran6aOyFyyEQclOv7Lvwo4HhQXZA1ru5+dLuGac1a3XF0UNVk2HXwPV4SpQByzDdgKhyoZQqMkJrRJxrQq8bQFClSURqB+war7pH+bTb49uVbZqMOCyBiLv65zC+NDcLn8J8V5Cb9tEEY/FqgmDtxp1yO82IzQ5KNKTaIOcC0udtWbSJJpBvTnNn4Ika7AfSdXpHlcqHFmBf0jyXa0KLiDBvWanKz17rZAjg+40esGN0/4Q==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:17:13.2187
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11675a03-6ad7-40f9-c1a6-08df5ae00638
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6377
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfXwYt9TJh5Dm/T
 rTMQ4ZLhIFib6joT0al6ctaAIFNegImhnI9WpAZgeYySrBJ1aivjsXTKA0zO6iXnBISGky2CYHW
 RY0BtysR38RgoBdPlYexbgveS7b0xs3TOg56h6LeENzZTS8blGWDbPli6BVUumpCkTdH82i3wQG
 abqqgwNZDxsEB/Z8xYL2Qm8LmKUtw31e+U32a9Wnn2vpRh+4yfatFkJWChG684QB5W2US1ChDEn
 QFKzrxybU0d2s1a3RYBev1YJR2bjCqbij4qXWOAwE53EooRFyubHw69+fsQx5gTWqpIwIPWYGPI
 ZEzZAmiIVRfZFgDDCswOYtUMic3hQ+ycWQkcyfuxuwxUImmZFPR+2mRG49yho5pKMyD0E09NFbJ
 ct0esmz6QMgagz8xQ3vWigynFl2yZ5fKpLh+m47U49TnTZEps8OmLcnu+Sks7SR1T7u22AsmvUp
 ANsMj1hMU4xAOhMo3UQ==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b219240 cx=c_pps
 a=gX39by8dV5dKUPXqjYrUqQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=beGv3AF8e6GOi-owQB4A:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: FWs_tYsGEEYDx_gQgEyugH9bN1pgiMap
X-Proofpoint-ORIG-GUID: FWs_tYsGEEYDx_gQgEyugH9bN1pgiMap
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfXxRRB960C+sxU
 NeY7A/qVt5VfIVHz4J16pk01XSx65hZLGAHvYBoex/qJ1IR1QOkG/FlJGiT5TJ1weHEEaWPZabk
 qYSWfrGMXdWUf8HHlF84O/3dcanl+cU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150076
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:17:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20635
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215191243.2735686-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH v2] classes,recipes: Adapt to new boolean variables
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH v2] classes,recipes: Adapt to new boolean variables
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 15 Dec 2026 13:12:43 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 6279844191b013cad39247176bc01a98863ac628

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-next
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.master.202612142200
- Commit SHA: 85015b0ac38491308b46f0aac864ae957067a187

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



