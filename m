Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8911.1796722036832843866
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 01:27:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=GB+6WGVC;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=kI+m+2gj;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8728qj604513;
	Tue, 8 Dec 2026 03:27:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1NzY1YaDqxayBd+cbPxYMMdszFgwbYIsXVQzXet7B
	zk=; b=GB+6WGVCnfQSEBH+qJIkwnLljOKK07gTkMDLfBjL3kDrmPDHOTk7W2z4U
	tGS8qghBgWpFYPjyNnMDgNjswJdHQWGrkKEE1KD/nrMR5PMUCxwmacSUHkxeirG6
	XQcnj76tr2CPKlkCV1j2Lj9bNF5msVi55Hii1r9dc59qC8a53RtiFEsZVgZ0rHUf
	ABs15Vip0BrTwMR3uRTi//5DngOKfIflb6Wr3VqsjwR0jfRZZD3jZPlrfYOuZAcE
	AM/8F1iYMVwgT3yMq265Aib4ZJ1riXkhIgSf+RJTqCMQXa1ieb5yOF94auagi3vt
	Axtkt1lJvzlti6TBaTKOb/nTaKL2Q==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012052.outbound.protection.outlook.com [40.107.209.52])
	by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw9v9t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 03:27:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDGhbxhDp0XNtlo6SRN6v8MJ7VDsHGA4VdBCuQmu1NgkVuVfY/xc99MutOvTtgB5bQpACWh0PQ88f6B2J6CgLmzmQI8tPQnDJEHP0ljiKaUELzep1yTvFB8ee5zda/nNjny2SejtOmdwCSeiIyWfizOHaXfDPBG+QcH++33CIDAVB4hsni/hH6LZURIWohXeMNPS8bbjpHd3vmwugVoRvKKNWFiLS+DbfJyBjq14cV0+wSMlIYG0QMflL4o8eX/yEvhmMQD/iQpEqxl+d1TKHxDQomqTdxdvj83CtGEMZgeMCmNGS3aPOXgNlFWqpqaqzy3gFdXofDLJasc7zblz4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NzY1YaDqxayBd+cbPxYMMdszFgwbYIsXVQzXet7Bzk=;
 b=CCeGNBJg5nf2C2vsS00NqZxWqja2WHYE7in93kW+T/xkRtK4bGsN9wwsT+CRt0IqmybP1yoAauq2WEiHf98jOG2M5ySdxEPq4cDWu/T+cFBf9Mn+xW8097iVKyRDShATt3a6N2TrZ9VctUk4TpxEgGWDfIyKRPvZ0fT02NmOSOIBL7VZthE/lj089UNosjOOECfrMil6C4NG/+58mtIiF+3Irw4qSo0147z83cdow/GUgGHTouSCGTUZ/KAlJtDWfW2TX0lI7BWiCRHkZhpewWj1O3et2hCbsin5u+yf5ze3JF/HkqqubwF/kMlqNEkWvGtfYEJEfT+Li0F/C8Fv7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NzY1YaDqxayBd+cbPxYMMdszFgwbYIsXVQzXet7Bzk=;
 b=kI+m+2gjq3BeKp2S/72NwK2shAwfyE83ocYr/skjgjj10QbzbfQmWm+3RoSyJp9UN8b92+ApFMGB4xJcpcNAGynGg8QuhmmVR2PgodEObsxnb3Ha9g0UDQkTbfPccjLAnA7x+kX52Dmmv+n8XdCEXqhYNReiyAg9lcbiv28y/uZgWPnV6DrawUUCCRis9UITy2c0innFEDG+AFq5cAFYmxmoyJPKiKnILfIyTDN3WtKcn6TphA6f+cVoE3mKRWCTmm3xGaMgbE6K8okG+qunF13RmIoxIQyctQbqQijKDIdyrpJXV0r7ghb9RIANSjpFoKLnEluAiUpbweGIdxsm8Q==
