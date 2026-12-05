Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.513.1796493097434861647
 for <meta-ti@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 09:51:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=f+e/tKXC;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=SPpqu//e;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GoLT03119722;
	Sat, 5 Dec 2026 11:51:34 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=P7sOCmMFFr1KXNgu5goOTBlAlZqeW+H1QmuuyiG0L
	5Y=; b=f+e/tKXCA90fwVjPIxbtdXeRcRNK+H2m+gdNNjM5whbEXZq1EqjIya1TW
	lcec3SsCMqIcPqimpjl657dFYy2XeZpRnf+xVJE4oZvVPtU0GndAhZjvr6D6Hu08
	SGyIyyFyMGeQIM5R+OLqqg0mZaC7Rml8AkYj/a3Hc4ZiKKIZ9d+g9Bv5ApHciKeo
	IiIaQLs6+D84XD41fL05pXbTJMz7MZSJvJFUUVfBZu8JxQHv4mK43QMaaofi6Z3Y
	yCin1TweRIxBaiINo90MHeJhLgy2Huui3Wc7S3Fc0FhI0GIElQ3gxSUSj0yHqOfU
	ePwFYOV2iWekmiq3XNbGquszLV8yA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013046.outbound.protection.outlook.com [40.93.196.46])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jcbmxhu5a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 11:51:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vzCnsZkkF6R87QZZKlphlF/SdiYsyEKW46mUnmBDtBJq140Fwd1W3PQhCaywQmQLhkVjgUY7577GJ5v3C3WL/eU4eAu3f8LSaq0jfl21riiey91YBn9cRT9acnPZwmBom7iR3RSCaqcm13p+NwSDX7hSpopwdYlbfV4CxSBgJkLT8H8qLnvL3VGGIF/8IrrR7f3BYiJgiqpsQ6T+Wo5AftdGra9fmAKd+fdS/Bc/RidDCzTwjhLWIEq0lBOQBLJJNRdwzV6n5HPLKryA6bWXYtiHR3LhGFqeYFX603jCgo6XPR8aIdpxb+sPNp4goSPhB+KMXuMbAWTw2lJxZJ0i7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7sOCmMFFr1KXNgu5goOTBlAlZqeW+H1QmuuyiG0L5Y=;
 b=QD9I9RiqodTQG5ofMCWH72NTsAkMsbcxiIRfg1iVkGq/TMGzALLuNupxfPioV65X0QtZr1l1ZWOzKOnGJlfQYo6s6rLgx0TUzx4o2f5dl+NQBcFFrr/oJwiAAjKrjBuRjf13IHqDQvENFZn0OU/qSOkazyYt1TceV8K92uEJQxCSmQugQWEYaicdr3b+NDyjQcSvfyLCNnXur4iznBNcCwoIXbLlXht+vPk+KKnpOIXKc7nKNoejsMQ+RgRE7Po3yAcBtViAZp5FIIMEjqBC981swrEnVlBmtWmkODXko1dtRy8kzlGXri7gk/Lwa1eqGNujL7cXHxmqOv0OYojYOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7sOCmMFFr1KXNgu5goOTBlAlZqeW+H1QmuuyiG0L5Y=;
 b=SPpqu//erSVeyOmbigUJq5NUqTjKu4ClAh/I/xxH1kSxOeG2WTtzkozBuMc4xbfXM9LZrKKMNnIrsXLP22FBCFzJpEo6nl3gLQtmDkX+7naow2rAPdkWlJNnj6Z1qMMTv8KNgNdPiAyTbrFJb4BGBUtc7UczwDctuIj4CMZvpVpMdw85G6F/zBDB9O5HJBip7eqYcMeQUCJ2+F/gmTeisHDBLa3q2QoG1LvCVS8IUryuf7QjbVNXmvk7YCzVx9naW6u5EpPDNgKZV/FpSw5pUhyYzf2l3ISBAo2XTV1ogdsycc7nTZXMJ44RCp7xQqA4P9rWzcFqATcJrCFdziR6rQ==
