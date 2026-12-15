Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102831.1797349314028916950
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:41:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=FhlZ/uAI;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=aNV7ek3A;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFd1vq1857612;
	Tue, 15 Dec 2026 09:41:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=7BysQaIkxnsLCVYAJLYPWXVq4Whnygs98ExhWwD8b
	7I=; b=FhlZ/uAIeqWy8nOBQvfZFB6vqLgES6Ue9eZfP+a6aYJifyH+FirXqXO1L
	ZJCw3ZbE5YJKNbAqU8u31HTYjTkRbUeNEJRKpmw5hWDab3G6JC+s5sALgBzXbOU0
	8Tsykc3F4i9q/BhK2LqKq3fJsG5hEWCH22P2Coq0B/5NknBcu3+k5BKTcFO+WKsb
	hZV6U1ZujAx65oYXtb8XmfoJJIiwvwADh295xgx53FANDq4esiEdlQtUWRYPzJ+e
	pMo4SMOnl53n0rf8sh5+k/ZAnaLvoRrJEXFEJ4U2Uoc6NcVa1sfY46hHXHuxgvI8
	jWmtEXe7kQ50xuLUUvExiNp8Fw1Hw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010016.outbound.protection.outlook.com [52.101.46.16])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebtenf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:41:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qiK7bqRS1M3DJHoc+/H9u0BufTEhZQ+aKEva4aq8GK2YJpdueYK+CKnxUMAEJxy2DWUj9qTkdDce1S2WV/MTKwejfcISRVRgo8xIu1VOI0OeGKIT5mTLiCEmSdRtumaogHrrLV8/JFVn+ZJdy9yvSNQdiNyK49xoW6O/XRVM64NkaBf2h1NcmLSwe3SnjgmLSlkqJ6PwJWQA7eapJj3mzLM/Gs/CfFkpObChFS05rrY9WpmH38GcoClWdkkbBZXoDNA9n9brO+CC0cO/eKJaU/zp+X6h6cCCHkBFpvFUmTwrVFGw9os1gvO4SYd1efeI9SyjfRHpFPd3y0qM+wA/PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7BysQaIkxnsLCVYAJLYPWXVq4Whnygs98ExhWwD8b7I=;
 b=X7Z3S9NGtqdp5K/sNV2P40fwBfya/9e9nv1UCic6Sy89ghNj9hK/wqWQZtrnGr9TKrECXxH0CLmr+u5e5VOGG7/mMijg6Av6ECkQ7ynhgdnO07F9kO1LSs0+HUoEHleNX1kttRDo2AbZGkEB++Zcvy8hitXGhIg+EQxSZVR4D5lF2m4Nmx+LNcydhQ7QsqNEDpVjwIAxFEO+yknItWU0huovc51VlhCDAoG50VwUDAJGbYO7UpThMZwnW4bUzY2jq01wvYMVcemjGFTrKEvfB0C2615xXWFuQr/bXP+5/eR+kZExCjd9UweUMmGFJZISidc7oUlt0M3d6nPtNzNAkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7BysQaIkxnsLCVYAJLYPWXVq4Whnygs98ExhWwD8b7I=;
 b=aNV7ek3AdRwrdLRHrRs5AptCN5bjVqB1TBxjttIPNGaT9lFq1uj3YRY99r1ax7pC/tsradjjIZfPudbGWgogdhCet9EiosF3PijtpHaoiJ3dtO+mPiDFiv5onvDVDR2i9Ul3QTuh6BL6Z98hBmeJWMF6gpl9rzLFc6Be/Fb5NB+CkWs6sLcT4M2fyEI8Okt+U+u2eifbpEYfZx+5Fwy5ulWyW+LJ2oe4REsTR0Mi8jo5lPmggLMnSnCD/PWJcnlxm8GT/SPspA2B8XZlGRNr9lDTKiusXnUuSKyQUrepYk+JSqoVeGZUBBHRDpRIK3IB236IwozJtZvQnhn6peKkRA==
