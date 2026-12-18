Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581395;
	b=MmrAfcra+bYsYbkCWmbaXjYBnLPpAucckkNHBXMpvOz+AnW+smmntmLO5x6g22Q0LSVc
	 CYN5ePyEN9U7IA33sxSkQFoPYLwHpBYfmz8G/4P35x6QOBMuBp7vm1dMqPcNGpWiZvwbv
	 vFQsWx/PQ1V38+VYK9EDl+ks4GvQEr+/17kYtjHilRoLURdAqF/dyoBUGKE1O/lsrUrEE
	 XqC6XTsw6CEKQFgIooi01u3ochNYMCzm42aHgkDj6rCQTnwxPU9ofoRA9O72LJ0cSfsh+
	 LUy546L+t6bokUxCiBhVGwwpSRcEjSxzyz8u0sfkPPGIfTg7427wD0UiWKDtDw6wAhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581395;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Y8Fyhm4WqkMxRySI3/gP3yklnwCOqAu4vgOn1vA+O8I=;
	b=21hQQixm0LQBrMhIoWYiFznajbypZszsp1zucBbaj8UHkEuh0gMTxvh7QYlnqMCP/sBk
	 exWC2F3wYd8kHBJwErxi3A2Y23jFHwtfO7d/X3X/+G0GbKC8nmiJpU+A1qrjfU1YyyGMu
	 qphzSq7Ks+I/K0VOsPz0lcly7PUNA/T0FS2JWzRQmqnflvyv5KgZSK3LMwW534EeUbpNf
	 595x/JKEzcuXbtK7zzQ7XT4eM6Ndlgy8gIGp74Fk9//15QtQF/pqrjacYW1IjCEDQhQEe
	 I8bHVSbbPO3dzDYfR0jWGH/A+j8cNhf9DELXn9odazmMHm+KXTB40kYJj5HKYVgsU8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PofP9ENv;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=J+zJ3mr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAB606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PofP9ENv;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=J+zJ3mr7
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581395; x=1829117395;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=bdeWYrH/CoX7QJwsR65gdkJO0MoSBdgjr3bJOClGqCQ=;
  b=PofP9ENvBNK5ScXKXs+PVYK0dFhYjPPF1HbAeAatG4zHAR5ZGyIZUKwY
   4wlJghsfk41O7r5kuFd79QXoMG2adNzSkXTAyUXIF+Y+gWcYTbM8OnCYY
   6RIax1XttdF+7TWZlII1Welw4tqxAt04fa9KY3t/TwCQSllbN2TkCt5By
   hmDd3dhckLF33yCTuX2NGBGxxuvNaP6xG79gEs7ZWYvMTlhjUsj9WCmDO
   XOBGuH4pOrdWNmYxP4OZdCmbm7IZlTx9quz1pDt98Hjod1upKJNJMuJP0
   uDnZ8I0ntTH0g6h50mmYeGbn+oQodepQVvIk8mz2Q8mFnCIPKysxvUfU/
   A==;
X-CSE-ConnectionGUID: OG2X7fQASTOwuTNWc6CY5w==
X-CSE-MsgGUID: fbKMQhoxQZSYG4HWapEOSg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427250"
Received: from mail-westcentralusazon11013044.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.44])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:47 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ckUpva0EUu1VCsRty9Q/epxO0Olszo6ppwIT109QJMzFcki//qS2pkZfPeHvkpW7AjE2Oq3k+ZVsd/yTZzXsngW+z3M3sTwz5lDKWe3HAT1FQnlrqr/rQ27YT5AQ+a8jsl0CW01RrcVR/HeJg9Mkzh/4F4OuHpkiV54VeiwIdGDTNeXrN39vu6mMMFJpXeB9KbsK87zM2ZexGXcMan1yzz0kjyyGKyOumPkUTzOKiiO5xlQOu6+ALjKQ19Rk4SvQWnmrvEQV2UdF6r1R6XkP9yNBQA8HWYM5XkTf4io698DlBVHoNN30JCT1OtugaQqMN2jXaQja+DjQFIg6bPsZ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y8Fyhm4WqkMxRySI3/gP3yklnwCOqAu4vgOn1vA+O8I=;
 b=Na4cA4J6naG3B3XMnVrKNUwsjJg7G1NXDplqxldj3+wBXpMHfd8T9QJ0098lfgVzJnPtVqRiav9UjhCa+/nhi1f5GSzjqVbv42N4BBu+7L6MpJwuZAcOUYm7kwHcWizkAO1+3tw+uIMVD3Syzw5yK77Ok130mc07udB5enO4B6zKTziCATjOf0ir/VTiQo/tqIcG8/JoyS3Zggy9sZxV+SBg5a8sHO4cpqDF7EH3eONkVMqubRcyPYFyiAsFexWd3jk13P+wzqxdV0XzYmaNO7hBKBScUC4DIEXfc4x0k4cJkNIuCkDzg+LofWrKySD5dfRErL+CBgnMbe8i2kyXHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y8Fyhm4WqkMxRySI3/gP3yklnwCOqAu4vgOn1vA+O8I=;
 b=J+zJ3mr7WjDqcDekou8DB6I/gYFFUsqAbNmFT8L7sfldWYFZujtn5GEqvVKRn+uUTn5TTJP/hCIBIO2c9Rm1KsjEJDSbtxHKf4jpzdvGBS9W+9vekpCCvt0CTOMCgVhcvBxjzlo1Usma8r5+UddU5yaZ5x5O5zktzzk6ypEHaMg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:45 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:45 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH blktests v2 0/5] blktrace: Add tests for blktrace's ioprio tracing
