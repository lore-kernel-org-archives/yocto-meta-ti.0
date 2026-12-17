Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11300.1797470815662026384
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:26:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=WR88W7T0;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=TVBe/Dm6;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtPbk1449079;
	Wed, 16 Dec 2026 19:26:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=/hCM8LRfAdc8whb7OvpX8c1qFDoFGnXkwuF88u8Rh
	gU=; b=WR88W7T0jSui1H8rV2vLQt2BwlE4DSo6RJV1pNp2omnFXwq99K3djs4La
	A8YzZq7SRhnfKRXc4hqXCBUORDNsSlqxKn9vksQVrEJ5c1mK63SrpToEpAFqCeLZ
	W8RqPzCYxHiCP3R4Ea3X3uwKpSc2bkcBZuYaQPg+BuapQ8gdpVG3sFqPmPkoN3Oe
	OHHRqlsn1BT9H0o7BR98/AixVwtdpd3DK4Cw48EPrXJga6bbCTXronrsE/nfdwSf
	vxA5coXRkOda2qNxE12k8iJSM9oXZQg8kjTUbQbxS6BPpTuV7MHCGBcSheIU/ztZ
	cmzL6vazxyHUeySgi7h0JflRIhZ7g==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012058.outbound.protection.outlook.com [52.101.53.58])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgquyfaw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:26:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vY1ibAFS9qKihH3ImqqivuM2j5Ha7BX0wlPDZ5VpZ+lKzEjX8qVk/zZBy1oZ7cOLrzBVeWlcJgL4EMUXnhznqq3GO3ToUgQ8KVwxJiFSA14Mp4vAZeWmcTTxSHuGb4EP5Dzn128yTCm2y3MvNGtePB9+Lio73b681ShEnzK7dz3eYGXzcluVaKPNDc5wQpSszfNANSsP9rghTPVz9Is3sIkxbgJgSe3FbQaxlNJrCAdohP40swlnXgl8isoEUexWF9e0uLXAfMab4V8GE+4OS2LLKMTM8pUjq1X6SPQQ+zyJCAAnoO6I+nJHWgHpL8IyLnHyn1KkrwqvJlJVm5qCdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/hCM8LRfAdc8whb7OvpX8c1qFDoFGnXkwuF88u8RhgU=;
 b=btRlP3C92jEx9DBrrGq35LYaFGk2fEpNBd+IlPD4Ynr51CeAByuKmUKKx9xItZcyM1m5lQie+/nODoGGOX8ZRPsYOsg1gekynqbo0XnBBS9YQcSKIPR2RB9y8GkFyA9IqHHmWLycWKuCSBQkRkyyYtLxxr2JsADqmwwBzYNL2L0sRKxLmAWFsI8Viibp0lbPhmSIa4TUDKY1pT9oTlJmMEvkKDrjEdtGgbPM7JwbRjy6svGXnj6qw7PUH7ldVEWkV3D6Aagl3salG0COEpuitlh5Z1KoUUgBHheaTjG6V4nhGeGC6PGrtVv/rWWOOPutsUx5l6U81C2uAqVjzPiJYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/hCM8LRfAdc8whb7OvpX8c1qFDoFGnXkwuF88u8RhgU=;
 b=TVBe/Dm6n48ib2+NB3UofUbt74Zlpg5tk1ZE5xH9F5CBOV+2bJ0dJ4gp7FM6h+h0vumaSKivd3RjvJV88QCG7RnYsVpHlf899tnmdeOskaT3BDR4hREoUh4wwCHu+V2Vqw7idCajlH35Bgd9C413CtK89dbyDfNcwy6ueHxQIgqt4iCHZYXWLIjxPbyAGO3N7DTAeUTwAiuxGMUcK0XJX4EeuC20l/7Nn6VzHx/0wpARXPOhFMqWT3qveEA1w3mHyh/i6jU3c29jPKAn2/71uMHVW782bXpyv6JGHP1Sc2rJELDXk81x/yYLdP6TYuFPs1MdrDgE0DIapDBj/dHJIw==
Received: from BN0PR04CA0134.namprd04.prod.outlook.com (2603:10b6:408:ed::19)
 by CH4PR10MB8226.namprd10.prod.outlook.com (2603:10b6:610:1f6::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 01:26:51 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::14) by BN0PR04CA0134.outlook.office365.com
 (2603:10b6:408:ed::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:26:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:26:50 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:26:28 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:26:28 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:26:28 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1QRQ6458873;
	Wed, 16 Dec 2026 19:26:27 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 50B599A9C4; Wed, 16 Dec 2026 19:26:27 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH] check_yocto_rules: Update rules for meta-tpm