Received: from DM6P244CA0012.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::31) by
 DS0PR10MB6869.namprd10.prod.outlook.com (2603:10b6:8:136::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Tue, 15 Dec 2026 15:41:38 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:5:174:cafe::6) by DM6P244CA0012.outlook.office365.com
 (2603:10b6:5:174::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Tue, 15
 Dec 2026 15:41:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:41:36 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:41:08 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:41:08 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 09:41:08 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFFf8F9393388;
	Tue, 15 Dec 2026 09:41:08 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id A6BD89ADAD; Tue, 15 Dec 2026 09:41:07 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [wrynose][PATCH] layer: prepend github to MIRRORS
Date: Tue, 15 Dec 2026 09:41:07 -0600
Message-ID: <20261215154107.3349254-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215153649.1608700-1-denis@denix.org>
References: <20261215153649.1608700-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|DS0PR10MB6869:EE_
X-MS-Office365-Filtering-Correlation-Id: 0528d002-4469-4341-f834-08df5ac1e745
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261026140227099003|261026135527099003|261028144727099003|261022105027099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: rS4eLyh40fvCZZ5UjodW7pTatPQWen000k7TtBjI8VfHcm0CsKfusxvmFgkyu02WH6JhvSUFGBwoVN6XKlrP6l7m1F7rE9tZCA2r2qW+D7kfOmM+sOcPrLpI+7GFOwzJ5du+HLISmY4Fgwv9VJW8AnrVRDXTlo5O1Fani5fPUBcD64Vif/602DPzO+BRh04icelrlMJExE7D0FnXzlv8SmO7ZV78koVa7KZLWFUoyoIBb0cF8vi4K+7Gzb9CoPr3t2MQJmIOXw+sqJpIcx7nxl/2ZDN390O2hccuO0G86OFjgvtrm4QmWigiD/k0bs5rmMSzIuwo9Do26zy+kigwcd+q5syQdnfecLLd3ogQyqwIf9CQ6IAfvUXE2xo9vsSRHE7BJd+ey5iKUwefp4TSsk3ZaABIrMAMjq0/P5lCz56nVQB3jYPKvq2fwc+6xaeZBZysVMCLzCZB5d0wFAe3T2hUhN5LlzdeQycJunzVmLTdbPJ6GEB+hN7uiaUnjcKuBJ48kpQf3FyWNcrjsx1iTNdTxTnNRpZpd0lfCGI19YYqJ5oKvqKZ0R5Am29mczoHgoitAEavsngpcvHATW1nkguky/VqsZKbvTUgorqFdBywo9Wevk0TbsVsMgSyOa/KhNhVRBAKsyTfoqRmsCiq3Q==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026135527099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DTY7GCu+mkDwd6rosEe2AGeThQWEPfBCXk0vq2UDSukvMkZpAijO+EeGvyxZdQcv+C0IAbAjl2+mkJYqJNXtr218bYzT5XqUNIMlpTD6IWnbWHf3ah+Z/1eGueNmNYLB/AtJyM18IwaOGsM9M/UOhAIjXEwlGEcFPPBtXEFIRhRVb6CK9eBlP/yp8Z745TvtNEXUXk6gYQ3WS1vB2qyLPjUeeps6W7cQAwacF1xf0n8R74mQ9BdbE/eeBgfRCegBrbHJoEsyROS+vuVb3xqFx8H6u77JYdPHw5uuYxBL2jl0pl9UlMNyynQzoo0bJ0/ESjYHY9SAq/R/ZOcGrjwiN+3UFDwDPTcwFPYBs7t0rwx4i2e8oO8/oxKKWHv/gFZ32n8JH9PKRiHiQke8VgQ1CvvQMHhHPE/ZDlQEBAmuB0nU9lcBNBMO8gGfBAxF/QG6
X-Exchange-RoutingPolicyChecked: BwwRttjtJIl3cNyqdrOE7yAZGo1GjiSLv4qhbilgORknOVeFvHAlzVN/9xF96FNIHcrWJ9/1iUI99EKKDy5f6GxnARpXznZ4ipdcjg0xpk4N/4yg5O2zaSLrtT4onnR0UbalQDlKds3mJciqw/BReZcBZix5JB8wvyA396c6Ip2dzXlztEElzE85YKfKVLePk26qg8QW0mSo9wwosD89bARX7KRlmAWLq9JSt24rP42hr8LTkQHGP01hMQm6fkeu9p/a0RyBkYUcFWf54LVuw882c6c6a7xTiFIwC23SJwEyqPLbZWjk7nEzQwo6/xma1bAjs0UcMM/TCX+A2eyB9A==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:41:36.4207
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0528d002-4469-4341-f834-08df5ac1e745
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6869
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX/99pwtVmU4Vx
 e5yrflOygC4q3eSESygMwlEui7wtmb4Hj4TEQP+0l3Ypvm9+widWoHERqW3Cpuimz+Rl09WzqHR
 bUdVN44IjF2ztxpLvOaJ/XSuc7oyUnQ=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b215fbf cx=c_pps
 a=+tUgqrp9vGCFEjR5l+cGAg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=cAERG0CdzBTyyEFunsIA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: pN2hM3kasOBa0XvwMs0cDA01YtVk81Jo
X-Proofpoint-GUID: pN2hM3kasOBa0XvwMs0cDA01YtVk81Jo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX1hc0Fpd6Xky6
 tQhvjpopoYB9SZnZlmK26dIa55hextx5uJ3nAUMy9l7E+jMWPxK5lGqAr1oRQKzsVtbfLEunAWT
 vF5Dts1giew3ztpcT5svDp/QLuE6HKJqHrmZekE6vXv3hKHdZ1dIeF4FOJX5Yi08dPLHh1Qi2jq
 md+5LpLwYVQkcIQTmenBgVyW9M+OcwZ6k/pCGOLrE07ZM/6DSVxn30Hdox0aVzg6Rny/JHPgoyo
 fZMDadP6+CDmOc1DIfhsILOwYYbXxjm+KB/SQA/QlCeH7xzVvWi4rSMZgx6rHUxBV3ZzLTvWiAm
 WH4GHWIWxBxb5JnQpxt55ZFRrG1goaLiB/K1GzDROSyS2bHwnUNuErIWIuihp8mmieM403F5UVq
 DMqid+Sf5/SlQo/ZhFsXKzm6KXesSvBUNlF6Lk7Bj8EfNQUh9qTQCnaJRMsBHHGUZkg8twnfguM
 IWaM8m7fDEKpW5QQGJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:42:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20631
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215153649.1608700-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [wrynose][PATCH] layer: prepend github to MIRRORS
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
wrynose
=====================
Summary:
- Patch Series: [wrynose][PATCH] layer: prepend github to MIRRORS
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 10:36:49 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 4afa858ff3dda25e21e1d5393770ace46fccd0d4

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: LCPD Automation Script <lcpdbld@list.ti.com>
- Commit Subject: CI/CD Auto-Merger: cicd.wrynose.202612131800
- Commit SHA: a71aa47cd4226284bf187e1239cb205624245ac8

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