Received: from SJ0PR13CA0177.namprd13.prod.outlook.com (2603:10b6:a03:2c7::32)
 by CH3PR10MB6881.namprd10.prod.outlook.com (2603:10b6:610:14d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:27:10 +0000
Received: from SJ5PEPF000001F0.namprd05.prod.outlook.com
 (2603:10b6:a03:2c7:cafe::65) by SJ0PR13CA0177.outlook.office365.com
 (2603:10b6:a03:2c7::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:27:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 SJ5PEPF000001F0.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:27:07 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:26:18 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:26:18 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 03:26:18 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B89QI9x124338;
	Tue, 8 Dec 2026 03:26:18 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 96C949A9C2; Tue,  8 Dec 2026 03:26:17 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Sergio Prado <sergio.prado@e-labworks.com>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>
Subject: Re: [master][PATCH] meta-ti-bsp: move udev-aragoconf bbappend to meta-arago-distro dynamic layer
Date: Tue, 8 Dec 2026 03:26:17 -0600
Message-ID: <20261208092617.156086-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261208092433.1002029-1-sergio.prado@e-labworks.com>
References: <20261208092433.1002029-1-sergio.prado@e-labworks.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001F0:EE_|CH3PR10MB6881:EE_
X-MS-Office365-Filtering-Correlation-Id: d5ed18e0-849f-4ed8-2816-08df550d6e08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261026140227099003|261026121527099003|261009223027099003|261022105027099003|261028144727099003|18002099003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info: gBtRN4gtirsAX6JvRVHkCKGxHwpHMXJwuG71MpgwyxBl/o+iFykjMU5yp2jFqM6wz5r616Nt/7hSRYUSmFf491BkMVh+5Tpj6/pOVyHk1Uy2oFnWkteK1cBxTpoYJY2bIUC4UhdpjJxkliufINOqc6O4g14m6L0N0ddJd0U86zqe9It+i/Wxe3N+/Sb5JA0Jzj7yRNPI903sb9KlenpGZdkFzDCnmE/5gOgN6jpY2K8ExLxUtXjm5Mq4YSxFPg0L5gs5y9AoteD9EhRjow2BaqluA3eDrJiHka03vQjX1TvwzndxoVyegReuPuYny3bdyNnFRMbPCjbl4UKKbnJV42O1y6HFrhyr47BBH7DcwwPmTUThwnp2/JFzquiq6HVKDX1wl03xSHd0dKHXY9UgU14cRAUTK+BO2bPZzwjljgKeIEyC/OApE2eRYc6EktJDPHj2SEMSEKQ5CmHwhp4EqacXgC5RNFskc0U42lck9HfsMpo9U5G4LGzxl+HYqGZpj00XBDomLjtZWmECqvi3QW9jjqM396r3MdCbNEMjl1jYhVdUgj2ho9uS19q5H1rHqSmz2ZQWaRiMR+ArGQcRq8QKuySVEpqtvgFc2vVdl4geF8irhOCMtAQ77bp6LWFkQBZW6k3wAFLD3iPSDF0aVw==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8p9qor7xbgcoDU00zhNfWrwGTr8lryIQPPC8hZEmN+MbyzgG7geCinTnjioboMixSSUv65n+X7oIG+dg8xhd5Z+dxD2+W6OvfBHFJ7oHB3OPobg5WhIuIe6aLruh8VGwM9y68fpQlyhIZ2fA7N8HOa9sRNxezzdiifAcJ448+0uk/AxBUyT9qsiG/90B6iqKSPrS17K3NrRbSzsTy+gbKaQs74Smoeo3o5wiSuINXHk9Nggs30PK6KF8x8oBxy88kKXyZny28elIkktNX7pQ/ulqIivI2sLlTTVPW7vT3S26MwUdHN1PUucnKxmsNcSPYZBQ6bYP2rZs4BzAjGPERSRCYH6jMmLbCcAIxrMAtfy0H3Do+f3P3mKBrrMwxSwSK2oFAEV6peLVPTig/JZmG0QA1Qzpj+jtZVWRuiO8+KjCTUAiD84dj504ySjE2wPT
X-Exchange-RoutingPolicyChecked: KX0o99hvMCPGS1BhAaW8zNonD3q8DABRwJ/fvUt7dHegh0wN7W0ws0npXzBshl0UGvkoZf00ICa0MHKWPWjeOR9BnONac8gpX47h/rMdNM9jdmbNL2aWSKBfe547CjgAkUpFy8qGYqBln4YZTWNLZexjes3PCrOQlW7hxzBQmTds0rTympJ+rT8NCEujpdpbksaPauZsfaeQTrmMpkpxTlpL76RVgIsk2kfQvkeG7FO2WvRInbzcPEcf8T4dCz+VCh0CrZ37a9AmcbCoWUMRkaYMqJ//Au6aDLAhhDJHIbX32z8F6yC0K7IcPV39I9WD3Fe3o6Oxkk3utGcvKftArQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:27:07.7433
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5ed18e0-849f-4ed8-2816-08df550d6e08
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6881
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXxRRqQ95COLdS
 Ybp0rt9ZB9wn6m4Z3AqwYtba72/Ty5d5wJ3hlUY6RoOJaXky5PI3d1lbhYVYE35f04zqFaYmkXC
 YIyIIj0frjk1FPRxZXxwKP1V4DCGing=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2hFadTQupZho
 grsVTtGRlfNg5wRfmd/Qglezrs2LbLge9Tw756XMmaTPL6auLQxAdOi+FifH3CRapxe+Qi2eA2c
 XYNqFWoXlf45P0X5tJld4+5TSC46iq/+F8ZlA/GqapTtTPpHeUELOIpFB64qWs4gy7NyM3ouRfS
 96zpBxNHGL3PWd4WzEIaLMa7Ef+eZDMeEAza4IGhgE8DsEHlYQ/UUWtmLDFiI9RiTZJqCiTVK3q
 6FrghlAlgBbPmze9mE58sJ4wTPKGiIGQkdlFKfu7lwAgtFNHPlMTjRi2Cg4Pztb9MJUiwoDaZQl
 O+INqJbNISkGiAT27gYPGCKFKzp6QK/cl3UEw+Z91RUDA5mbYm/7yt3kgWFtzF3pQ3rOqDyfMQp
 lIkgRXItuSqL5uJDAbgme894Fe7f4gs1VuPUa9iC6o+JBpTkui8JyjgRyrvWP2k1/HUKUvr24V4
 6/zU9uT6TJzQgt7NehA==
X-Proofpoint-ORIG-GUID: nSNu_D2K85Y1Z24lwn8GzzCaIe-kVgAq
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b17cd72 cx=c_pps
 a=GeWWyO5P+zJVL7v3m8oIig==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=iGHA9ds3AAAA:8 a=f1laD20aAAAA:8 a=sozttTNsAAAA:8 a=rVZLnmMFfM8nsZzekNMA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=Y7w61sLxo5ODIEzH2PkO:22
X-Proofpoint-GUID: nSNu_D2K85Y1Z24lwn8GzzCaIe-kVgAq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 08 Dec 2026 09:27:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20612
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261208092433.1002029-1-sergio.prado

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] meta-ti-bsp: move udev-aragoconf bbappend to meta-arago-distro dynamic layer
    WARN: Commit message should not include directory path to recipe: meta-ti-bsp: move udev-aragoconf bbappend to meta-arago-distro dynamic layer.
              meta-ti-bsp (COMMIT-MESSAGE-3)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] meta-ti-bsp: move udev-aragoconf bbappend to meta-arago-distro dynamic layer
- Submitter: From: Sergio Prado <sergio.prado@e-labworks.com>
- Date: Date: Tue,  8 Dec 2026 06:24:33 -0300
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: eefdac9af71c438da83a00888f9ba40954d6689c

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-next
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.master.202612072200
- Commit SHA: f92b9a7a9f52e2667fb3c3ce11fac5ad35e031d4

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
  yocto-check-layers: FAIL
=========================================================
master - FAIL
=====================
ERROR: Layer meta-ti-bsp depends on core and isn't found.
ERROR: Layer meta-ti-bsp depends on meta-arm and isn't found.
ERROR: Layer meta-ti-test depends on core and isn't found.
ERROR: Layer meta-ti-test depends on filesystems-layer and isn't found.
ERROR: Layer meta-ti-test depends on meta-python and isn't found.
ERROR: Layer meta-ti-test depends on networking-layer and isn't found.
ERROR: Layer meta-ti-test depends on openembedded-layer and isn't found.



