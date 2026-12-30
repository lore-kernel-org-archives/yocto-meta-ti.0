Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22318.1798661758918759342
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 12:15:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=h7PIlQzz;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=Edmnrf+5;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJgncv230639;
	Wed, 30 Dec 2026 14:15:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=N1V9DGfHTJF5OBBGK85wudPE4BV/qr5jYajE+cbV+
	/s=; b=h7PIlQzzfhdmbnl8RirO/XRCxpKmCfA+TcTzp8339I7BrAuJ5CwMugQxH
	2gvLzJLC9zvXak9pQjmAbfa4EVcZF/FePfWr1rUWX/xc8YzkO1hlyKI7YFgGZpcF
	9lsPSDEp1Pocnor7wVowUe2geQB99aC5dC/UYt9GwYowQpXnryOq7TfaHaaII4qB
	wEUNUG3L/GeMneS87cGqAYxOW1ptXGrLgzI68doYshaPOBXgcchxcEAUJq1OXLcZ
	0HfPaHeEg/ejILGyKUJMIbZoGwr44epNQkQDbLrKraniFRnr7f8ap2y9QF4GQP2z
	SNCbHJ8tJN4ylJNaBp+K1UT6xzD3g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010069.outbound.protection.outlook.com [52.101.56.69])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xjg0k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 14:15:56 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F0xhQ7x452hS+oK15oMjXIfJRo5v5raCHoAEK0iTtCbYXDzhj5nxXq9cU3yLRvYUQamNgWMW9EbXvk+6Zb8+ZhcOsB3zfTgh9VEisiIB+pxfOW6e6WgSw3pfNbtZPh7ZzAZq9TXC/ixSt8dIoRLxsqzUVU59vI6PWd8MUKWT326+NuEfqwSgMM/vir+x2AtV+oPBBYLlHfAk/+oMjd9MJtcJKF28oJjKhObhjJfAv79mrMi9xt9TpG5FQU/SmcxchpaU75da8RKYS49qqMRRFK4AHsaLQvTS7zaqFMp6YFFqB0GRipu7kgyH6sjZr60+39fY8VspDPnQB4dxYL4XYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N1V9DGfHTJF5OBBGK85wudPE4BV/qr5jYajE+cbV+/s=;
 b=JB2ztNY+n7z+QYfLTKVyMkpj9j+fbsXqPU5M9EkI2bXO6uId2ov4zq6um9ZiTxzvbrlpZdMuRcuAYTkDjYvVYf2hbQYQvba5Z6U7qmbRqy4olPztZ+v188ta+Pmp+QOUoJy0kQh+HdyI1Du1hwNQ6eLSGUrTwoHJXYQbk3n2saMka3OdTdNeblFLrYTE1U4g1H/VaJHsO9/VkoRjpqSdl1HVtqaKsMwlGUnB3mOE6nF4ZuDWW1rsSeHAZ6QHmIB5FI2YacXU3RtwC5CKsPyDPKKN+0mqhEEBvpfp1spPfYIi/ofqJr3T4TX+OFpmNCiQgFBHduCNTW9e6qvSeV/zUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N1V9DGfHTJF5OBBGK85wudPE4BV/qr5jYajE+cbV+/s=;
 b=Edmnrf+5Mb6QpeABU7BpDKNuYaf+X/ETeRyhD6lsuDLWF3DAhCxNsx8BydtND+NtE7mar4sy0brdsok9nbR9klZ/2KUFr1LJwHGWUFfv+UhZqRADm4d2rjTWqQD0ddU49nIyyUjFrpkTdpv4DS3vpz3oxukSn0bvfcfPlY86AU8nqxJwKF9G69tWx/9QtApEjv1g/RFNnYUC9x1Y/6wuLsqi1EIoclCapl/YS6OQ1sR3dX8euiRGQKLc5Rdi30FTUdtM2rN6H7WA170PNjlvoihiImzuD1oWS3dgHfYbtJiFSfTPqKQRvNbcyIs3XlcQXN1Xy3DH9gSp9KFXKy/T6w==
