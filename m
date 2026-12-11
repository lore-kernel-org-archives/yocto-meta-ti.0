Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17644.1797011223262128799
 for <meta-ti@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 09:47:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=n/phjf6s;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=CjQMbv/J;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGtmEn3767091;
	Fri, 11 Dec 2026 11:47:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VDyaET9hawwYf1sFfOsCT/y8AYfeMdUm9Q/jInYup
	wQ=; b=n/phjf6scsUCnD6VUIOu4H2IwyFlvQ5z0d5hukqhNo52KW6H8P8fNvcey
	yz06k5kIBVUTGXXSF3xIYj1Dr1v+GmH+hUpMSfmqGnmg5RS/M3qTMlq+Si/Wu2fF
	ee48mLWVkv5JOAmTNrIceJIEsDMpkOfWqoZt+bff9l4iMHR2/tJ8m4iqbrOhPB0U
	40Ww8i6H7OWuTqA8xNw6764R1swAdZFdiciB6Q0b0Ip8uEhKYI5GFZcEm0if8dM0
	i6KIRODHkf8kv+UtZ4WOyKDqxtqGLS8Xsawm+3pEUgmxyQDdv0rUe9ZjebTdUqx6
	WkYWycMtlXzK4gPUANbqunX3zMsKg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012008.outbound.protection.outlook.com [40.107.200.8])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jgea2akgc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:47:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zGqDizTjdYYc5uxJ7qN5xL4z6aPE5tsSp4ctvVcuTxxK0nvaxifFUoaNIGITQTB3Y8iXkGABL+Oa75vPPGEhZ7isKbNiJffS9v+XIhqlx5moXW5IsUF8Bdio15ME3B93T1iAk76h44AeDg5IISI90FwF9eZoDWNs4mb6+a+ODNrlXdq7HDQUeuk5Se6AM7dnO4MBia3WjZ2dtQY/4fZEHFl5n6tucX0l0dBXteGysGDgCuWb0BgFQ2IB//TL/H0WVf1dgbTWwm5i713eu4btSrfk4uKPVsj2eceH2esnmSCc9CWYWsq2yhXfGUQhMPY0y1FGKOlSe0No6uIBqFDikA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VDyaET9hawwYf1sFfOsCT/y8AYfeMdUm9Q/jInYupwQ=;
 b=ck3VF20vAsTh7xSevPxBPD0Un9BN18+8YdRSOCO/PJD0h4/hdItCa3qb7a2+Ft+vX6cXsD6BMW7geMbs2Df+3vtsMy2R/EpkMRMFPHGBVlGCCXy6zWZUaGcEl1Pvj1HXjtxLT92obZWZc4nCVZwNhBYBdKNGm7pdL593v6ocePXiTpu2t4VofJ1ro6HDGY5Fn7yIToQhPtvlz+jRd0TMPzq6rOXrwccCThfkyw8PlBBmUwjT5+D6rvQTvyoT/tES6VpZrtLQy768rI4UOvPS3S72Y2hoAldeAL7JHIgCdANNtZh6PY2t7fb36J53/xY0qtrUHE4drPbVooDW6TilBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VDyaET9hawwYf1sFfOsCT/y8AYfeMdUm9Q/jInYupwQ=;
 b=CjQMbv/Jq89xTNeU7KzgbAEOAXUWRauP8/i8PwARGzzO5E09z1UN+SrcTf6OBrO5rpBkT5/WWWRrJAQ3uWFy833amDIVXnCGUVljnlPnW/BAhKoPwLEI6aVIqv2SnjGlyS4uOcLlLGWKgMKrHqzNHIsGcRgbExTORS1/XoJIV6XPfJU+B6vgsxcDp8fNHcvMDxNwOwY7SbIW7x82QAC5MVP0G09vipBlykCDPsX1Jhc2uoxrS8bcw6cQMZLMJfgIdFqN4X8P+8HvZI+CpGZjk6daJFauj+R/OiFWoyMhO98KuaNjQ8iE2ptcx1fCRJpQ34RfoBQij/txZVZ8QLNrtQ==
