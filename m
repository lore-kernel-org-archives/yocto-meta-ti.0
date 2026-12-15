Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3520.1797362506110481177
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:21:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=arLC3Mom;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=PSUT4Bu2;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICdUI1757122;
	Tue, 15 Dec 2026 13:21:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=IIbkeoXAyWytdMtOXogdFCKgJveVj/4NyEgW3gvDv
	60=; b=arLC3Mom7BNDb92UJThck/MtJkaWz/AjMkbt9qw0SOU7GSzPtZi7BF0qk
	DkN0snS2y7A2C3YCsSZYdpUFIrN1k0MvrVpP9eUDVkD5I773Q5A8NzKWJDaCN5EF
	tDUAIU0HkpYpCbnG98+AY9ZgUtEiTqcndk1fjxZYfSn8AFHNqPdjNwRLnNwkgwue
	30TJ5cZI/jWHidTBJc5U6+NWIURN2e3lBJa/oETlM13uWzk0CrC4ouaXkWH963b3
	HQ2GL7FK6dMIYUwszyUwrl1duz/FbtcVzaahBlCTv2njk/l0atXsqClfzXg8Ex4Y
	Fpq8GsSNLPQ9JByQv/p5L1zohGVUQ==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013040.outbound.protection.outlook.com [40.93.196.40])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxkjgt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:21:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLKbyGq+wbvd3W6utSPwpvvPgXejNw/752b/iJX3b/Ws5T2x9WyL6WMSuAfOYnWSSL9QuQnfCuU59CGypOw2XLElG53s6P4Oi4j3dH0wc+fSRo207j/A5DoOglHPNU4FO0swcveBIYT7+azmf0m1LaGWZC51JiIyCYWdEbrjwune1j1qfz0spl2GY9FWCT53FGS/JRy2TUtaD7o3oxylShmB7cx/xQT8rwgCmHf6IYyronx+4bk8VZjGztn9Sw/7wCYh0tiaNx9SbtPdqP8IcxBPjHQNlZavQsSKD9fuYTcOrOwXu1rTxRIf5WNUQ40s7NsyAUrweNQGAeKGxuDZ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IIbkeoXAyWytdMtOXogdFCKgJveVj/4NyEgW3gvDv60=;
 b=fRvy9pey9YOXxEQhSzMA4oTEf5OpzJV+WVHr1kGevyKqoLi+b6/Z/r7FBfl7hqoxk/MSth9uuTpWcYRBEV0tWx2Njdn6UoCZK4LH5A3+xwHe972THcBhYYwlmQupwdZ59aWkXwSvXUBRjOvLZ+aYZswlRP71WCctqFRH0GqS+b3ToZK8WsTpm926Zf5aorgyFcn6h2sTqaf2NEetb2bhKeP0kmDaz4Er9nclzK5/CpaxjcBGil5AUHZrtL4BLJWnykQLh1fCigM0lvRRLK8ueSuCcQXlD79ZWtlNf+CmzK57V2AlOyeUngJnnOjC9n9w6eg1+2i9rl7rX52zLOiIeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IIbkeoXAyWytdMtOXogdFCKgJveVj/4NyEgW3gvDv60=;
 b=PSUT4Bu2FBHetXNkZvnQzOVT9glSoYfwySxXbZPEcjFRaJj36OXfy7jD8uHvssaFVAxZBV5df/dow9MQBZrOj+sSv1WqQnSjwxnPMGQEcK1ReF/Twuj/E0sMbdZeqJ9c9aC+G8Nhiy0zJeVtWvWsKhMVoMO27lGfrv3agCOslOt67i/RLfBcqmAIHz+RRebde/xiAr98/6zadqCBTJvOTrYKXI/OMAAUC2qQG3c5+3M7v4EYXd73Xy/2YDRXYWfC7sQirWIt4DtgRpBd+eZOWdaM12n3KuYbtCf3uBEodoZBBZKguZYgf97Y8TbnGtKjxubXqY+pkE0P/GyWBmXcjA==
