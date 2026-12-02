Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171728;
	b=kW1E7q9jYMSTXFWr+j0ZZfU9iXXz50D4oyJ/Nle5G7YfdpDDlaWIhiSGPgAFq9nSRTSS
	 l/NEH/WMsIkm8Uij0+L4lWwoBFqLLB9v2u+PdxzKn633AQSMWJKjs36B2V8rhOu/7U3Ey
	 mGDWHXDHwMGl7dKWHr9FeHlOVFSPM/vZlEDJV0CiTnNA+D2IqsXm/K5lRVnYTcfXfBHNz
	 dKJtRJD+Zqz8YYYn7YmiCenggGKq4k4LD5nYB+Te2XWyhzZ/yJxhiUFIMoRhw0RCKKV1V
	 IV8e4fFjZpfTd/YsA4mOeszNJQpc5ZxNS/zgU5BYGRBQTf7H9QXfH+q95g96uSGMJFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171728;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Subject:
	 Message-ID:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fPpjlTGDoogtDukzj/zr8wdxv9ta9g6GKkaQyCMHg8c=;
	b=p5/rUA32L0xsP0Y4mG1PYn17Y2uQkl7l+D+MqqhpduqDuIV/Q1qMTtz0acB8C8CTWPpd
	 Axlxg/UoCz94zEfRSfIchom0lEk83tW6y9a6wvvz1ZY/W9eHk4mwQS+gsCKeETLNDZ7Tx
	 ZCOxTmOsW0DPESsSjcup+Kd2By07hodVTPxKid5FLsEMzam9RJOpIHOHzou1Z18wG8TNR
	 f5z2ypayWrO7ErWS2CxnhCRjPlQLtzF8yRLxWoCRSk+Ok7rO4QKEdvpXz83ta2CispEld
	 eUdDuwvbnat0FhGp9oyxx/8kMtdlfm1k2P2Z8YtBG9YLkDNgzEblIoVvZ+x03nFKwbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a2CEm0kr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.42
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010042.outbound.protection.outlook.com [52.101.56.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282C9606A31A;
	Wed,  2 Dec 2026 00:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a2CEm0kr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1YXpA5XJSuiGdHaRiRlhlLGUXOCxA9LRo4XiijEwZ1aFEfeO0FphgnplBjA6UXCDtHmujOSCmCrBkf5vWN1jGkXakfnXEnFVfv1S2oAmZxvGaQvC6hEPTKI6JsoupJLOSjEyXh/1D4vXIci9gxTGBZlmdPQop00wL+0hOrHIdgGpCeFGNd+uU2huPA6LtEo+2jHajM+XDLNRNM4R1vyMvWDFfY5iVr60lzxHJCasJJDwnxGY59xXNhQruj71Gnt2msaULkGocjW+aNGRsI2rzbz39bLNRdkBOewfSlUWvL8nqcVMCH7yKtC/utRx6Q8DHBNknNK/b0OTmfOUfXp5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fPpjlTGDoogtDukzj/zr8wdxv9ta9g6GKkaQyCMHg8c=;
 b=rARbyIukiif/kEduMpX5eTnyYgASdX8YHYcJGGQF4seex3KEKtmx0eUpcZhCE8iWKC9cZfah3N4xl3wQAC6GpMHcKMZlmqhQxrM31FYtct8N02KbIx3ZZGVIX+lBfyx4qNTZLxJMw/DBDGU0/PHiI1Arn+VjJeNxTwPtXyVcdprgWC510p4wzWdrAoacNpm0jEM+z4ApZsbNtyj7KhEuj4oA0AaYtAG3/DFTuJrS01fA+YvNsqUWGjR7dw2bqUPHiFqAH+kdmMNauEaavz+Y5RO420tzjnSDkJNiEPrDR8MOZR/OTGwlLTDndBsgS7+5cCfUbkJ7u05fnPxzygBC/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPpjlTGDoogtDukzj/zr8wdxv9ta9g6GKkaQyCMHg8c=;
 b=a2CEm0krGp2XmYPf9iHRKAN7Y3Jjxg4q4P/xybKq0JJ369+qFODVq6x2sXs0uJxqV5lB1AeOIv69q3B6rIewDAJQ5Z9tKJ9Sys+a0CwwK69mSHt1v4rL8hMAqXVouG89l2FozJO4RGwBYjl3EnrR2yDADDfq/Yys+4rwqvhKeViPPJfO6PHUkv3STC/D05tztQEBbb1NlzbzZ4M6ibfivuMqEhpZ8AqN2qud0vZR0KwwmkXDTJTDmKCmdZ9lke29gwhbj1PYNQGxiAQdtIEwT3h9h5YpR63d+SqXhXO6Bi2Gc3S5WwCfcHxWaovsAgGduCoI92963QQWNW35Lovyjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB8718.namprd12.prod.outlook.com (2603:10b6:a03:540::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 00:35:13 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 00:35:13 +0000
Date: Tue, 1 Dec 2026 19:35:10 -0500
From: Yury Norov <ynorov@nvidia.com>
To: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw9nvmVZ1ZDTc-lF@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
 <aw3LaAMBnwKKz_Um@devbig011.atn3.facebook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw3LaAMBnwKKz_Um@devbig011.atn3.facebook.com>
X-ClientProxiedBy: SJ0PR05CA0129.namprd05.prod.outlook.com
 (2603:10b6:a03:33d::14) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ2PR12MB8718:EE_
X-MS-Office365-Filtering-Correlation-Id: ebfda386-059c-43b5-0376-08df500c20b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|921020|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	GOrJ5rbM6Dy32s0Iri4kKWVx4ORVhsMxyaVxP6rXHbKveAUfkaGXQXSxGw5CzAPE0CwWFJSqCy0F3Ed/C1ZxcbCmueXqT72BorHVweNuLOIJalLGJnTo3oZ7aYdo4UiGnYPLUhkzf0Q9h1I1HI2gVHMr014Iau7ZW2pBzWRmxUvUZPaqtOW95j4QbSHCHS7orI8zH2BLCLshX7q1xsU9rl+i+Iz9mVRp1KPt4tF4LfcZSzaNLgyJRdMrr788J/MRC1HwAorlK2mAF0Z12XXHF2LRsrOw5tie0mF86u3JFaeBh7bpJTW4IGVSXSFGEblYGp6xPDET8naL00FeQ3N0ZaAH2Gib5O0f+Zgjnu6SYC9NVxRT/0kf40EF4LHe9OHUyLbcBGIUl25knjJWhkmgSMw72ubYWJUIJB5GTEomK0IpK09AgT3Gv5V4VsrDFwpgjKJHILNiAi9RgA+z2S7zlXnGHIlWqEK557TjV06C3AOsDtAHz0S2UKo3RmzLVLjzQrlXAVfp90VMR+Bc0p08k6jAPyPGZaxduLUBQ6l3RZ1SVUzmlbUmT8MndzC/9mEbFi1BafuiOfPVpsljmlrj7l8Ngv8AyNi58qyx638+p4qQ9RTFQHBYjO2j7cHQoYbQOMB7cMd2Lf9G27sib0T8yeHbuNCIvOFsWxURf8EHmEwA0ETZVTJcMFQ2k3qiSAZc33j4ROKkNoG9a/zxfpneDQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9xVZ7iTvBCWiiHnZYizNY0+YBH89AwTshF+ETusBlGJDUCiWpHD1dvSOQ540?=
 =?us-ascii?Q?163cbEq3Sso0Gcwan25LPSBgw3fMxCw8wwMvXSqtWxL6P3iG/nJzDUbjqCtr?=
 =?us-ascii?Q?JzTw2dE5DitGoC6CBirTHz5OKTxog0Nr6EExW72zICRJhIyUvHgj9TcNILFn?=
 =?us-ascii?Q?tX5DX7hVPsvBaGItzesh/9nzc1qWxIX/s12rIEed/IhClNLLzIlqHCry0zcf?=
 =?us-ascii?Q?MENUamZRDa72mjVsEt++SMxKjafovQqk2Y5DKnR6wl+JcvVXyCSIqyUWC+wd?=
 =?us-ascii?Q?CVGy0XuQXP5tPglLI6j21qVZBKjU8bFFToTh6oro8LBYdvvjEwMvScXJEics?=
 =?us-ascii?Q?9pMd4DLj4Kdc5O9CZWLwR6tfehY779iUGEhu/mqs6rP+zms81CCbSHfuPB/s?=
 =?us-ascii?Q?wLSsECV50p//EOXkfrmc1QOT+p42MZoqkZTQCezEyqO8kVHrzX4P7DlvAQ88?=
 =?us-ascii?Q?oVb3Wzqw3KvxMYLULxBsNxDEEEujsfGFAPIKI3upDkYA1WaVkrcE1GK8UZRx?=
 =?us-ascii?Q?aK6yxH5ngGgCMhYQSfdtHdg5PEcpxjtFJoDbli2Zx/TJuyXvAWcAI/NpUY3O?=
 =?us-ascii?Q?Nm1vzmVr0RKZL+/zt6JKeFL7q3lOpyon0831mjD5JkkJF4EMqLi7kupIUyjQ?=
 =?us-ascii?Q?2ulzOB3jLg3kG8CY0C6889hKIpj8rl/5l426+oABngxbdcRpyVsuSrNkZp5O?=
 =?us-ascii?Q?ll/DLiUv74m1aThgE4DjlOvdHwga2kpVpdtaKqs359IdQv2dqk/cQG2fRddG?=
 =?us-ascii?Q?CxKwQdKy7mhw8kOvTZlMRnTA6kM1zKrag/Q679TicrpaxOPYPSZLTpY5UkUf?=
 =?us-ascii?Q?1Tq95BwHQgaRWQMMTUTLALfSYPVkbD1lmnDXkP48U5Zhm7B3epTEXC47Kc3f?=
 =?us-ascii?Q?fn0k0E9lKOfGPER73w3ybmyjSeloKxI8lwVnF2WG9DNfWilQVmocXlBpetlt?=
 =?us-ascii?Q?UWT3jEyNIO5u5TTabis9L1tL6ATOctKRklXtN0FlLi+yiIc7GV9catp/xG2Y?=
 =?us-ascii?Q?Cm06NBibX63GKzDwGPVwH2NSCv9nSqHCsEJ9ZAdQEHqc29F3TDiW8Ko/mNDH?=
 =?us-ascii?Q?OwXv22HDurJHVSMXlWfPHaCSKaTzOXgLFmQf6AKLMnaz1Qsa1yvngfFUwPUb?=
 =?us-ascii?Q?qwJJ2wUawI0Nl2tK9n9s8EqBIWhekaCPGNWq+e5oNfeDfpVTU2G0fzP6MUox?=
 =?us-ascii?Q?uOCxc7/XqrCYRRRxu6yeY1EU4ojqRPN5VZVRoJkp2SauVo7vwfuM8mBAIRm4?=
 =?us-ascii?Q?3F6O9kUlEaR51E8bOoEAJLB9aUivrsZ1Ry5uVdSaZ+LKBttud1/YDc1Oj3q0?=
 =?us-ascii?Q?EZhCkJU8arwT0eQjy7zaQF0adMIPauKOHRF/FlydPS5jUcGRbZM17FxDzxBR?=
 =?us-ascii?Q?xYkMscqK5VvClUVKk4yrNvPE15Ovx/mKozrcB5OBMIcdhdRvPKYVxdQUpmqF?=
 =?us-ascii?Q?h8IqDVhZqQJepWwLebp1MuVgwvj+ZBy+fkPHdD9n1xuyC8lRRyX+vJSdyCtC?=
 =?us-ascii?Q?w2x7XYfSYjbG8BCWHwaiiJRjjj07gNDQ6ThIIIjTDaqsvzAKVgo9fzyUoTxk?=
 =?us-ascii?Q?HJiosjDQwvFphxUSGbOBKtE2yRVS0bRYs5JxSg7ar9kw6AYcG1s1NySgLoFM?=
 =?us-ascii?Q?ZOcayQZPyBiZniIQPCgwHQb53+9MztUgF4Wzp8jThTDqZtwijI1iW0AW0/Xy?=
 =?us-ascii?Q?cU0n6VPvDmeh8GJxmy0qD2rEPG4RQoII7kpe3gpiL1UDicv9W4Sl8aQlrVe0?=
 =?us-ascii?Q?RQbqngv67mUozb7sGjIvEZChV/Sx+dW3o+hcuxEBvs1bq5Uc+ns/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebfda386-059c-43b5-0376-08df500c20b4
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:35:13.3008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hhY8gHp5Z//r32PXL+/RKDAeolL5mRRfMyJpYbTnAaA7v7XZqgiB3o3hTA1DJ42cVljRFA4HTiJL4hvkuEjlsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8718

On Mon, Nov 30, 2026 at 11:18:11AM -0800, Joshua Hahn wrote:
> On Mon, Nov 30, 2026 at 08:48:24AM -0800, Joshua Hahn wrote:
> > On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > > nr_node_ids describes the runtime node ID usage.
> > > 
> > > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > > actual number of nodes is typically smaller. All nodemask functions
> > > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > > on every traversing operation.
> > > 
> > > This series switches the kernel to runtime length of nodemasks, which
> > > also saves up to 8K of .text for minimal config, and accelerates basic
> > > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> > 
> > Hi Yury,
> > 
> > Thanks for the series. I think it looks good and a 4x speedup on the
> > nodemask operations is pretty awesome. I had a question that was a bit
> > orthogonal to this series, I wanted your opinion on right-sizing
> > MAX_NUMNODES.
> > 
> > Something that's been bugging me is how much memory is wasted by
> > statically allocating MAX_NUMNODES sized arrays, e.g:
> > 
> > - mm/page_alloc.c: node_load[MAX_NUMNODES]
> > - mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
> > - mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
> >                     hugetlb_cma_size_in_node[MAX_NUMNODES]
> > 		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
> > ... etc ...
> > 
> > In addition to the script to build the configs to match the local
> > configs... I was wondering if you've thought about this side of the
> > problem too. To be honest I'm not sure if there is much we can do, but
> > I thought I would just bring it up : -)
> 
> On reflecting on this over lunch...
> 
> I did a quick check and it turns out that the static overhead associated
> with wastage coming from MAX_NUMNODES >> nr_node_ids isn't really that
> big. I do believe the real cost comes in the nodemask iterations, which
> you handle here.

That's ~8K of compile time and 4M of runtime overhead for me. Compare
it to your L1/2 i- and d-cache sizes to estimate if it's big enough for
you.

Check my reply to Andrew for more numbers:

https://lore.kernel.org/all/aw8XThqaTZg_yJWR@yury/