Received: from CH5P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::13)
 by SJ0PR10MB5803.namprd10.prod.outlook.com (2603:10b6:a03:427::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 20:15:52 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:610:1ef:cafe::79) by CH5P220CA0007.outlook.office365.com
 (2603:10b6:610:1ef::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 20:15:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 20:15:51 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 14:15:36 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 14:15:36 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 14:15:36 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUKFZgn2218118;
	Wed, 30 Dec 2026 14:15:35 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 5124B9ACF4; Wed, 30 Dec 2026 14:15:35 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Sergio Prado <sergio.prado@e-labworks.com>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        Atharv Dubey <a-dubey@ti.com>
Subject: Re: [wrynose][PATCH] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
Date: Wed, 30 Dec 2026 14:15:35 -0600
Message-ID: <20261230201535.24350-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261230201009.135079-1-sergio.prado@e-labworks.com>
References: <20261230201009.135079-1-sergio.prado@e-labworks.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|SJ0PR10MB5803:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b642df1-4ad1-43fc-245c-08df66b1b38a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: GaFZ0HpAgxH0RnmvC6k3EqApUE7PIAdZmeGUrWQBnm/L5LbANkSmoD7p9X0Ijpxb7yWvjJDIjQTEVGmhYJZ6WbIHnGQIZqoOzA/NdJFmJTaLJVP6mLW88SMgMr+J+NHVpbEaX/hrAi2hEtp3eNDE6o19m8u4DaKzFgnemPHD97ojbUIca3AVHgFczD/kmk5mdmsHPKaCs50cTHY4A5x8r1FTCxF93KJmPEfQjdzzdyAtYTpgdoIYJLOGuZ6tNYhMMDypAj+VpBnlQ1GpM3PBdPnI7p6HVmTcr9KMrNAYMxFMsZG3hf0wb/ylvMFJelONuLRHKzD4stewUTm3XF9bXFXMASXMj9YAiX6SLjGhDJtpyBE6Ak69/HPJkLVGjjnWLUM7gqzhCbOVdVMlhCFdmY1n4C/OKBugUg2Y28s9JLxmKQZehNnQWd4Wf1qAfzIhoDGw6/1JZJVyaZnKybmt/hDLOiBGf9dk0ukflOPPMBQkFLX9xZBVHP7/Pch1/NsEF5V8GNPrm/469rH4B5nJcKPvCt4+2mIo0HHzqpTP9tTIqjnu/yrD8GfuT8U5Gku2VLE0qdX0jes0R+G7Su0Rq0FW/uEHWexAOf5zNmfE35JwLa+d7zbEmpRasJjx2TZhcxSU1AQ9/XI7ajXk4xSUyRif4+M/Baxeopuo0WCn3H2ECP+aFXbkdOeQFV45fL2g1qDEwrozHe83ZoRl8eLMbA==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uRS/o4J9mFz7b6f/2IlNmzuLNXKBw6BRcHjB2DXi5uDhl+dtR26qO29B3NfK2KVcAw7aL6NLSjOtk3tL4mGHBeYKdvOECaivr4Rb/HcCU92NPS6izL/wg0hIfJMXomDM2/DsH2rZ5JjH6FxjFvswBo9GbeKvL4hD/ROzHoxJnLvzkUFUFqEw1pspOscIteGxlWOPEzxSQAgA8VdVPJY+9bL0FTH197QU3WeY/VgLvQ0G5q0U6FvkHMmkFNCW4SmY7Swf/eoWwt5TuIvujnU9qzzWQ3iD52rELLZo0DCzAL1lu5S0YGDxexuyqMRZf0bxlUWmv8f8Ieh8/meeRweFBzWmaJQojeyZ+E8mHWHO62oilIz03MCOjzkZTfUUFeWCTQwnAWyMjFnAn8FFfLP5YBbYI8fAq3/iEOlPpT5EDwlG7C4bgtfg5efAHzV0wqvA
X-Exchange-RoutingPolicyChecked: P9cLRXm8cRJAdGAzVl8Sh8cL1v7Lk6mA8QiRnOMXZQ3kLd9X3rvmDilxBd02pWFnfX4tVBRXP9L1RXogTzmQYPdwra+QuNoSoz/8tHQaUk7bu5ZiX7//gPTk/Z1SwiI094VFrcg6kb0kc3uRTYMde3+HF8/hxMN2f+KIuDOD2lVRW1bS3QcHgetrucUA/REj8k6IW6WpA51/LsmK8yZP8t4FlAUEuitGBIvGSzRMvIS5A0z1x1jrha4JSkEcI6S8Zxhye0mckafIhx5GneznSlsXBLdEXtw6tVZBvc8puuCFhHHigiM+PPqByd0ASG9wqu6tjadbLZeZCQcSz7Rt0A==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 20:15:51.6401
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b642df1-4ad1-43fc-245c-08df66b1b38a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5803
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfX99zKEISkKfj1
 ezLsXdenK6srANmUkUANFCV+Tk0ADESehcwUoc6+dfOyvQ/hMDQReslxzL4n4DHeGFncyl/Gfiu
 qKOG2+b+CVdh1wri3DjEYe4C/u0e3PPJS3HngGw8jdSKxof0mw03cdvAD0BSYnL38MQCiyLBixv
 n4wj1Fa/Zt94N+kiJn1/yrRbsfDGKjcbwt77LY7tOrtwaV2u+mkacfw3NSpO+Lz9Jo50iErQkii
 BUYHJbguvfP1sFEVPIe/7krKJ7WvqeksrTLe6l9vfph7XBqpbym9iyntMnR/q61OhPeZ1H+YxAH
 Vw9WGekElQwdCPY6iT2l1F34aQCEZeb9TeGUgrlxcAyPQJdb5KhGWYrzqUA/RVYXqJ2sWBVwCfs
 DkrUIRAcbG2ryehn85Vx9ZEcfxCpn1b/OZIdqQiCvHB7MZdiE5kxZNoirE3XuttfV/JVAaVfdeL
 urqK53IbG4DrZgugEcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfX340h8VA3vc+c
 UACCcXbv8L7Btj1QfsIDCbiTeMKNTfT25Gzgewk9mcnGho6wmMyAAPmkCwkASEyMHYGWC6FyawD
 KDL/nhgk/s3kaHE/Dn+AeE3T9jewu70=
X-Proofpoint-ORIG-GUID: QmR0CqHmccfrcVlWAJWKZYrum4XMsUMW
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b35667c cx=c_pps
 a=vVq7UQVwO1zAg9gY0+x7SQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=f1laD20aAAAA:8 a=UqCG9HQmAAAA:8
 a=90fa6hg41aC8hoWwZhkA:9 a=Y7w61sLxo5ODIEzH2PkO:22
X-Proofpoint-GUID: QmR0CqHmccfrcVlWAJWKZYrum4XMsUMW
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300078
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 20:16:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20667
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261230201009.135079-1-sergio.prado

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
wrynose
=====================
Summary:
- Patch Series: [wrynose][PATCH] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
- Submitter: From: Sergio Prado <sergio.prado@e-labworks.com>
- Date: Date: Wed, 30 Dec 2026 17:10:09 -0300
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 97daf8177293d54812f84c3be35e9f96f81bbe3a

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Charles Dias <charlesdias.cd@outlook.com>
- Commit Subject: linux-ti-staging: Set DEFAULT_PREFERENCE for 7.3
- Commit SHA: eebb2953399d61052a57d27649e6d5ec47691a60

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
wrynose
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
wrynose - PASS
=====================
All checks passed