Received: from CH0P223CA0001.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::32)
 by CH2PR10MB4213.namprd10.prod.outlook.com (2603:10b6:610:7f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 17:46:57 +0000
Received: from BL6PEPF0006C3DE.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::85) by CH0P223CA0001.outlook.office365.com
 (2603:10b6:610:116::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 17:46:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DE.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 17:46:56 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 11:46:23 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 11:46:23 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 11:46:23 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBHkNAC2745590;
	Fri, 11 Dec 2026 11:46:23 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 3598B9A9C3; Fri, 11 Dec 2026 11:46:23 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: <rs@ti.com>
CC: <reatmon@ti.com>, <denis@denix.org>, <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware sync for gl
Date: Fri, 11 Dec 2026 11:46:23 -0600
Message-ID: <20261211174623.1465306-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261211173030.3752995-2-rs@ti.com>
References: <20261211173030.3752995-2-rs@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DE:EE_|CH2PR10MB4213:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c8ef7ed-4ee2-4a92-5202-08df57aebfde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|261009223027099003|18002099003|22082099003|261022105027099003|260925022911599003|56012099006|260925021911599003|261026121527099003|260925021311599003|10067099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: TRXzni2y609rhlcatuJKI6iu6S8W3HZyMl6PpfVu+IwKDePIx5wOSLpSMbCOV+zo+B05ikJC62AWLxrfIIZQRzl0fnNFUHobbbMOBHkSGEl1hnqUkJ2IHafRi7fwHZWFBHImDrf2HIeV/Fiyh52W3fpiCj88C3c1ONQlARCZYUD/eTTaHYYUwaqWFVIZaDbY5B+zi0JxfXNyGLU76a+0VnuQQ5kfHleYD14EBD9BVHPUrS/z1/NIHy3QzD2qt6WAQTGnshMa3BzlKIy0VF3FqgKSpqC4OwuDB98E7sGwnfUFsnQW6j/JYd+qd55AeSLdlNHMOtRiWiluWpUw8TbNGV7PHqouhtgC4vrFHFVQ4iuSQotAjWR2NS86u4xWekNV/LJvtU0/qVxhEiodI3bw244bX9K3IHdI8LQWZEQ5nviciFasDXjPHzYQiuIA72e/bdnCUDQN4hzlaXsHiNN6B3iRfDSzvJZndQafX1wYMI13qDD4+OVyjAChXJEDV2ifX0H0wx1da0CXsWyH9OjKGQd2rY5VtEAETPikrT1JCQZcFR/fkRcHPFOz/AN3Q627cgCfpIo0w/nmtlXp/vDdYF5oAA+/J9Yeym3KidtGY5A2D6t2VSA/rW7J/SOTXgLcIASA4VYURv63f8q/omm8+vn/Yi4fiPjnxqKTYDHvQmDP453tTmCTbf/4LjpRDd8OoORLAprfOCNhx4qq5vF9bA==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(260925022911599003)(56012099006)(260925021911599003)(261026121527099003)(260925021311599003)(10067099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XTaBJhLpRyYqZ938B/gVs/l56N/xHOp19oHWzXDOpDSFCg88FWQbx0LXymy7Ga8uCMsYMq1FgPnXJxGMtvCLmc/k/YcV4yx0r6fIMWw880zLv9aINvTR9o1EAGhgMraJxKsw1v4sNhv3ucZeua0Wz//wED8S4D1/vn7hhOWJsU3+POXwwXC33X4Gw9zRXhlriS2ZCQNXsBWOu8ZWuv+NuI17jWkUWs40T8RK8e7MTIiig05BhrrlaeRy2BAEB5LxF6vrPGIezhGnhMv2IWTJzFQKhyn3s6brfhmSXnAeVIZ57ApO6ikjEkPhjWDRruiZ51xDPox1WIct1IoTrODcAi0y3gz/LZglxxvgs06QdcsJjjd46B79P1UMMEGepb15zpRVO5N6jiq6B8xLGhQulA3sCnWYsgqs++obObTHRuqZYlPEtEbF1i0+2QXxyGs9
X-Exchange-RoutingPolicyChecked: M6DEN/ynIPfDs5lnf4n9fA7rrPCckDJ01S3muaOJxahYkOTPucr9fTX2baUIbA2xS7s2CD0Aa9Rvq6Khhyzj4R2KKqDRuLzWxJERGJcyPuApUK777brQXngCoYqR6Yff8KTgLYqUAzXS1sjJVW9FdHegqKpY8uGR9MQZoiVGpH3Y5PIYpmzh/P4Y2eHn9uWe74FiiBCsoSlxc9WQdPw5RRjxJvj0rkkUi1JpWaxBFucMC6DemTHkozA3bWxwpLqu6nuwywGYkdivc/2Q++Hr0YPAdO6S1gtsBC0SX/gex3XHl0vrynfbMqd4jtsakSK3GEzZBU1rCg2ylLQ9miEnTA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:46:56.3718
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c8ef7ed-4ee2-4a92-5202-08df57aebfde
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4213
X-Proofpoint-ORIG-GUID: MrF9UL6ti7o3xTN5DdEELS2G-8kWptxp
X-Proofpoint-GUID: MrF9UL6ti7o3xTN5DdEELS2G-8kWptxp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0Xmle+emgErw
 DMMFTpB6BNvYd3TBwQ/TDgFmZbsPpgztLDB2KlkMq+iFsH9cOnG8YvUpmOtHjPt45YpNpmRmwwV
 Ej0+0fx+yaTgjKD5kBu4xcGdyJFdwpM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/qZH1rzzvwIw
 uE2V7KIiZsWtgk0FWJ8k5IMDvVQ5khXwXqGJVgCDDXuSAl+UTiLLNcCR5J0wnVzEttDZcyBqY+m
 pztIr9QASqD9dHjRyada0Rp/evKATJZ4zvnuCvm/V4LHqx0YdQt0Gw4/ZQwV6AHQR4sw5AvotRr
 o3u5KvcgupK0rcfUqVCIiSw/u8oGDjQfAjH/kakWzTB7CvmNLvBCBINnak28wJOat/9YhZz/7Z0
 XEWTTlwkxKvornReOueEpCQwvB76AMGchPGYA080d4pV0I/8xtW1mRtCBnRDEIKEQyJ7QKs0dz0
 6nMWFVV64raBugBmZhPMmFBpW8Czk3UHQ2ooMHsslV4MldjGwI24+VcNXY//ZVHPxoMe4Lie03y
 POsiPh6CoNY0t/4Pax3FnaXKSyLknG43zrob8TSc7SZnRR0juKyLUHXsTTZcttnBt5EFGyH2J51
 3Qnxn/jt7ZDczGZwNkg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b1c3714 cx=c_pps
 a=FIc/ztLQykAcit3pFYQDUA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=sZAskDtEj3taIErztvoA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 spamscore=0 clxscore=1015 priorityscore=1501
 impostorscore=0 malwarescore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Fri, 11 Dec 2026 17:47:08 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20623
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261211173030.3752995-2-rs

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
- Patch Series: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware sync for gl
- Submitter: From: <rs@ti.com>
From: Randolph Sapp <rs@ti.com>
- Date: Date: Fri, 11 Dec 2026 11:30:31 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 1417a9ddb3f05e0d74be7bdfc48cc1242986163d

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: u-boot: Update ECDSA signing to use BINMAN_EXTRA_ARGS
- Commit SHA: ee9e565255646548dcc00b0bc01aa890a90199c9

Patches
----------------------------------------
All patches applied

wrynose
=====================
Summary:
- Patch Series: [meta-ti][master/wrynose][PATCH] ti-sgx-ddk-um: force hardware sync for gl
- Submitter: From: <rs@ti.com>
From: Randolph Sapp <rs@ti.com>
- Date: Date: Fri, 11 Dec 2026 11:30:31 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 1417a9ddb3f05e0d74be7bdfc48cc1242986163d

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: wrynose-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: am62xxsip-evm: Fix default uboot config
- Commit SHA: db64208573c88e24f54951ffadb3c521b961088f

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
master
=====================
PASS

wrynose
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
master - PASS
=====================
All checks passed

wrynose - PASS
=====================
All checks passed



