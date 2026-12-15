Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3718.1797363175715598548
 for <meta-ti@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:32:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=isDB0XV2;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=AkYwnovY;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgCS1373299;
	Tue, 15 Dec 2026 13:32:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=B2aWm8NAVdyKoPCkYjV76vCG+SuSIuiVM1Lc8iJwd
	CM=; b=isDB0XV260GpojVaXqeIYF4AKUtihTHW9DUu9CQWNn8AHxswg4J2S0GqC
	2OQLopveU8NMdyXkwjG3CvCdR1G1nC6UQkdeWvQzgWnEBOkjGJcnT+R/G8NCpSMV
	Pev9aNwiz+df5PTyza07OpZqJIXjdT3Z2thFJ4OmXAu8HHLClLZ+pGWIfBo11RJh
	JITv+Wb2rOipWckFJ6AvFRPp4VnctyeoYn09FuLc6zS8E1ZN6lZ/oBANBzwtasTE
	vW/8PDdYVNIHYWnAnVkiSU3BUnpulHSfFYitaw70nhcv6KsRS8tUg5w8Zve62Ma6
	z0lXSLB9Gob4Vr/Sa+ZkUPg9+KqMw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012067.outbound.protection.outlook.com [40.93.195.67])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7vfsw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:32:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yHXpQxCcd4H2QxQG6o+JUUrIzh04dh4DTmC6gjn0S/lGndZKa4ZS0OurcQARQRqudb6odZDNCAVw8eRVCY7LtA6Z2H0gu/Gt6MgmYGr2VceOx3UQ1TMAiqAvdwGS3hrGnsES6sygkZKSqUr8WHQiu/Oq6j8+OQRtWFb1kaglzl4HHbbFukoJW05njmuu7+xZttQ3FIYbHidbJGAai5efRDWb4rlq+M44KcH0b7mdhikEqGR9+YtPIqb3pmHkiRDAfHXnUWJ0L4rGIX9lBo1q14tWCYQYlknJZi8geli0AGPlq71hdE3SvfXi9/hCfInsntGZd8yZRQJx2DSy8qcOWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B2aWm8NAVdyKoPCkYjV76vCG+SuSIuiVM1Lc8iJwdCM=;
 b=GeWITCvvqNmkxppiRKVBDkMLarUw4FpFxiBxLHl0YdoxBBgM4jDQhuBggz7INjAJ7ODQIR9jn1E1K4LuznIaxlNEv4HD2fxl+SfqoHb/wBPPmWA/CVN0jf5gf8Q9QTNo8bTlw/BgDOoG0ry9HnXaFrvf048SSz/1cUkpdKDHl+qDkbiD0gqrFnDTRv7Cm4zRYCWtVUBMk/pd1EYikPlLWk5knyldDpkjFSD/ETmfHZZp74KLTPSvqpHLyDmimjNdpityr5ylz7iO+YiGZS1ER23QA8Kpq/AxGl1hJZc0i1q+zE1p3fbSaxVqhdtdiVTuWv+Qd6S0xkTW5dkn7gwEIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B2aWm8NAVdyKoPCkYjV76vCG+SuSIuiVM1Lc8iJwdCM=;
 b=AkYwnovYNCcR6kcjjqY40QPn9VjUwBQDFqx3M2Sja5pt0tKg2bQbXIm1kwx9Rwxx5fWR1xf3YDnkLm55YyjtIZZI00XX4by/z+iA6nui68hOhpyc92npqQJZ5VZ6dGcDK23CnAD2/Z+0IOlNHUjTfJ4U7MPzAF1yzcuyD18Hu83ZDfBpFRsYrOyAxUL+yt4d61xjMu7j0JHxPn7ztoQVqTcJsi+GuWvq3qYogJfX1HKAn57tpL7t/L9WkSRqxcNO4rEZg2YJyjYSWDHa7KTp9qbyhW5SNXfLQcL+FaMPaja0RMhHBzOYcoajZnetwJesG3Sb4GmzlRIgV4JIEtKB7g==
