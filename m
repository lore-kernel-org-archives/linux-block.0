Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796370639;
	b=JAmZal/b5flxNPjR8oNfULy9qtXqHp8ojjX7W5pzMYTwrab6u56v3sUfucNDX7MU2ADc
	 kpk19eBTqKm3OkxQUP+mVzj9rw4Wto/7fIxZPa1iDTkDqVPdr5wBSFGk8p9JPaWZ5LGam
	 SssyWDxywrevKs1SCzYD955dEbNU0PzO9XCiXIFMnUYsC9gXDRWsUZThhOw7toTZadP62
	 rgKNpx6G5kfTtRMZaF45XIinrfnDnGQ85N1PoL+cgje78accahUzNLL/vgl6y7pbedEB5
	 eOObC+5uXClEyIh16CiEv8GWiSr5pnCW+s/ysRJldxERcQVRfJpcnKd9RnBixGGobKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370639;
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
	bh=wn2j35n4qYvXGBkb2y7sUQYSrw+kH9zkbdB0JMwxiDw=;
	b=wyzVNPCJa6gRkXthYu6Oi1f2ZfHCSsJGh27ZzZa+QCmyn2TJ7erMW8oFrWODhfB0zl4S
	 IP00qjHkt3UQbHqYEAcd5ex2jTC/y1Fys5SpiCY7wmVqFSYSFsHTztM12oTocKDGIrGg9
	 QzsIkV4q1w2hCdGByLvOBy8hNtxHlcPxZlPVeB24xr69oTvCdAlLen1GqTJ8CZQ5IFIyN
	 9nyS/DGSiodx9Gzzl0S6lHL360hUGP2PNeIjh4kt1YpbyYHd6d7Lqt0Bguu+eWcNeEW+R
	 JQYuvvF7Y22jqvXSL/MlAh4u/KpcwnewWEN6ok6O4nA7Fupf5ezY6kxqU/wo0EO+kSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=JA+WZBkU;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zLoocGFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99AF606A32C
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 07:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=JA+WZBkU;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zLoocGFa
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796370639; x=1827906639;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=i8glAK4xWMmGNnoPvueJFwP/3shG6ls+FwUSp9G0rlI=;
  b=JA+WZBkUsb9p9b+yeOLwMYFiZ6tUPhYjhvZwqZMrPoXb/2HcOOXHPy3n
   7zySP0NsnJu92xFZHqYHFmQH9nDwDrPZ+erzmtXXLizVAqcoVUK5CLbwO
   Kgw2lQy3Z0kzX8ezxlHiSzzs7DpCmjQzcsHYh8hz/GWwlOmOaZXIEIwXr
   POde8bwRtZFoKyu1Z7Th7uQ5dC2JRVNhxLc5ZBgaI89Xb6w5E/64vGPAK
   VzI1OZQu90AvB/Ocyc7CgNnTCWlj1IGWNuf/fWGf0/D3dySvMzakx+fn9
   OMzCzXlSN+0/KOLes5LJnOwrSrxeBdoUjtxaAuNrZVci5hI3inpHKMrqL
   g==;
