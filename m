Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22174.1798661181365729129
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 12:06:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=oacjiou4;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=bCbBi9Pc;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BUJhGuO268921;
	Wed, 30 Dec 2026 14:06:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=HAzIJZicLMgg7crcNemzkGKwWtJ8EK69e4OktUQgn
	M0=; b=oacjiou4E1skLUV6CKAgtT8KMSivzhMhOVB8dnQWYVkW/FGH663GwwER4
	uhkjPdnpfhuM1i8yVXO6/6IGOv65iE+aSEfzOkqMHy1vpQAFdKdqBIUuoAH3/vLm
	/WQsK0rbDCXNtb/LT1CDJJMbWiP36lqOkdVgCCX4bcKO4Jw+q+0dtvHJa5APN8TJ
	/+JzR+HWq3j/+fF157JgIPlpuevmFOr1Xl7OdBPfUaw50hNIEnj6lgk0P5EITLU6
	KoJqxLjMiUPhku+H2IB1OZoTDh8vZQ8YxAuMuzrSDgXy6IaumAAkASp9K6vu5D6D
	F1HtJfjMRZj4fqxWQphPckQw0KPZw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013033.outbound.protection.outlook.com [40.93.201.33])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jvwbe2y4e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 14:06:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BuasI3SvtUhf+mj9CjIxV/OAsxm5ey9L2JBukRy9VkNYk3i7npMRVSfWa5NBEpZWp0sFbqfsOLmY67JmEJGZPpxjVzs8GBdmkqAxrYzu10ydauR92pwCrMUfJVaAdCcVtc+gRrZz4FpRj69hJqeDkAf7qlOUFuqKjIeXeOWB3pJhTDF7h3+CqsFxk3B5fKAPLPzfugNEScrxWGWpKt9t1g++kjEkszdGVPKSJCdd6StvC/QIV0fvO5v//2XXkZANtIzu7GVfmzPflGdybrUDp5mX4ApFtNXF9WEophx1mxvo+olb42y1Ke9uatFz8Of0diDLLM42IHDgRKlq0UAMaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HAzIJZicLMgg7crcNemzkGKwWtJ8EK69e4OktUQgnM0=;
 b=dEbmi/YRGw1NqyWr7ItD75ipTOSrWF+IHtdoH8hon462InJsbKOaULJAwL70xQ9T/cNmIeLly+5TvI6IwSsEuq8N6SgdOn3LJyeEFfaEb4TGIl2N6zTntkUkMwjizhBIGQ89at99PSXr1rM47PLnMf+5FL4a7x75Q1F7LX6qfdDj4VmG/7gXHCpuEvc8rjiDN0DSe1FjihJbVnmtj+6dtzl1C+SAQ3Jii/vRBdQJXkIUyG+hjcx04JnzJJx6VYWBwDUNBaEY1Cv+wooGUBqjeRgJ74ZCmRWs3XQ6ECJj4Dh9dBiqyOmfXKx6knW8fzf+iIKZbIts6MD+6YXMfLkAEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HAzIJZicLMgg7crcNemzkGKwWtJ8EK69e4OktUQgnM0=;
 b=bCbBi9PcS/wjB4yXQCqQSuRMFjARDtNGZ4wHub7pdoIIyEyEjjGUZFdUXBZErIaErZ3xm1UvlXwtTejFFzixwGdwIQuAaOlRvu/TVVJOBmvDvCUtS6ibRJxcKRxB6TsQmp0Zrwx5nS0xDJiSVtvDZMjXOBGeMR9o7FRz3TvKCTEskkMctcOZ8axoiOiPiIgdwzvCtrNxUl5zx100dszuOKUgBIVkiMDm6nkavuBsBVK4kCti1+QIyCWn7etqejCUAAQd9n3OBade412Kyb7lp2vgHwh/NZCHP1Qeb24jJyM2+319v8RwFvYjn3SzjsgLmWIfE7PLlvgLMH3IXkJkaQ==
