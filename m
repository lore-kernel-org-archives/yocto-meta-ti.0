Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12842.1796137751652327803
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 07:09:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=BNm1EyE3;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=JcbfMRR1;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6GEe914805;
	Tue, 1 Dec 2026 09:09:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wd81VrW9NplKDnJADY5EMN748mtyFIdLrFYYsU9pw
	Do=; b=BNm1EyE3UXxH1eBZiX9c73nihPGvT9aqXRKr8gALKiSS2V0f+Tt1EMZR7
	n7jrrqpGT73IY++CX3WWQ9hQ4Z1hbWvuedc7wpyZggMOE2xavTmCAMHAqqvtmExS
	CZMEDOLERs5nOVhTAcNi8NBEdalCgqMYO9esBKgt612cpXLU4KZeeiFHITwQBh56
	T3VOnCY7nb8bmM5nyljvz73s/oH0R1uUhPZC94guTZN80IZijA4wHqch19+Z/set
	wHfCGe/2jKDIsKwtPoz9XNS5da03ZFEFhhdqsi0lT15PlOd8TGtJkcbaCwKPfgWd
	uBDjMVgV5QaEJrVmODlp7ozAQfwOg==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012000.outbound.protection.outlook.com [52.101.48.0])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9jy3ce8k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:09:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dTusL0+yTqN7PO+iGl7v5IpulYyxdDyIOSVbe4GWGxD3u51vZQHNpjaYF4ZIQahstbXci0MOPi5c3BnWcMYB7qjOdchbbHO2nDDqdg1tbroJGMGBi/dQmLinSK3rIZQ+yp5DWf1TYoss77zn3j0x/4DzO0u1KFgeffvmY4PPDDRlTt92TLzREd9tYg6Gvo3xXaoHfeREuyBCq/uzEZRcrOncWExGeBmryHnQ9d4gOQmh7+IA6X3Aa5vUK5euB4r8z6gEgCLQBi7t6Gs2EKo4yRajyKXx0lDMAkzOhuUhN4HfYNKMmvU2Is650sMWfs0KovsKxqQn1rfRC88xMJQUkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wd81VrW9NplKDnJADY5EMN748mtyFIdLrFYYsU9pwDo=;
 b=UMBvuXQmVu8QvZnfvDp0sHG1ZXh47Am+HN91a65Z6xuMhSYH1cqHj1y19VjASPyJisRBWjhsPXJHIo0BHNThAyXwZsZTF4lPrKpwhHfwvZZZl9KX0zlyuPBcbKDfqkz2ULD4p+fP9HWwBxB48EMVoH/v3IuHxL/xhbhkyx4/rwIVZvDQYS84nd2og5u+nKNnU9/DOfL7wqcstXibImMDhkEV6bPpzaRnJNHFtANcc16B5CYu+kxL/KvpyIXhiHbp6sGYAPZZ5Z06GbG5yJ/AQokF2NpYvoNFSKjneqcIu//8pK7TNPaUAAA8WWv4y1j/9QJxDpTmS/uKGDB1biPuvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wd81VrW9NplKDnJADY5EMN748mtyFIdLrFYYsU9pwDo=;
 b=JcbfMRR12wS/RRFYh+EqD/gdhPEJHlyfOStITln4dAH1Z8pZyI+nNBX0KIeE4EVRhjlIXq/ko1lb6JoJxc1lBuC4YwoTenlfhS7zOqIh+CO6MVw4oKxRsA7tGhLPenl3TvLeNYLToL517y0ds2omB7CULTq6JNuI0JXf8GlRCAEtMmY9rillcEAxAQAyfEApK7YRBoLOMKkDl5krXfZxB7KCFIjFmISSXf1xpuv8cb2qFpkFMkOyxezRJEGmf7O/SPFrndYf5pnuL8WfgX7kati1EXuCa9HKqM0iojy11qvZjQOZE147gLQPdDuFCSEd5avYUBRVQQXNWjcHZivoxw==