Date: Fri, 18 Dec 2026 09:09:21 +0100
Message-ID: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0121.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::12) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA3PR04MB9229:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c202e43-5c87-4f36-492c-08df5cde46c7
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	mS/UqBXl0ggdv1ky7yN/J/8po9Q604CBMtQY7SYLVk6WoERiu1P2at3iPyUjDYKiC6p4Bha7eDjMprzgJ+rCn7BtpYKVit05GNApcEkxVlCjkgOo8MtLzfdosWQvZw3MYy2smfeCftkOzqOD6zP1fPQLbuGD/fTaPoDdVnot8Y3H0CGgOhiqMHBMGPyM+4CFIeIUzEauw8JZSytKtf/ycJfKFTNjpoBDe0GrFRs4WSmKJD4jLY/RQc73SYMTtB0oT6P3xlYdyJ3jC7O+w5Q09dFXGBBlXOD2Xc14LqE2KPkTSk1ppz5aOArMag71hn7vytLqShzskJQPEcy6P/VKv/+vyc+nASxnkXu2G5ynRToHdxWqK7/5dOyL1sFVJKwAPPwEMvjQ08vNElDNU8SXVR65XwR9qp4sN98xYBOBZyKbtBcJJd+zGNhilEqXZPCbrBtMobgZ6OYJusOBBU7x7wkNbuqLKCcmDnz2cK55IGQiTBNm1ftvIq5u4PBuBJWuPsd3iqROALT0hvEHzmxTrBbASwnuS85EANF57pFaKifvSUSbyU29p7njx0ezjjSY2ybzeuJepBVO8aZV0lXNcDSLvekq9LmiTlP0du2lT1HrPUvqNzjhV4XDjxvozaR6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jtpWSUK5yq+9D6p2tX8vfvvF7R14lk1JQkNp35J6SQmurJScFYmdg9Nxmhiy?=
 =?us-ascii?Q?olKgE6jSQqx57mDUNceXsOFPWDO4HjOYyzIMFzmaA/+VwtYMplHMNFxu48sJ?=
 =?us-ascii?Q?X3hzUiFGcmms91EjCjoh8sO8Hx568IdHfaGRU3DSLb6cHhLziV8zdHJKijWE?=
 =?us-ascii?Q?NGmI3nf/Z8RjK9C6A9WKCdtWSCAjPiPqHNXsDOIwLcpBoWktShRSQ1F98LoE?=
 =?us-ascii?Q?MtX2XOO4rnEtWxFqd97MtgiQtpyW2ub3A+i5Y4M6dLK5ie00wGEqObHStnUF?=
 =?us-ascii?Q?DKBzR6fK2n636lgzPF7DUUVQG4WZIfk/YK8hh+Hc1o30Rjrz8Qns3SVKTf1R?=
 =?us-ascii?Q?a1PUxd7taOm46IdQCFAuZf/B/dsTcZYZqoSAbLLA669LpkM0U1gYv3WrkXno?=
 =?us-ascii?Q?2KtCvnSMSFucRfXBstipelDiejBqJTcWOPmnDyurdQFmSip+dz9XOlMmDxna?=
 =?us-ascii?Q?kdNqDCLWICXI4L0vFPIf6/9zLYKBq6DpBZXVisZ/tanTHJS9OeKHAPrbiYuL?=
 =?us-ascii?Q?6SylkQJQHnZqX265bEqm2Me9ZkNKF/MvBQH9xZCLozVRveBMdEZPDomK7bXl?=
 =?us-ascii?Q?U5D+cWC8Fx9pESpTP0hCkfC6jtH/9uleLQzt51jFGOnULV/YQKzuPfStuhyL?=
 =?us-ascii?Q?D3Cpb1bKBKB8rpp+wTuA2OA1I6XtIh7vTrtrR6INaoAGuurpHk4bDUIvALbd?=
 =?us-ascii?Q?zAj5kPAcG6bvqY/R0TGb3/nJbTrXTOV0ekTdfFNmsLA4iZF4W7ybSk47sjuq?=
 =?us-ascii?Q?phnU5e9zbDNyPwObO23LxoAVMkH7UdXj9NUS7L0pok13liqMQkfqfmr/DqIe?=
 =?us-ascii?Q?ue1Yhy1VmkNe6xyqNLoiGLVhI8VOVT/BQ3Vo8iWX7X60EGzg8EZMdZdaG6Jn?=
 =?us-ascii?Q?usyHTMME4Al5Ipuy5MIoESbfMmdbKA3VCB3//d93UHFCPs06qnMvG32ve+mm?=
 =?us-ascii?Q?gt/HRDzi17DovmRgikKvcbHPqOsb3PCLYIhsr/eVTN5f+gIZE0lRaZuhb04J?=
 =?us-ascii?Q?qubh5ZPIA7GRNor6zfwGCHgNpV7U7jZ8+IMf9MEVpkb9oT8lUw99wfqqZ0ab?=
 =?us-ascii?Q?9ZjX9m/PHch2nRF9lc5yD32yNTuM5USAVOUdIT2M0mZpLAHxX7AaLuMQSsGR?=
 =?us-ascii?Q?iWUdPF6qK0IVCgSb1a178d1zQQErtJDvUSIVucBMXu/HNcAnuFSjujkDwcmg?=
 =?us-ascii?Q?DYKdoeAdnfPXH9w1Oz9B41QMUpJLIRy/hAp+SdZjkwXWaX4h3FphqC71T4k7?=
 =?us-ascii?Q?EIvMM73JDECwDbmQs4GWLU9Ch0Dz1s4oDN1TdJKfVGUPdrNxZTYNUDu8ICMZ?=
 =?us-ascii?Q?7+i5d3acj8NMYdX7282nFMNE9BWfdtCSV05A+ixKldAWb2Lxgm2IBw8jfUO7?=
 =?us-ascii?Q?4Uu5zrwmckyUrzZA8uU/ZBkGbSixqbWIh2XxM873rXj+BKu5662ZlUOsU7eF?=
 =?us-ascii?Q?5X+LuQoOF2dL4XyXddonxNpg/giYvTEC9itVHsPr0pJrErleJCQrV5FGSH3e?=
 =?us-ascii?Q?mZBoTwDQvJrzyM2MeUJtD20l4wNFh0fij6lFsjBe1WdNgfMtPhgrszkeYoRg?=
 =?us-ascii?Q?U4Y9lbkxIs0de8CdtXGnadIxHhbzWait7+oyl1iu6ScY3fzavL5fB68rknET?=
 =?us-ascii?Q?1aJHiE0xHTi7PcdTw4kxDnc6DWQHW1Z3O7xnGJTHRkmsg1QkJmx4pQCYNEL6?=
 =?us-ascii?Q?9S3Owync/hkoOTONXyXkl0jxu7jvZ0ovfBZyKd7utL3RQK5aNFy3pBIHRkBp?=
 =?us-ascii?Q?GpPVnOHHkxUR9Dl/OQL6folzTazV0lBwwzFPDHqTYCKNUGnPxerUWU2KJiEv?=