Received: from CYZPR05CA0033.namprd05.prod.outlook.com (2603:10b6:930:a3::22)
 by SJ2PR10MB7736.namprd10.prod.outlook.com (2603:10b6:a03:574::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 20:06:11 +0000
Received: from CY8PEPF00000055.namprd05.prod.outlook.com
 (2603:10b6:930:a3:cafe::a2) by CYZPR05CA0033.outlook.office365.com
 (2603:10b6:930:a3::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.1 via Frontend Transport; Wed, 30
 Dec 2026 20:06:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY8PEPF00000055.mail.protection.outlook.com (10.167.247.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 20:06:09 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 14:05:54 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 14:05:54 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 14:05:54 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUK5sbn3244488;
	Wed, 30 Dec 2026 14:05:54 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id C8B9D9ACF4; Wed, 30 Dec 2026 14:05:53 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Sergio Prado <sergio.prado@e-labworks.com>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko" <denys@konsulko.com>,
        Atharv Dubey <a-dubey@ti.com>
Subject: Re: [master][PATCH v2] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
Date: Wed, 30 Dec 2026 14:05:53 -0600
Message-ID: <20261230200553.22291-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261230200156.113722-1-sergio.prado@e-labworks.com>
References: <20261230200156.113722-1-sergio.prado@e-labworks.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000055:EE_|SJ2PR10MB7736:EE_
X-MS-Office365-Filtering-Correlation-Id: 13cbe155-24a9-432a-061d-08df66b05896
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|376014|1800799024|56012099006|260925021311599003|261009223027099003|260925021911599003|22082099003|18002099003|260925022911599003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: XVCYcN7SPu1N+pNCq3SF389oBdP8zSww5knaiIrt9+Pg7HGhipXrWCLri8YGYc+Ff8occp207tKXz5FHVyErWGdn99I74L2qwZR7odauGCIFpCO1CW9JrSKvpFNFFAj7+XHYbqUXkYM600XvlWosTKHZ0CQyljw2O67yWQFR6zx7aX1A6UpVrD5vLuMX0VNA76NsjBp+hXgDSQYLiLTMndTVdrJozRNcs7Rth2Hv+rAjmqyFnBaWCjRVKVNnwsH9ysa07AH2Y/A2gKzjju9NGsf1tgji34Im24IY+LOusQtSDf7hZJr7yTRBWt/BHAelWSvovL2+XD3lJrkbGT7TxNnY+sbdDNETJGT7ezZxrzbv8JLWKqXmlCosAvog/RQabgq7E3jNbSyWZ2QXtkxW8rAA7hBnoCMCRivYSxpL6RZt0Ij4MgaaJHrsugJKPAiAbwEWO+AlFjSDZ75tYsCHiXtiAbTrk9ioI+EM/JQsRXXqDC0EPLOhp3Z3rGLOFbks/onBQKB/NZ+h6ikQ1vhirsWiN3TTIqcMOli/ho6eN0cguoPlRvNh2jCYAGewvEJWDXnBfVLOmUBTkdTsBwfYXvxW/MqhkjJ7rs7lCOladlXPfpPnn1lBlod+WEUem1pBO0CunSmQicBNcSsZQIh1jO0ELQ5iZOBJSMu4Fr3cxY/iaN0W5pD5pPPpLw7BwqKlBLccAL6KgIophJGbhKvc5Q==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(260925021311599003)(261009223027099003)(260925021911599003)(22082099003)(18002099003)(260925022911599003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mYRPoPeKRgHUp46X7414R/Wm4O/d6BaHocd1Sq4DWBZt7WdOfha0Lc8BzmcHJt7nAWhXZpCs+nsupoQ6DWv6lje5VULWcUs6QUEpL+6YrL7d43mVRpzlxc+4yrv1keqGiWVdQQC84inuDwTpHDWv2AEyVuEukCyhivxpnYUPoRj2jEhzX9yozBPlIDXxl3Qyk8aC0zaRrBu7HA6Ig+i/cbXUvMOLGIcj29y4tjulZsrkYPFx1CNa5hXnWeTqvCAWjmMDt9C1WGbrRdGIqCjxm7eqIc5+IZQt5VVizecTzYKTh4HfAgfsXhs0P4sTsIlp6ciLKHU4lsSPpnBepfZQAO9S6Ub1HAncyEnuvVYmrUE+B7VfQT6ZP3GJ2kiBOOb0SkL4cmMDunWCgaCQQK4IDQaYaCt0ryeSdOE22SY7W0dx1bGcCsEjCSMwZHAjUdJw
X-Exchange-RoutingPolicyChecked: ABNwAIRwAwjmb2pbR6zXNphjugYNRpBuqUIr+m5JDtebLURNJD5yJ3/E1iSvPIo+36KK4nsZGtkj6MCv+z6+OthJ77wmIbMVsnItd3sKOlqi87XNFtn/vfWLFveJEgzyP1JBrAv8Biet88Qeh18dj2Atm94JjA+2cKlIXtAV0YPiLijMbf8nWtzUrRlQ1I59C+VxcHjK2zvXn6fysVFP71i45OEMqAaIVgdTNN6ZBFIfCMATNT9V+PHUxZ4waQtRHyUYA5XrhfzzaJNG1sSnSuIqwVjJjYRmEgbnV7Xt3CXD9H3p8BBS7yuAds6tAaDa0AauqZqEzrjdRyQHR/vCXw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 20:06:09.5429
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13cbe155-24a9-432a-061d-08df66b05896
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000055.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7736
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfX4Qh4WwguTEQG
 bWbbSqn6uARkxOCpnicGnLOftQ0Dn8aQe+wlm4N/TKaC2M0J5ZxsXm9MrkGg491eU3u8iQUmG36
 SVkBr5PcoZKxu+0IQC8Ebea/H/C7SwQpyc7nEjs0/9EP5F4VDmdWUWsFJ3uoIQD1WmgV0dKDCac
 rB+fNhtve1eUQBmIY6msrrVL2h7G+Msos3gc7hHkLV6AiWCPaLkm8Bwc1nQPIeiwfqXtR8Co+mq
 y/y3Ho8rgXrjKgiuKQVAUnrk/Im0CqmVtUaX76YZicCOvxV6hyqIZP3F4NhakBufnj6xbzzWhor
 jX0IUObmxIyDmKTBHktnbJJwM83uoWP+K2E9UzqQSPTgXRGOLl5CFjZkKdo/2FBY4G+SzRKrRx2
 mY2hqCc5aFaWYH/tuu9msMT3WImrlW/RkJnFF4T9UFfcCQsithxv/M0aHM4cb3rILZuopmubEy+
 73ucqhYXnOblqz4az6Q==
X-Authority-Analysis: v=2.4 cv=brfZl0ai c=1 sm=1 tr=0 ts=6b35643b cx=c_pps
 a=ZRTQSBiCf/ik28kxSsFIIQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=f1laD20aAAAA:8 a=sozttTNsAAAA:8
 a=UHWBGXPwnhuOmFHu7SgA:9 a=Y7w61sLxo5ODIEzH2PkO:22
X-Proofpoint-ORIG-GUID: _8H7pBguIAwAaR-hrod7wSSiZzbYIDTw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfXwxhr5gR1Kwfq
 FF51wFgle+9QB28Vd74qwbVMvLE/f2V5rWjm8y5REO9yqB10evy70rd0V0qX8SWH0q/kBLuPldy
 OI0tBiVEzrEi/fX6LqO9xB7rzbn/5LU=
X-Proofpoint-GUID: _8H7pBguIAwAaR-hrod7wSSiZzbYIDTw
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300078
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 30 Dec 2026 20:06:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20665
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261230200156.113722-1-sergio.prado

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
- Patch Series: [master][PATCH v2] udev-aragoconf: move bbappend to meta-arago-distro dynamic layer
- Submitter: From: Sergio Prado <sergio.prado@e-labworks.com>
- Date: Date: Wed, 30 Dec 2026 17:01:56 -0300
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 4ccf6ec26e9efedfff222d0d92bb233e535df4ca

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: 100b7b9188290400db8dcce634c8613915d8ba88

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