X-CSE-ConnectionGUID: Fwca8IoJQkmMW5A8d7tL1Q==
X-CSE-MsgGUID: 5us3Tu1RSb+5D+4jbgPmgA==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="158227479"
Received: from mail-westus2azon11010009.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 15:50:37 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mfSA+cbqT3mFIseYm60Ck/7EVyGvOk7v8YdJNxFVKAmlmS5Et85CMn+Go5KkWPFcVwxPh6LxCLgT5c/VlbNNqwYJDmdFfjdjMUlQFiCe7TjbkGZ9sXsBMTdb0PM4gnZJSxQzpZadpHKiUxs7XyfEc3VNX+WMb3o5WIIuC7WodyoVAfZi1dsHv/cKz/rhZlTe7kXcBe/a1Y2gCtONhVVBrdGE2OpXrVzF6WHlFAdfN15KHWl0M6N4jT4nlo8BUbhYmtkcRjdrR9crNS8PmjWmYJwy4EFC9IENoYH8eSe1fjBo6/kHMiSHmyD+N540FCgG3YTnSdNRFwhjEXHfNf/B7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wn2j35n4qYvXGBkb2y7sUQYSrw+kH9zkbdB0JMwxiDw=;
 b=gZC+tEIj55dt+h0NCoilG3QfLwqCrkZHAcXemtDEdUcNUs2Zuq+C1V1gqY50dq0J6ySX33cJCmQBgUbNnEMqaAHS2nqU/sblsMhNhnMVFPuViOxZgEGx9SpzBqXK8y5yJQhj1GOJakjgThbkksjxh+KT11tG20KQiM6No8Y2JPQDEngpeGoVx2+GIkWwy7grXPC0otPulM8OOGBcNxqwBQ9dPIsRzn41iqTocwaQgwJeD6TYT2POz/M2D79ZxrgZCaBIB/aBtDx7DFTZ+SgkQSNXiRi4PR+yQ/oKWvfP90EWyNEzCVNJHUXax7ckhwhE3vBn9Jd6U7hj0NHrz1nVgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wn2j35n4qYvXGBkb2y7sUQYSrw+kH9zkbdB0JMwxiDw=;
 b=zLoocGFaNEK7VrlpWBN3syQneXyhFT1WItpqyNatYRU1INsOzsSrQUHmIDtupP3Diw9PaTUUMExyhQ10y5c66zlQUIcIu3IKAI1XQxdeE9T2619jFQ2qrwtMxfXj+khturf3FXCE4W9s6i4vO3wvxMF6KimIFL8i5/O96m2yMjU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS2PR04MB993773.namprd04.prod.outlook.com (2603:10b6:8:337::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:50:36 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:50:36 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] blktrace: zero out blk_io_trace2 pad