Received: from SJ0PR13CA0159.namprd13.prod.outlook.com (2603:10b6:a03:2c7::14)
 by CH0PR10MB7412.namprd10.prod.outlook.com (2603:10b6:610:184::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 17:51:31 +0000
Received: from SJ1PEPF000037AA.namprd03.prod.outlook.com
 (2603:10b6:a03:2c7:cafe::16) by SJ0PR13CA0159.outlook.office365.com
 (2603:10b6:a03:2c7::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.8 via Frontend Transport; Sat, 5
 Dec 2026 17:51:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF000037AA.mail.protection.outlook.com (10.167.244.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 17:51:29 +0000
Received: from DFLE20.ent.ti.com (10.64.6.57) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 11:50:43 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE20.ent.ti.com
 (10.64.6.57) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 11:50:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 5 Dec 2026 11:50:43 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B5Hoh922936920;
	Sat, 5 Dec 2026 11:50:43 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B1D519A9C3; Sat,  5 Dec 2026 11:50:42 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] meta-ti-test: also update dynamic layers
Date: Sat, 5 Dec 2026 11:50:42 -0600
Message-ID: <20261205175042.709212-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261205173706.3173-1-denis@denix.org>
References: <20261205173706.3173-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AA:EE_|CH0PR10MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: 05c0978f-6394-4604-1f52-08df52f8640f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|13003099007;
X-Microsoft-Antispam-Message-Info: 0a4YAhv1PRfS4Tgd+sFR0LXJPagnP8cYqklTXMR1SbyTBlSjZ5WSmVSLtcSG/XGAWocfztaN4g+kp4+9YL1TmTesZpuqi+XrBdZTNbJfIAsg7e+QhdRar6pGUiCycc3LXsRaytrS5FdgJT+s/vLIoR1UgStM5pkUqj3LoSmCuVDn+VB6Ki9Uj8fdVgVt2fv4gWO1+zfbNcF6Qh4GM0+6tjxkP4trT+t0qrjc2PaVT4YW8qBHBEZYugInO7NSzdwb8t4WFolHeOqRPhEvzh7ec1LGCM8naLFjoJ3pLIPzuVPXbX6hGjCL4vbq1EmIgRhWT64d1XxpLD13wQ38urS8yRL8rR48BCYdDgpCa2VuzGMMry9tuVb3zz7jswSsWDQB5xO9/17ySIMGw5uPrePbYjsBybvdmcfmjkvdkvmZKyq9GYXdz8FeFJNclJoB9SUQEN/iA//GMTBkH/KDUqDjrZD9jP9SDiXLQzoE5VUXz6lTYMFNfSaOOxwL7QKni58imjaWBIOT3hy21jEDVnowEboGq2xje4Ue8in29JmcZkoFmhGAZwKzIgRp/5EGvT0p/k53Hj2LAemhGu0LHNfoj6vqTd1m7giRa8i+b9rkioPLy8ZzAbdSmLWd8pJ/qbHRAtpuTcaINRObHvIEHxhl8g==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fx7FHj79r1NpIIqfAC4oiykwoN/KCS7BB0P7+agu7jKF9bijtasFdzBvJA1KF6Jsr1Dekm/0/A5oR32GP+HIh8oZJyR/WBODJwAIeHAzPWzKobu7MQ0B/h0n/uqvbmDAPpE5LmalWCjlDYnXNJC7NprHiZidajGo5v/RdPRWAc4gXiWpuGHbdMI4zXV7Pe0kJ7xDA4Xx9YULMZnRzAmDVidi7Uv3oWmBTmpTglgBRxNIFbdZv5AZTXfgV2iYuFy9zcXkZStI4rhF95wcmXABKdOHV25SfAOgLPmdDcaEAYRdpltS8Pvg1AN7vJI8OqAIKhx9vVm5WWgm95arzrM5KnPERM8B0Cb16CR67UJ+/QoqluX+d9XMftmY5dF+h8XiDOfp/MMj/bEv1DtT0rd+CWcGvUyAUHzSTMXXjqXFTjoa2tOfPPmg01WY8MkYhSHs
X-Exchange-RoutingPolicyChecked: VryntUg4vWbMIvQdMRthVUz6A73Ch5+IxyPA/LV7RjV1tHpb/BIk7RYns+eB13uU+RdFImaYMRu7QSiSzmEXIci27zTaQs5Sb/77wbhoUfAyvNlVKCbDZoqbZyQGbQDDt/YuyTys/VIpzOU8z26Dkde6j8/r1wiXx/DnyIrAEfgRyWKmT6Bjhgzxx/hYaVBAI8Eyjtw1zL9GW3a4kgkUhijhh59t4o4vB5S83zd4CZv56hQ6dkrFbp8NnRkfaqywF09XfSSmutDaranM+O1fxn6d5Ak7Lo6KzKgaO4WFkXEPszDeESWlUJ1lotYXDLjoSOETXqLJ/imsutMLYuhWbg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:51:29.2707
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c0978f-6394-4604-1f52-08df52f8640f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB7412
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MSBTYWx0ZWRfX8ejWruBNCIk8
 aovKzlWsAQaECeEUNrXxzhD4ygKFX4iUtEBFI6pWBcqsgowjaajziYuUhQTZw4h7k5nZuRFyWIO
 C+WIFkV/ZtNt335d62uiVyxm9gJaIRM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MSBTYWx0ZWRfX+LA/G4V1L0eu
 JkBhuf/j27N21wwVBhhCbQ5/tm9tVwWBsiyLpxkKvj5cSTIZdY3J+ZJTJGaa5G3lb7jdyZxoGBc
 7R+cCIaJYVv+7ZBNyinXyYlpMFau85GjyN18mNwWQOx3W8lmx6kLPcLDfAfOFaHGzt5NCbrulld
 QGWAGIs7iKOxbHfpbPJ1jP5twZOyNcRPhTAry3QX8FWinWBDbWKN9FAg2Uw6sWqpCzbq/9TBlR0
 0WEeJvgKXZf/c9WBn2cmatNtf5wSUt2aNyQXaOdla3xYvf0OoCc4uwhty2v151lcxiy0wpCzLh8
 BlN9DJnTg992H5PBy3ZWvpxCKLtKylJ7R/GQcsWsemMhJFZZMmVJNDBWDw3REhyM6gHLCY2vlCd
 PLPAOs9GVcoyMaU3PXUUt/jZbIMAnerHpslVzKurCNfyVYXxqv9M+GlAK9c5CzLHEis465HymeO
 VHT1Z3esYCpD+5JkoXg==
X-Proofpoint-GUID: 26n4j19pTCQ5_Nfd4jVFSYTQNnxB25sH
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b144f26 cx=c_pps
 a=Q/wuv1ctlB2aVCAjPXHW/g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8 a=a-CGDwnwlSQS433fJNQA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: 26n4j19pTCQ5_Nfd4jVFSYTQNnxB25sH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 malwarescore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050071
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Sat, 05 Dec 2026 17:51:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20610
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261205173706.3173-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] meta-ti-test: also update dynamic layers
    WARN: Commit message does not include file/recipe name: meta-ti-test: also update dynamic layers. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] meta-ti-test: also update dynamic layers
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Sat,  5 Dec 2026 12:37:06 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 4cb0b0863e05faf94cf4f15f5c0ad702af79aeb6

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Denys Dmytriyenko (TI) <denys@konsulko.com>
- Commit Subject: ti-test: remove pulseaudio-misc
- Commit SHA: c956b4aab40799bcdfe523ba6ef83e75b53d45b2

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: FAIL
=========================================================
master
=====================
FAIL
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-bsp/u-boot/u-boot-ti-%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-oe/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-aragoconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-core/udev/udev-extraconf_%.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-kernel/linux/linux-ti-staging_%.bbappend
    
    WARN: You might need a " " as the first character for the :append. (APPEND-2)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend:2
            TI_CORE_INITRAMFS_EXTRA_INSTALL:append = "${@' initramfs-module-dmverity cryptsetup util-linux-mount' if d.getVar('DM_VERITY_IMAGE') else ''}"
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/packagegroup-ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-bsp/dynamic-recipes/meta-security-tpm/recipes-ti/initramfs/ti-core-initramfs.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-ti-test/dynamic-recipes/meta-qt6/recipes-core/packagegroups/ti-test.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