Date: Wed, 16 Dec 2026 19:26:27 -0600
Message-ID: <20261217012627.1081064-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261217012018.2044986-1-reatmon@ti.com>
References: <20261217012018.2044986-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|CH4PR10MB8226:EE_
X-MS-Office365-Filtering-Correlation-Id: d01e4d49-bdaa-4af9-3d98-08df5bdcd365
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: oZ969MXyxapsBcHZWyrRjdfun3zvFZYppPMoGCrvCC1FoAl+7M6W3AvwkcI9rJZAwOX4MqeR8CQpENRoED6v8cj1aNPlWogTatrle/iGEKlvU9em3ztx2ZIQ91Yipo4DYoGZ7fp7Y5Fv/7Oo0u2NAjVtZr7DuQ4zySLGDFtSQd7QucTNLhyNAZ78AidD5+sS7/3uXq8wMMG3hWIpOOTDvhl0Ttkd9IPTm8dbb80CC5Qxeq9HhN/Iip/uKiscG3WboUqJaWQmCvpbBHWLw3opv/RUSJkKPtsShuLCRoly950tRQfTRYGR1fbo1+ToD8Prthjpytni6843paUP6Ev0iyqVb/BFOK/PFtaNF2V5ZFxOBZO38j+C/a/CT25UBjEbaCABCws6j3TAHlKF/BXPi8qF3o3OMjWeVFQZIsUAtA2EyYB0DRVl+6syEoPBT37tM3vHSqry7F6v2AIQbTs8PLQh9XygI9FXRTGsIOru7ncugCmDy5g/tuaq2MFrFYS44NlLayoiAOS73SQkg3/faJOZM1M8WHsPTMRC3YS2mqOLY+85rG7EnS4fUEJ1BUt3LbmAlgtIWP1WNTCy4Br8BJmTX5NZUBsesElPPnf38sS6T29AcEuCMQHdnoHfNUCJsTJ3ZM4iWyiK4wKF6BVkB3Pm+owRxEBIJl2lBhNALHvLrvtzyFxQwihJHqV8EAGTqVaMCwtC6JXucuXXJyWNCw==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pkjyM+2NRsSx7mRSCTImfuCmKTVpoVO1LNwHY7D+uRd5Xy7JLCKngeELFxdeom+RYZg4t6dE1LPLjKZsrIplqThn8/XdZMw6KciLRnCn9kZRMJSVCb4VFFLx1U7OfQNqiwKVZs7q5Gy/3TsHjm+uMyfLGFUpRijvAZ/4Xkjfa2o/Cc0Vhj7Vtd+7nhVgu9UuLe8KvLDaN8v+iwSfZWTDiwJTqI6+Uad/uzGG1+8cqbTEPfo5jz6S6yGqthZkxsYJtHw1c2NycGTZ/5DbWfIlGHznArNFY/NLYU22y7bWZy3QwOb59i7tgGY3KPkQ5VnhCFSjS02p3j0imMLbir1T/FYPBpU3njs/QuSWT0u+NpuQL7rNclwFhqMHWbtnbFZbm6ETV1AD06ZKD0ZVRNqNqbbJtmtotWHQJTsU0S8BZLnuSQoH3BW/0F86P24/yIci
X-Exchange-RoutingPolicyChecked: ZFElSi03+osh85jImBcUifuSsYiPZ3+j9wz0V1V+azU3Dbt31ZA9IMmID/0SbCwS5hvM8LqIcMXWSaSq3Ow6dKlijDoyKtZ2hRNx1AUSG63fm1GDDoBcJZ2TxhpRDQf84Ga1gQ9zgjjj8dAnbFSHJLZCnLiJV3dlFCwfsh0tKb/bBu6vFUtsOO4K5YK6+7l+1RDzDaZg/Dn9waFyh6cxJowU31NHnNzyhd70X/JA2QTaNy+G2i2pKcc4tI0FrCn793XYuRWlY8ySmJIRQjre96dj74bKUWPEa9IVW+v289qjMf/B/QFbTMy5Qgsp/VEYb21Le2qS6HzVbUXRYf8g0w==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:26:50.6232
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d01e4d49-bdaa-4af9-3d98-08df5bdcd365
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8226
X-Proofpoint-GUID: gN14Yq1tWJEJftu3PS2P1B8UaV7N71PX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNSBTYWx0ZWRfX+OJkbcL0n9ZG
 snkabpaJECvrv2bmaVqYSOubf5yPOF3TOEfNAwziShvp8wpT2CVLdDSnDSMLbX1UaRkI1mcsVSm
 1WNSBjZMfOwvpfjE76Xzsfn6xkF3nD0=
X-Proofpoint-ORIG-GUID: gN14Yq1tWJEJftu3PS2P1B8UaV7N71PX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNSBTYWx0ZWRfX1uB+L47Tot2r
 pzs8SNEn3FQYrKDGmQfHawZ/lHQmZHn2SN0CcvhdfRHFz10UFhvcqLdHAHGW4SMzDNYB4Hz7XAW
 B/T7ZfUrIeBZ6qsSD1YxVzs4MMHEY3gWCRimIFnzv6TlPhh2fvMI4HBCTdjJNoybz3kXMCyT2xs
 SWysVOqdcQcFakHUn0+gQsvGr0jb/Z+pakM2h6TnsfUPxlLOs/QcntMh9FsYUnHzJIO0vVeLGF8
 uqdjJ4y5GpxuJB8t33qj2iYHDpa7w6ZkpRvLkOIFkSYa6eFmOjYGqvxW+PHDQNuCtdrw+yEKH/5
 ax3mwxJFhYm7K+FNyFyYpQK/YtXx3oVxgK4iKHjEwnyocZivXt6YwRb0GPojEoqo2Qrml7GSRRu
 wzb10qssNFq+c/eBKeaAiKNGXrPS8rjo0Cyp54InL4q5qty1XaIMwuyAJWYGkWYpCt/lwS9qHYz
 oKbO9G33nduN5MMIOnQ==
X-Authority-Analysis: v=2.4 cv=Y5ltIReN c=1 sm=1 tr=0 ts=6b233a5e cx=c_pps
 a=eaWElexNrpfURq8UtOOyIA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=UljuFGtFbebEtKAdFA0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170005
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:27:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20650
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261217012018.2044986-1-reatmon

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
- Patch Series: [meta-ti][master][PATCH] check_yocto_rules: Update rules for meta-tpm
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Wed, 16 Dec 2026 19:20:18 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: d15707f9ce45373ae9aaa1fef52c86048aad3a29

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 7d023d4215a1d8fb3c231bf818db2fc8082c6ee7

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