Received: from BN9P221CA0021.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::15)
 by SN7PR10MB7002.namprd10.prod.outlook.com (2603:10b6:806:344::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 19:32:49 +0000
Received: from BN3PEPF00022BD9.namprd03.prod.outlook.com
 (2603:10b6:408:10a:cafe::7) by BN9P221CA0021.outlook.office365.com
 (2603:10b6:408:10a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 19:32:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BD9.mail.protection.outlook.com (10.167.248.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:32:47 +0000
Received: from DFLE212.ent.ti.com (10.64.6.70) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:31:42 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:31:41 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:31:41 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJVfVh1004829;
	Tue, 15 Dec 2026 13:31:41 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 242BD9A9C4; Tue, 15 Dec 2026 13:31:41 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-ti@lists.yoctoproject.org>
Subject: Re: [meta-ti][master][PATCH v3] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:31:41 -0600
Message-ID: <20261215193141.3416912-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215192403.2740394-1-reatmon@ti.com>
References: <20261215192403.2740394-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD9:EE_|SN7PR10MB7002:EE_
X-MS-Office365-Filtering-Correlation-Id: 43d1a55b-41c5-42fc-26af-08df5ae232e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|56012099006|261009223027099003|13003099007|22082099003|18002099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: iJB/Pk6+xZAl83DJ9i0J4WmWGM0BZ1Cf8gmeQdiKjBcxZpBFAyAJ2KqOWsN4FkeHAdUmGQWWaf1Hsm7nAhmgbaq4HCs7O3o1r0NUFbDjP5gtE2gqOnsPTmOd7kbYm7R4J1/nFeZOZhOuxeOmXS/Cy4UoOUy9q97nf6y/wpVaVwqO0UaytsPv4Klh34ZIxeMPvh/g95hjx2dy8RO5vGosqTx5eHWZn97pKmn8xm7RMc6yZ/niwijU17mc6A91DWVmQLr/RMtIwV1IQOntstvfVz7RgFsXRNLoaJeMfeNP+75Aj48au/i/o3oGAufSGuuUB+zAb8Fbpn5hyJ2uSMLEhx1cdBYDWPihg+Vjg+7JJc4JeEpNnJaV/lbBU/0ogaiEmkDlz/gAJtvUwro1gWj6sbEHOlocbqCgbFU+tkAF4eN0SBxs1QTkcXKCDkzIQVxtNufLwEu6ZekASYHcAc1qP5jnRG1Y3dA/31vv2hLypFJCG8oxA9X/X1bpBrUiGihvQX8qNFtjDg6DGOJUn5u+4Gm7bLoQUZyofcAFmT2L0GyPoVCG+qGE5kvJJxlBoYJ8y2bRJzH5huBB8rdTUrsYiRBcWdodXmlZYXi0RALqWbhbSLd16d2rcf0EC/tC1Pd/qDhWLsRp12X6eHABTLlR3g==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(56012099006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0IXVLTFLdDlb5R9UgE5vPvTJvS3IGMIHL50wpBqG6aXFw7uvhfnYFgo+JfhuHp8LBjn/VXs0Rj6CV55LCQe2NZUqcfd1B7L9suhPDNYa8B5tzwv2vLNsTavAkfDPiFUXI0bLIMsndBeb50FLuSWSqjoQdsd7pBAR8gKWU/x03QMnOjfbS5TevZsYximAqZn/JAOHso3vInQ1F8geZku7vrUYxvm17o82ILuqxPkKMjSPu05dJO/c66Oi7stUd6bCUb4EkpEUt1GJ4uV6ZR76YTCnKQeYA7+i2pbEm1ZpTykpho10iVo+xZ+vYA7BCiw7A4rh0WIVQ3MWgcGYW8KOe2kB7ewVWhRcY8X1BHaAjJfffOHNA3BV1PfeVf1UssTFUk1JAlNx82W75OnmXHMEmYuq2hjAHKu3xfW5sWSSvSzPMMXrkIDhNz/93G6euDWL
X-Exchange-RoutingPolicyChecked: nHx5q90A/JfnPeKB1KpbmBluvPF/tLjfCNQ5icF5nF7ouWY78puPT7O7SGkvrVuOHPsiFntK4CQxjQeLUHP1lIepxQwv5kQmPefCJNx35pJianzQtbiunu6n7JRnN+MB3tq4aqXuaR15I4UrsVEXwrPYTTPawGH2F5qwpt5RvmZVxYdh3KwQxB9Oas95SggbZz+CXtljHqEB7JjeSY1Z5fzcQJ7YXt3j9C4bxf+EeaNKDgPoxtN9/m+Rnfv6qlJi4UbcteVl5zGynRhnDh/ammiCJ6BMmD7/MhtFgROXHdj2gxHumQGuNXYKi/2WuVjWeMFrdT99jAKW2UJ92hiVcA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:32:47.1681
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 43d1a55b-41c5-42fc-26af-08df5ae232e7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB7002
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX77HV6PVNbZ0i
 j/N+hk2Rzv/CCHT4CpxyGuVXZMY9q3XB0/eAkC4YNZWDHcFXwFwxXXpwpeRyrRx004Stfo4i7Vj
 OCS7TK0U3FaFtCqbsl35n1nbkZ/4hFGJCmxcM/gTIylj21Q/eC2F+9pbNnwYnjVOUURvlV1/oP+
 TzRvfCvxiEkcd4hbvqAi5ILEXpG/I4LD00G5dTOuq+ZUUqKMyk7vb6x9KjBi7gz242gFFIWI+Bx
 JRADs0Y47ilTrd6AK1SfWKe05r8+tZX0y9Qd8PwhV5lZ1DMQ6MO5OVmBjcWUDFvzqdqfg0uVKtH
 i+sXpnW3ULuaM7yuhmVWrYFcUhQ46Xkzq2HIQRbSOzsMDg/MU331fJOvoJ1eq7bgwbafyCjWCHH
 mqkt/AR5tmu5IFm1dyUKgpP6E6gW3OvziUE0wSa6je/oybrNj8Re1GEfvNagLvyKkRfv3JQwHjz
 P1gQRD6NIMauVMNRsUQ==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b2195e6 cx=c_pps
 a=ButkoIHTjR5vDxq5MUTXqA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=sV-UsTN0VteVBUA_bZ0A:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: y-hkSxd_pzjdaICvX3G7OJUOINNNUMDF
X-Proofpoint-ORIG-GUID: y-hkSxd_pzjdaICvX3G7OJUOINNNUMDF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX0yndW2qbbG+9
 CVfb2lK5+LDw8Q4k+PSdqN0BxaGK91lyNewYNPR0xFPBDNBE8+gUcsRiAu3nEe3nF1VhC5a0n+d
 frNY5ao52qA0XkEBR5eA6jDe7M5VUBc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150077
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:33:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20641
Content-Type: text/plain; charset="utf-8"

meta-ti / na / 20261215192403.2740394-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-ti][master][PATCH v3] classes,recipes: Adapt to new boolean variables
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-ti][master][PATCH v3] classes,recipes: Adapt to new boolean variables
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 15 Dec 2026 13:24:03 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 2ea8e61e75b802f3447bbcac20aab19fa5a37ff2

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