Received: from DS7PR03CA0272.namprd03.prod.outlook.com (2603:10b6:5:3ad::7) by
 DS7PR10MB4895.namprd10.prod.outlook.com (2603:10b6:5:3a7::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.19; Tue, 15 Dec 2026 19:21:36 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:5:3ad:cafe::79) by DS7PR03CA0272.outlook.office365.com
 (2603:10b6:5:3ad::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:21:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:21:34 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:20:53 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:20:52 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:20:52 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJKqx0581732;
	Tue, 15 Dec 2026 13:20:52 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 04B9A9ADAD; Tue, 15 Dec 2026 13:20:52 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-ti@lists.yoctoproject.org>, Ryan Eatmon <reatmon@ti.com>,
        "Denys
 Dmytriyenko (TI)" <denys@konsulko.com>
Subject: Re: [master][PATCH] recipes: convert INHIBIT_SYSROOT_STRIP to boolean
Date: Tue, 15 Dec 2026 13:20:51 -0600
Message-ID: <20261215192051.3413549-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215191730.1611551-1-denis@denix.org>
References: <20261215191730.1611551-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|DS7PR10MB4895:EE_
X-MS-Office365-Filtering-Correlation-Id: e84ceb24-8d8e-4666-91a4-08df5ae0a236
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|261009223027099003|13003099007|18002099003|22082099003|261026140227099003|261022105027099003|261026135527099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: xjm38kkcwhZhtMvXklXf3FyZCQZELOYgPM66/YRuHoxKmssExVlLeFjROJPMjY/6k+YbIJffHaOESTzotUKxecMvcnhJuv1urRGhdS3eUkA44FsNGYl38H5f89LlIEq5vrSsrPHqbNvos5iUHdyiVVU+YAunb/xQcAObeDLJACtbVsoqQkS3Bdg0nTX3r6XWRvaT8OayRWr2TqkT6EagRHpEUSXSFy+9MVO2Gj/jqQQXiXi5bMiYtCqFLK60tqeejjDAqjlw3CDQThAh0yBnnMxDDL7dFyRaJVbiuGPneZjjpogk65ZqLi8eyJ52/kahGyeOwNyF1qlTuWqMRsWvL+fU+20kAge+MOqHqaR1o3+vzLEIlpak5DET3GlapkoHQG/HzthQByyE7lxBQkZRoxtxyZdCeLyUdo9YdP+3UKTbRzbezVlNhr9HiLezSvsjyicIc1kH+RWwWX2AbVAhKWyICREhH9fpvnItHSNMiW9H/LLKilVb6dOGo7hSBLmcFFfzn4DH3XlmFm26wVihQr/KDrjMuFwAAPC0iBSmwk80o4T4un4FYGYljMMIKgMm/Bmkb/1eshlzNld4I5k6LBBw8Yg9ya5C7HfHsMxgpAr44UXxZpLonulDhVgbHXq7
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(261009223027099003)(13003099007)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261026135527099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mDdhb3H1dK6ZNf9M8JM2N0r3GpAYiXavBHdMEGjpMPcFjIPV8Gnv3nN5FTDNKjTuw8/edeegmyQsUBK8iyIHA0XTqZ4RUxmZsRBPbkx1Eyxww+cJuCp7k2N7pWKr7t/r4nQAWNJeCxavGLdFUo9oWQq9mV7ke7jAHzwgy9WU9k3roTjP4qTf++P1lTCWqWMWoCpAa6hcr7/Whxmnp4ZrKaFjpRDg1nI1riJ5lb9Do1eheKoiFRd1uEy2360SehjvnwhaLRJMjkUl5BvU0tCMjqmiFrWX/3m9i4OkKqXnhQV/eutZX4Cg0ISa7iO/+p2xEDB5ua46qvfmFEv1tGyaA3A3dIKzupFRYyPFm2pNTww9jjV7ifZI/yteer5NI+1skBPwgf6tajE+ZZiGIQcX/yWErus/8loyljXNNHJO5wnGJrUpIsRFo470J8he2uZt
X-Exchange-RoutingPolicyChecked: LDrjgk/IzkeQGAmnwEypZe39e+LLfBsUdHHjrWZsY0aCUrQ+Z+LRKjI0R4JDK7oZYMreNuY0KcnjLjWm1GSrq0PriKYPU74Q6m+VLgb/yL2NBnRjpPxuo0ItC+eiFlffKvROJWAHeCc/KkniBgP48YbxLUVsp+LfApVJ5ovj3+QEXPUQ8V4uEBYyAQ6kN8eTfIrv1HEf55FleL5HmoaVf5UsFLbUeeya7Pw+BnYShQxGIZZuCFS86dL0g6y1RmXzieGNMUZD5eZl8VEkxTAH6DgLvHobfovhcS8zdQxtS7wN6mhnYcSzwVaPcY4RMjH31TsmTktHZcLMAxj0QQXTJw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:21:34.9470
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e84ceb24-8d8e-4666-91a4-08df5ae0a236
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB4895
X-Proofpoint-ORIG-GUID: lgRXYr4FMDc9BJmCGA-WTty7_JBgFzN2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX1l53zgAAJZ0J
 6irTqVTw84wmVo+gTMM6vE0PJaij6u5inRlAvY6x4vXv4t99+vKwsCE+aXuicVv2EEJftVRzPvf
 mQYkC0Psf31/B84B9FD04+OuNiVrIZy/79+/YFYxETIi+QC58sZvnBEWTh6p++Yb3xNfJhtbFEa
 mubxsDPd3D63W/+w21YJM6AUSfWEKN61m/X4Ue88ozOrFAIYiMC1c6NPKDxJW+k9YKeJm/54K9E
 zj3Ws7Yz0lNKxNmDdcghRcnHtv5G17Guchi3wjkHp3riLyNKYxQy3/OTYl4qGOLGxMzrzi0InoO
 WQsahxlG6O2ySm5h44pN8Ry9kRtripjMYbRTnzIj4ime2vF/xgLcxETLcKPhNs9x9/BgiNyvafE
 EeYgl3pQfiyLT+IKIYer1nqaR1YxPEMEM/lt8++klqdK4E3FtTKLwFNm2+dQ9Iv/CkAczqK5I2w
 /5JVYOqFjH8qrZS7l3A==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b219347 cx=c_pps
 a=ir2fm1PSN58pTRYNFrLYRQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=sS0CmsTIw8iWv8X9-4EA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfXxpc0pk8AZ/Bc
 VonvWu+c+Wb8gucr7SsS4jSeENO6rBru0ds2yexLvsh62+Km6bG7iuaudzXNV5iHet0knUow8je
 7MR0pZRH5elM3qEvmYCyqU6LtL1ymz0=
X-Proofpoint-GUID: lgRXYr4FMDc9BJmCGA-WTty7_JBgFzN2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150077
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:21:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20637
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215191730.1611551-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] recipes: convert INHIBIT_SYSROOT_STRIP to boolean
    WARN: Commit message does not include file/recipe name: recipes: convert INHIBIT_SYSROOT_STRIP to boolean. (COMMIT-MESSAGE-2)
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
- Patch Series: [master][PATCH] recipes: convert INHIBIT_SYSROOT_STRIP to boolean
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 14:17:30 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 7e700927fcb2a3f9449e9a7f7745e4816098f3fa

Applied to:
- Repository: lcpd-prc-meta-ti
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables
- Commit SHA: 4ef85adcd6375a048b34c94b96e84843ba890575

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