X-MS-Exchange-AntiSpam-MessageData-1: Zkx4Jv6pQqxubHZJVEtZXzsWRjd9Q+3SkXM=
X-Exchange-RoutingPolicyChecked:
	UmbFa0SlY7NfkYETuPwINQ13hoxFabCXadsLTVK6ls2ISJx8p8O5cHQ+o4u0lsfX9haPINuypqdR2/Osm1PgX/T/aswHk4fHUN97Vh6BT6nwjRm1/fUNkriUckKWt+2rJ7I28TtmN3zEVrPC9vEDQOH3z/o1k9N/IiPBMBY5yhWnP8p9aJQCOP83KcvIcj7Kz0uIIqYKViJsQwax1Dh8Nm1HIT4X+KNQyaRXGXkCd3HSvzhw7UoJYcMB9GY2NfdocpA9e3nsSKTRrgAdxGlW/K8WveWoHMOAQXCzEbBDDFlGKe/5QLWmh7uxoFhjwwgeOfr2mapy2Rj8TdvFKJveGg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kN1n7pLtf30HhA5MSjUkbWOjGPyTmewY9LxzRIID15IgX6Em38rWYM7N44FmTulJrlu73o1Uwa77PQjuNmtpPy4gt30G6M9QqUnGfGXeRwTYortK3g7J/BaO21PSj9AlFe/K5EDG6xBUdlGU199YR8kMQIhMNTyBYGMmRzXcngAMmQden2swkoGT3xTTw6zZMZ43jjV/Zx7YIjdBg83qdfSvC729LXBaGdXaawoUg7kB+fyVaR1w40Eo95kJBytqVplJV4XKD80isDM4oBBq8SU/1TInMV6fbiQJQ+YWut3dtCLhqtCdXZtCygwFYNk+c0g2R7VQ2psQ4oSpE5Op9B2LRdHih+35ZEytFfIYRUrtjmsZBsXHUwrxw0Hq40fjbeIJO+piFMBuc17hWgr3UOLjcQQWm0hl9qjP7chVl3aBIDUqsrl4oshuW1muqhRgcMIXnEHItc5D6TzGq79eZ3lhjsp1SdadiDzXUUjtBAptS6kSGX5Q9TSCqwlSdCFRGTL8G9VqCtiZ9iaXA5KybQj4R6V1IvcM5xgO1JM4bbIq5GbEFm3mutWycyXhrGQH6q7acNzs0VqpeANRO2b1wzUOTcrQxzvm7PI9Y8vEx9ErBnuwC+TlU8BGXfcRNQGE
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c202e43-5c87-4f36-492c-08df5cde46c7
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:45.1060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LwJl/kUB49uF6uO+hKRC/ZVeBotG0IVe+GYLj6my1sROHF/EVvq9qLPQrMhZdGEEt0Lmp2g5eaUR2YCX1g28uv/sx1Pbiz5EzHQhuyrgJIg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