Received: from SJ0PR05CA0121.namprd05.prod.outlook.com (2603:10b6:a03:33d::6)
 by DSWPR10MB997803.namprd10.prod.outlook.com (2603:10b6:8:36d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:09:08 +0000
Received: from PH7PEPF00000013.namprd21.prod.outlook.com
 (2603:10b6:a03:33d:cafe::32) by SJ0PR05CA0121.outlook.office365.com
 (2603:10b6:a03:33d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Tue, 1
 Dec 2026 15:09:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH7PEPF00000013.mail.protection.outlook.com (10.167.243.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Tue, 1 Dec 2026 15:09:05 +0000
Received: from DFLE214.ent.ti.com (10.64.6.72) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 09:07:57 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 09:07:57 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 09:07:57 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1F7u0Z2659786;
	Tue, 1 Dec 2026 09:07:56 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 57A559A9C3; Tue,  1 Dec 2026 09:07:56 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
Date: Tue, 1 Dec 2026 09:07:56 -0600
Message-ID: <20261201150756.3744080-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201145118.4161788-1-reatmon@ti.com>
References: <20261201145118.4161788-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000013:EE_|DSWPR10MB997803:EE_
X-MS-Office365-Filtering-Correlation-Id: d6fd18fc-b60a-456c-d5f2-08df4fbd0ae1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: KsOhXC/8qw+VOkOob3IXxy1bHE9u5TmmH8CUG8Qc+mPctU9t0VzJMyE8/Uhn1Xvp8xPkAPnU6668crVKqx1pLcumTH6jly85JJkl4YtLNQmJTb2xKxjP9cewFLFvcmbZTaUcN8cXfmqrDzTzwxN/gf79Avbm6ozyrRs/PACjFrw6f4Ts27kdTnhHCB1QLIOWAFyRJkEVu0jQMVQurnoAyktjmaXoF/oKiKEZhXCB2+k220oCR/KVF0hqNV1SuCbH3orykLB+/dNEcox0DLqe344m0PYQT70ANf5UR5/hpxNWBvBtY6+QC8c7nyQ/6/Q880SdENJKj0AK6GyIZCK5QTWljM688pWeTSb6Ef0AT1GUDsuy4gh2Ie/IXs72nm5vYVqJD7hrnAEsD4puXzxdE+iPMgyXGTlQMUPQR1FzgjY8ExVBjEWzOB74MJm/W9bEL2lco5EdvMO+CQlHxZbhGDdO1STtVVxYPVlLuTOWAvxQVm8kJ+kP5OdLNL4L7INC+nP5Ac6HZWsi+VIs+NXx3wLHzZaIAU4+lwbZ7uKk8V3MWeD6spi6Cw0tr7bbebSN4MYqaa0eg2Yrz9Gy/WpIGKEliMfhgd/p81brQFPdI7m+TqUbbpp23wey8NoK0HiHWx3x+hCOnQ1XuCOylw12Y1c4vF0jilP34G5GhettDWaWzihSSanPhKpU9jyWEImBNYPxGqI0r1ZnVspJ9Ekpew==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: G1fH5gTXcRxlzD4mGogg9hV51swn6v/7UQ/AKudMSTiwZqNR+BS0WyIEnSs657pJCJYned1FIAZ8CiUup2RRm3+H7ON+uMXnqsXhrOVTArfMFVY2xySd1dhVBKMpnEHO7KlJyTYDtDbFwovuH1W3Jg7EcgXjffYUB1EfJC2oK0KdfFgR4Vzwvngj0bstXEpVRj73TJVp9Bd48yhDu5gAV/uGfMkMR4G7WtMc0+Ni6zatzX8daL82angsvnRYY5XIri1WViWXuP47sSpaM9NFGXVBTXZRjC+P0A7IxsCKSpSHjN+0040Trq3edlovRHnj+7dQprU6DWZrWW0nxCDFOj+FTpGYaGaX48IzgaUJJUs2VAzvjZgPqYm2oSB/Xt5YZd3BH9C7qKVhzI2AFqLvylCdGW2uvVbCUYO2peJO6MH1gNrsK/iZkg1/Q7xF7lR2
X-Exchange-RoutingPolicyChecked: f6Vd5K4C3FBasesGnYTpvjvmk71d4RV0GeKRyGqEQtUEkB+Epq3KlAf3kehQYdGTmD5aLdNtfjlXBOqASSDaUjo2ULOwJiH/0CJG6mXA4CgCNd9ZbMtruqdYLteiESdpsTlOV0qHQ8osHxYrHdkWgfpRon4tOBHFPOGSGmiaxOGBWFHdiDLfFatCVMvK/+a9i+gHPqtRiKDbtE975akOl0Bml67HXw/sAAlKRF4kmPeezJ8YeTJ6t2yi0987vR8pmNiIJawCisoQY90m86YWmbDBZfTL6Gv5cieHyglih/Pjrvt41RfP5VvonxUQGVDpXb5Dx7A3nOQ1/ZDjxC3gfg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:09:05.8765
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d6fd18fc-b60a-456c-d5f2-08df4fbd0ae1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000013.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR10MB997803
X-Authority-Analysis: v=2.4 cv=S59MU4sP c=1 sm=1 tr=0 ts=6b0ee315 cx=c_pps
 a=Ftf85+eZhIav1RrYVnHJVQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=5nhYJ2f1ZJSLMJGqNIsA:9
X-Proofpoint-ORIG-GUID: 0HYDa1U0AQCSKk8mK2gp9IaxugKul4Fy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfX7AxMhWz3a3mB
 ThY/f5hKu58aGT4cOqsCkqocRTgrEIO0k1O+aHEm9ACjAYF/hJbugG2BRyLmJ1jLa5hv1hjOBam
 q/Cxtjbfody2R5UiaJXdLqrjgIVHzkHeCwG6tteju8fgHo8TYWTm3kKMq6lRLoYEgQLSk5dstb0
 Dgb+O65evRzWAV1B8BflF4CR31TFJpaLF2KW5DpF0mNflBwvm2cgH1qEWD0Wc95+oJ1Vi6ZPxiQ
 1OfC/7lRb+63k/LnERJnMV8eY9KkKc2Uooi/JqG8A2+P0gGnBs/kxjpPrqVFR2VMWm93nYjFEdT
 2lJoTmg7G7iz4KSQeB7NMoYjqUlAv77oDL8U5NZ+q7zvlT0FI5XkqtIlIvdJ9pqMG9WX/Yu6Ex4
 ED3GlX9zxlEU6HKQ2JQrDqvXM+IQ54ex8YwiHdaoDrhVgraycNVVr8UrTJHJSHGtmSILpG/nVDQ
 /l8d88MXN18U6/+oM7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfX+5ku8SfHEsCf
 rYbO5HWLBieK8EKkkSwyROLDIoYuy//mVnFQU2WhT7oLWOgIk0v/Gh3zPx7NDAdtNQjJ2Lz9DTZ
 mTL0btMj4ALF2vKDNhPRhs+ENPYy0qM=
X-Proofpoint-GUID: 0HYDa1U0AQCSKk8mK2gp9IaxugKul4Fy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010060
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 01 Dec 2026 15:09:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20581
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261201145118.4161788-1-reatmon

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
- Patch Series: [meta-ti][master][PATCH 1/3] linux-ti-staging: Add initial 7.3 support
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 08:51:16 -0600
- Num Patches: 3
- Mailing List (public inbox) Commit SHA: 82dadcf97e05595aa4c65c29b4cd70d4a00a7d78

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: TEST: linux-ti-staging: Add testing dtbo and build command
- Commit SHA: 752bb6347e2df14d55db0f5daac3ef3017c858f4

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