Date: Fri,  4 Dec 2026 08:50:18 +0100
Message-ID: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::19) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS2PR04MB993773:EE_
X-MS-Office365-Filtering-Correlation-Id: 54991518-c82d-4edc-f0a9-08df51db481b
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10070799003|19092799006|18002099003|10067099003|56012099006|261102123227099003|261021133027099003|261022115727099003|261021123027099003|261022113327099003|261021130227099003|261022075727099003|261022105027099003|261026140227099003|261026130827099003|261028144727099003|261026121527099003|261026135527099003|261021121427099003|261021135927099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	XEVVdlwJ06OqMpGbWhknuM1pUskbCvbCyww0KDGNLeMgwaF64FP9/Exm8J4nEzTJkpjYEXbgoMAFiXskjYAIXf/YLuWo7cT4K+Fc68rYb8ksvs0DKSc0Z9qPwGzHKjMkL0Gm/XDK/1/NLiIGTSOifOmAGNmPsD7AosYA6xo+dHDBaspWi0kkJ/bsB/WaDoSmZkMarCTljnc2TuIFNarSrHMUCeAqlVEUY5WCCHIN4zFkutpFOKOrool0xfN/z4wo9oghDFhIyp1MZ1kxuYRHrPNj4VK/J75XZCbJp54FliV1vOy+3y8eMfSQaYsZrCgSw9mS8NcfyKUC8c7LtCKFJibOkE5NxY5IB8ECb+IFekGD+bpLLgyL1+8y4ngL3yJa/wrk+OM5a5J2sb4ly6rNmODz21Cz9daQRXuVCpm2Z0nv7IJa7a+qWc7ebN2vLw6MFdEup6bEjGkTYiZm7ZwbG4FmuRzOTFxEqvHrDcUo2QDwRzLV7pd+Iw821W2Gtl/koR4MmW1OnqybE0AUI3R5n3EY9rGvFOfUbtXqh/1qmQom7zblGCN2b94IwcAresMHtLyyDxbqtqha1bHww6xWD8DwwktBXesaBeiLOiJDRYsE3zWwKrNINwMniTCLwOkEiNp653bHJLA1ytKQPFz2JaIa3yJ+iYr5cLLl4yANfHw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10070799003)(19092799006)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021133027099003)(261022115727099003)(261021123027099003)(261022113327099003)(261021130227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026130827099003)(261028144727099003)(261026121527099003)(261026135527099003)(261021121427099003)(261021135927099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w1obtEiEQr9RW9XU0cUXfzhpsDtGX+0rlQJUUVLhoGxPLTCQ8e1oBpIiqY3b?=
 =?us-ascii?Q?gIR8JlFuGuuTvlupriQIh2OUwG5YGUfm92Og0otT1Onoj4FKaNTjaPiYynyQ?=
 =?us-ascii?Q?vxjAGqggLMPCER0XiCy0nqFXM7ywmHcGCWOq82j1R8Y0DsTl0TelqWyiGmit?=
 =?us-ascii?Q?t+FL5Ao5coGQLCd2j2dkt55NufX4yl9nFc7gRjuirqvnkcchUM68oUnPWpGT?=
 =?us-ascii?Q?oiatPLJlbh6+w1U2oggNCMrL2Mg2O6RInbujB7PO/nvbNi3HA6Ucg+MVvsa6?=
 =?us-ascii?Q?vd+RcL8aKoONrsSlaO54bSN6NRm90YAsMCy8ZZj6bfqlaAxS83cIGTlMBHmQ?=
 =?us-ascii?Q?f2gdUoC2xSVPQ75bp8ZWd2zy2FwU2HN8Q8WTaO0VKQdCywKdXfqRjaXwz5Su?=
 =?us-ascii?Q?+qUGPuivv6ImHydDWT+D6P70oMxLOfWCShsVMtCtfcTzQfAXs6KgRMW0vu4L?=
 =?us-ascii?Q?Elu2nV9RBe6eqL6ZhlKKP6ptL5M+a5dIPKsbTLQyIAMTEAOR0q0fxumQNPeQ?=
 =?us-ascii?Q?A2eYpn4/l4PaNZd+0jdEBbxmVpjumT2xEjFRxFdW0sGzF+JwwCYHFc7RlYGd?=
 =?us-ascii?Q?vumjn9jDaBeArDwbN+zaYwpdAEEJo7ZB5oV4CbzZqNaijzOl7pSJXtVSz+t/?=
 =?us-ascii?Q?60Xu9LRIFy/wp33uy50PlLfDqzprgp8+t8l4eGULdnGFip7wTWC4Bp9vqwHh?=
 =?us-ascii?Q?mwfM5ofxpi6mV1G4X0A4phfU+OoxczetAlj+tIGVCS+qm8fNgwCPZnBjCFTK?=
 =?us-ascii?Q?ueXwZHAxLqjr/HWjy4NeAnP8a1PXsbQ2XIJPdN7xeloUE1GKcR6EOrOjEVLP?=
 =?us-ascii?Q?MdAG5JcmFtzxCwh0DNHEodBeHB2ANpptXjrqlU9l8nzaogLSUwAWBK+4+96Y?=
 =?us-ascii?Q?S7KGspCeYN07SSZvJ7ssqglTyFUZRiYlEanbe+HJxI2b3om4ZHPKM2iVC9X0?=
 =?us-ascii?Q?f9fQQL8exgxXvRj45dLV6NU+19h/7JWmfFM0NIs7r7kKFyRDGOPjBS5cZLye?=
 =?us-ascii?Q?F18FdAktNb7SLQnaajaKg9Wdw32px1isvN6jRsf+QIP21PzojjHCSb0WfGqy?=
 =?us-ascii?Q?TFC0/WXrIuHU7XBt3M/XFgIm0z7ddA4KCS6rBwVQme+bfdaK76YpJ20fxzqv?=
 =?us-ascii?Q?yCV6dTxz6w7XRJ3oQ9XyqvtaKsJWEs4L+h9AjcZJJzk01zKFblxyJaIdsXfs?=
 =?us-ascii?Q?AQS49tMBMd0u6TMWlZeU89H/n0QUq72xPNLgKFXl6r4kwnVoZWfy6TpvoIyE?=
 =?us-ascii?Q?JA97neDhMIVxu68rEwx2bkBXOeG6QOAGZTrXvLKBYuK8FJVfcFWVK7we2CUl?=
 =?us-ascii?Q?8Vhfj34OQgGuoExAxJfKsipBYzYvQzdqTU9Sgaxdd7UX0S9qEee+7xL5V4F7?=
 =?us-ascii?Q?i2STKweVhUmjbbXwaPUmAV1qzGYxNEVg5Eid1pLuD5vnLsZHF7srOmBgcGV+?=
 =?us-ascii?Q?ADuiJTBtXEcHz5mVv3E5BfSR/wLK27XUrGYlciczQFQZ5EkIlYIW4ovAwKjK?=
 =?us-ascii?Q?9Yqt2L2kKhEMfIe/zmKfwwu817x1ed3sspKYdFkKyM43MAsKPXafrBmQllb9?=
 =?us-ascii?Q?sE75MhUq6bqdR171/pO5p6V+Jr7/0aWk3hAujZHH4gkmGJpeC5yStlobYkL0?=
 =?us-ascii?Q?ecg5GDmV+QjsA/CXVQ0A2IjwvUejLWpkyJnY8sOrgDyMALY2zDI06bJiK16l?=
 =?us-ascii?Q?1Y+HQsYnoxkmzxq9iVqFxXbjSrfH9RI7Jn4ClxW4DkC0xzbcoQOyO+tg7/bk?=
 =?us-ascii?Q?CYhNzQDMXFDagbFnoTC4zNATdYPuCsyqRVUEWImQYuqobGgE3fL4pw1iyYxe?=
X-MS-Exchange-AntiSpam-MessageData-1: G341IpxEM7+ys6z3p8x1uuWU8Zr2+sqbaBs=
X-Exchange-RoutingPolicyChecked:
	G77DY8ZE65K8Lhngx2xXL4AC39Dcf6UUaBk6rOTamVVx0TW8YPx3k5ikqlGmO2v7o1aygZYua35BcBPYBMa5IcCR/3ViSLSZhw7yM6LIBTQxJ5LPWCjurT9SqooffJjglC8qsXssCEZAF9MAuMtcwmOl8Bq9JY4G4HMvlV5BcdJtRRfk2qWwM8NDGIsNkbn7dClreDW0ceqrSQNSV6E3uSBsbvuC5PZedgiWgTe6taTYYII4yPckhU1XSWsdYWJwpnNIeGVmIxvWizF1nSz5y9HgFnTBDMHbRfilOu5ydhsakkVhmcVHxuoXEKREDAfkIu6+q6Ii2nTKuGXiY0AC2A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7AVzvOJ9zN5AJT/BFPX1hLi5Eveu2D1VRd7pv6pl4f6TONO1KpZq4qUSoDFmaKBqIalnbkTW3IHd8pxEw6k+y8pCDinFdvYkmPawBAw0xERUTsQ4Eh67eIOx7z1fE/aAMzqFNliyCfZV+Gm0cr58Q3tuWJxcZYCJBKwrvkxGpAxDiPn2LYqIphuq1JyDB6gKORVhUkAQYThAZyo+LrXeuFJ1gPwtKh/JpmS01nRnFXjNmP64yoCNayCYlgUFgdtyObmJmI6VZhZ31ZjISZ0zdRQHVTrmgWk8UcO/YELdwX+cJ5rtubHDKic77Dlxi5VutNj/h54pKHvblm16xPnloFrE98ePzznz8Y+mxA/6N4qi3fusf7+CdYggf0Jd0JWTWpHmTJzz8qflPNH6UR3t1A6dnWjuDX22zsHw3+5+BwFiuqZLORacIwiAc9jUn7WKhmxzx7pxCWolxHZrPaWNYGAADllzPqodU4HUhmn1XfmoroubdHl0PRMQnv8ho13kEg113X+DxFElec/kKai7zmK3g8Fr4VocGs8MGGCezybkakCvgTyoYG3nr/HX+bWkqRNTxyGErshm974ZebF2z9nfkBZlQgZBWFohdM7/gwaK50xxhgO1/KdMNin9fbqw
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54991518-c82d-4edc-f0a9-08df51db481b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:50:36.1902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I6zvnzRX8UCoXfGmIIhrc1vLSiLCnttkAuAU6o/erOuSAbqGQpM2ihFcI0qYaXwcLLlAIhKW3phdFPtHvJzfGQMp1k3Npjz7CazSk4YxkvY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR04MB993773

In record_blktrace_event2() zero out struct blk_io_trace2::pad, so any
uninitialized data in it cannot be relayed to user-space.

Fixes: c44347d60626 ("blktrace: add definitions for struct blk_io_trace2")
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---

This is a prerequisite to the blktrace io prio series and I thought I
already sent it, but Shin'ichiro pointed out I forgot it


 kernel/trace/blktrace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 27936cd64fc2..04a450542389 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -107,6 +107,8 @@ static void record_blktrace_event2(struct blk_io_trace2 *t2, pid_t pid, int cpu,
 	t2->error = error;
 	t2->pdu_len = pdu_len + cgid_len;
 
+	memset(t2->pad, 0, sizeof(t2->pad));
+
 	if (cgid_len)
 		memcpy((void *)t2 + sizeof(*t2), &cgid, cgid_len);
 	if (pdu_len)
-- 
2.56.1