Add test cases for blktrace's ioprio tracing.

The kernel part can be found here:
https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/

The user-space part here:
https://lore.kernel.org/linux-block/20261124134602.153239-1-johannes.thumshirn@wdc.com/

Both are merged upstream now.

Changes in v2:
- Fix typo in the subject of patch 2 (iotprio -> ioprio) (Shin'ichiro)
- blktrace/006: check for the blk_ioprio tracer option in requires()
  instead of test() (Shin'ichiro)
- blktrace/007: check for the ioprio field of block_bio_queue in
  requires() instead of test(), and declare 'hint' as local (Shin'ichiro)
- Use long options for grep, sed, stat, blktrace and blkparse
  (Shin'ichiro). 'awk -v' is kept, as mawk, the default awk on Debian
  and Ubuntu, does not support '--assign'.
- Add Reviewed-by tags from Chaitanya to patches 1, 2, 4 and 5

Link to v1:
https://lore.kernel.org/linux-block/20261124135016.153657-1-johannes.thumshirn@wdc.com/

Johannes Thumshirn (5):
  blktrace: add blktrace ABI compatibility check test
  blktrace: add ioprio recording test
  blktrace: check that ioprio tracing is opt-in only
  blktrace: check ioprio output of ftrace blk tracer
  blktrace: test bio and request tracepoints record ioprio

 src/.gitignore         |   1 +
 src/Makefile           |   1 +
 src/blktrace-setup.c   | 108 +++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/003     |  51 +++++++++++++++++++
 tests/blktrace/003.out |   8 +++
 tests/blktrace/004     | 107 ++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/004.out |  13 +++++
 tests/blktrace/005     |  80 ++++++++++++++++++++++++++++++
 tests/blktrace/005.out |   4 ++
 tests/blktrace/006     |  78 +++++++++++++++++++++++++++++
 tests/blktrace/006.out |   4 ++
 tests/blktrace/007     |  85 ++++++++++++++++++++++++++++++++
 tests/blktrace/007.out |  14 ++++++
 tests/blktrace/rc      |  98 +++++++++++++++++++++++++++++++++++++
 14 files changed, 652 insertions(+)
 create mode 100644 src/blktrace-setup.c
 create mode 100755 tests/blktrace/003
 create mode 100644 tests/blktrace/003.out
 create mode 100755 tests/blktrace/004
 create mode 100644 tests/blktrace/004.out
 create mode 100755 tests/blktrace/005
 create mode 100644 tests/blktrace/005.out
 create mode 100755 tests/blktrace/006
 create mode 100644 tests/blktrace/006.out
 create mode 100755 tests/blktrace/007
 create mode 100644 tests/blktrace/007.out

-- 
2.56.1

