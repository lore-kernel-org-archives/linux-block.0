Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669151;
	b=uyrPjULiI+kwdIMrfDjrk/cufNu1sy6/fRhJK0RxJUxRc2JO5IOPAvODgdbG8YRSpWDI
	 kHiZyGeuQV4YFE18VPl0fYsO0OUsyJRhXpHdpWOU+V5ByLNSgG1S+9oETDj6/vRJCrMRq
	 jRAQd9klzJ5WKAMfwcKJll5AS14+nKyrLHasIbphEbRb8z/tspUsLEpzQhFg0/gRfJCto
	 tbC1pHqaRMWKp7fvbk145XhpQETilr+/EZcw8KG5l745kwPhyOhVdUMq0IcJ5qDN21rRu
	 cbGjnjDl0YQfrVelM933VsNqwyKDNcFJxZLbS0bd7L8fN77iBb/Ha2HWh4FTk0A59Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669151;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=jEu9D88LhhoBox0Hkd+/jL5Sh4+FbntRaZ4Cbhl3Ub4=;
	b=nnqqsAe+TE3ZBHAd5dWU9u4Z+MFKoxmXu53NVffq3ZdBbOI2eQ07oGOKoPbqN0Wb5ERr
	 70sq63T9V/RTHFYyq9+RbodIcnNqPGIlZrjbbRgkyrpl3ULMEsYJwDvNzokbqYdwRHTMn
	 kAUk5IoOC41a+KZ+oNXevfWQ/nO1+7rPq06Jt96BMc6InlRZKvxiwIQoiJoVKIMenglNS
	 HAWWRj6DgpkHyDr8ReSB8suSwyqDYWBFG+xim12W15UvMxuIG3haKLeqUVFhfQhGjERxu
	 8WHXXxFO9Oq44dp/uJvhPdsJlx1mJi9u1vlbEEYcr1YJQqADeik/szEuNJF+ZmYTZYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=njJvmqEs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.23
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011023.outbound.protection.outlook.com [52.101.52.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C67A606A31D;
	Mon,  7 Dec 2026 18:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C67A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=njJvmqEs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxwIuo0iRsmB597ukxo1EhtbnYlGP541Glt2RTDQNsCn4FvRAJhA/myWCB0MBWrUi9GrgOmEudFm1ex2L+DGWQmrlHT6NtJPptk2CtpCTEoxLGSTF8WR0TsbofF11iBXUzXKqgnBKBDrcfpOsjQ89TRKdzHJmvygjY1eMXHkUJXual0cVk5lf1yJQzT4zSVqomGdGDdaH4cq54Ysyq9G3ozSllFooo2bsPGKMcZ0f8AMv42SG7hzVr6m3IzogRsWlgICDcn9TZI4vxvmJbwiE98VHcka4PwTKnEqUZnD4qba3QMLeaM5PeV322FrcLr5R3Nk3cVCvnoo65/7/xNddw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jEu9D88LhhoBox0Hkd+/jL5Sh4+FbntRaZ4Cbhl3Ub4=;
 b=X8QhkNMlh7qCWuEvHxSTITgEr6sd2Z3ZJa4OPeCKnRmI/YOhhvf9bm/fTtx/tzZYctMHLNSY8XsN4nmJrasPzWwCx6johN17rRv39koVxiYpwUzhKXLbMMl4oTHCIn3xPTatNF28JBDHIR03SR4JuV8cY5GVEnKfb6JSRHmOBa13bpY+URLMUAqWsNOjBm2w7krcpR9DyzPNJ8tfWr3KdjPWsoPZCTM+foUixd9n3z3PUmRxec5CG4C2dV4gU24Je6KiRdvUcCS+Igu38YJ5pILmOk9ImRKGmThCJWAp15WZUGFQKQ903tKLZIVrZA0S+BzT5ugPOY/lW6ZQtNDn7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jEu9D88LhhoBox0Hkd+/jL5Sh4+FbntRaZ4Cbhl3Ub4=;
 b=njJvmqEsUfWhR7N/p2Am83Wd+wGSIFn1+zzDOQoNP01ip+5Zd+z4volZs7jPWZkrQQ4ipPOy4qQucb8+Td8Dpg7R1skPzofjeMNOldeefo2+G0W8oVxpPLUYbu56V/PQctPg1RshSzDLBhkCI0/FVdXy5zreS3WYC33gZuf7yHnIc9SPEl6W3kK9hkRNHOJaonijXHm+JmXCSHRHhq9iHoqLoqp43byQEOTERd5Dphd0n2+7K6Y0o9EoMYdnm3sFMSmPHIRoarlEu+DTu3XlDMaqbNm6rlVKGth4ld61Rc95QIyfItT+Xg3KADIkdiNEVb1CUpsHYe6QR6qbhMVnvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by LV3PR12MB9412.namprd12.prod.outlook.com (2603:10b6:408:211::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 18:44:33 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:44:30 +0000
Date: Mon, 7 Dec 2026 13:44:28 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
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
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to runtime
 nodemask length
Message-ID: <axb-jFEtvG6fhMAs@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
 <179666731037.2841792.15795392216532420375.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-ClientProxiedBy: BN9PR03CA0145.namprd03.prod.outlook.com
 (2603:10b6:408:fe::30) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|LV3PR12MB9412:EE_
X-MS-Office365-Filtering-Correlation-Id: 447bb968-f0d3-40c5-a23e-08df54922100
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|7416014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	jaCG/YeDohBpJP9HbIWeYzeuX/TLViFb/56qZe/qMxljQG54n4Ai9d1VkRDKJ4j7AoxNmHmpcrnFhKGtZO8GHIul49eotiX9GImqw37KpOe1C62L7fs2YWCP8D1giVpGf7P0JFeeknuPM1sDJJN+B0od6Qy4fKtOMXBC2idJ8qGPtenzbxTk3lKpxV2qfLavIGdptFr33vuyYa7qB1+fPlx+RhQSd/Fcu4TrV2iNWct1OBuopIl/7s4VO47vNeOK3rd4Z/phE20cUMpyZpf1ONF25cLsBHTcOM+C6KY3s4iZYiwJORT6ULxbhn+XQ6HG+ewweAGWsIYbwBxxYKPLm+EDDExsq4aIfei8XmzNIwRwv9qNanwO21hmNioxFCCpBsesZ0ADqtFOv4ZY3JzazCZ9e7Jn2Fe9G2Yi/uV7BtKcXWGIY47++6t/ufL9hMzT+oIlz9o4/IGBkvkvmsOAxxUBTpqR7kSvVsj+Hp2DAn3bu1syJagV69jK3OhXTAHSuJn5aQEgm3LdIawQDvvxzlVd2OsRrV7XwZiXkabo5erFZmZvM62K9TQwAsqnJl1+EF8jDy7sRvH1E6ySTtdlI/EV9ezIFMM/0snUhnJQe6JKl8I5PikkUvGAoOEw5qO8j7Qt+YFjBzcKTodhLpXRWN4Zss6pnG2rArhlu8bkYCs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9QjuSIOJTk9x3jAbYKNVCNzfYzmZG12etRa8m+5IgljHwskfX622cmRYGO6W?=
 =?us-ascii?Q?/FWd50yCeGSsSrQhMIOPpyY2ZcJwd8LtRyar1AxGCM7klbDbrQjlx2K26JPD?=
 =?us-ascii?Q?0U6RbeynZAlWLkvS8MAvq37Q51Q8kYpJOd1CU2Pw091iZMllrOuw3vUPXeKp?=
 =?us-ascii?Q?K4I4KFbqJP3+UijZ/KdBp/PS2Yq7JlhF9DCM9cg1zIZANVRga0OsGmiFAB2m?=
 =?us-ascii?Q?pboSIub6nnCe2RAgZ/ahegy1RAa1dEIPeDYoXDiBUC4VhOViqYXGrBXGEItl?=
 =?us-ascii?Q?dJ3Acffc8wGp1hKaA69p0XHaJ53SStOfEd008ICZ3mKZp8OG0wH/9Wa6bksN?=
 =?us-ascii?Q?wVZHAK9SfJ75mYgloUMkzXifZJHPDTgSaLbx1oEEfbtWsCk4AlqowULByMEd?=
 =?us-ascii?Q?rVgHhDrkNw0uQZzkROV4zEV1Qc73Ghw+kCMhbk9SYGDIQTgEmJ5iAOalTl6k?=
 =?us-ascii?Q?KzCp7/zGxOn4pLOxieudfpczU3yKw72mDbj2nVoS5ldTTYounuYArbZhiR7G?=
 =?us-ascii?Q?ZB/dMetx0j+W7bfurP2zonmT8KmYo1TY47yKtBziIGDseHEGNRRgWBy0eDHx?=
 =?us-ascii?Q?wuDTzFv1cza3RupJ826/SKB0SODF2WiGHy7oEDROr+nNi6//REwLReCNb9BB?=
 =?us-ascii?Q?4utpZ5ZQnu7UJ7FprpXQt3sGZAKQ9g5lwJ+9hDubm+KgzEE5n2QvlPkOBQMW?=
 =?us-ascii?Q?Qj515fKpRCw5knJ0hILks+SwXE2KpKX4hBH0AMO6IYD+MDUn/e+NO8pcxqdR?=
 =?us-ascii?Q?AQOyLWIYL87Yc1maYIkYslFFKsybf6NDkM6tEm95GPwJb8BicuueZXVTPgxU?=
 =?us-ascii?Q?zQo56dUqUohMVbeqlUK+jDO6//68edO1njDgyIrT69U2F7wpmpXzqlHdl46k?=
 =?us-ascii?Q?dR9CtqJ1rvwkCV0h3HDRcAOqJDMACj9HGoKj8/NigjmXe92i/kXr1+q9IcA9?=
 =?us-ascii?Q?K0RW6KT2Eq6E3oRPfp5rWlTq0n/4Ehktq+fGjHP4GWj7akLKfaX0ij3LX1js?=
 =?us-ascii?Q?w0zkyW6jg+J27Aj7xIQxKMP+CR1Cj8eEYisiTaVtljku8OR3QKV4JyW2XEKX?=
 =?us-ascii?Q?5dc59xKyxoUrnZUZ8c0r7JFtxeaD/AQ0GkJwaFlsVo1eHaYJYT3MzzR9Zq5v?=
 =?us-ascii?Q?S68JKTmkpgjavXtD56qnByywcJtZmh6is5/KUXtQ3VggRAk5//t8v4dFeO+3?=
 =?us-ascii?Q?mktsxtLr2OKzf1QRnvJJJAj/DxOyAgOwrplavK9W2i/Xv5zd//OXcy7bR72K?=
 =?us-ascii?Q?9U2vNwinIBMDFnhdRoiRprR0rniFmNS6uXeeGLig7GLwQLxmixRpqbUy2F/C?=
 =?us-ascii?Q?Yr7S9BLqnArAVco3IOklSXLk8veUMgosVmjSP3hSNH8332yKhz8GdCC10iyR?=
 =?us-ascii?Q?kusfKgVzoWaKym2L5M6so9jQagD1IoaklXiF7JgFSfVLunFMeuWSfywe1J7L?=
 =?us-ascii?Q?+Yv9+2kF2y3v16G+AylCQ1ZplSA16b03EZ+/de/hIW9Zw9gA6A+7UsaEyq0k?=
 =?us-ascii?Q?wdl8s7gkvJR7LMWOI6tyAu+bhlLrm+ON+BXxhNSQovjN+lAISpMaw/QA32vH?=
 =?us-ascii?Q?J9X5IuCeu23AcINqgOWH+m78VBEr0JPK1QOtfh0qpHu5R6lsDYBRdXhVIHIp?=
 =?us-ascii?Q?sPpKggi1JjqzQN6LV+1mZFRrgR3V6eaUc7pXuSvdshHD5u4HQJPqjXJGO32r?=
 =?us-ascii?Q?LlZbYUOVEc4awV99X2sZ9PxuU6p2al3o1VvW/3f8goLwyLBFdbcdQYazkLSa?=
 =?us-ascii?Q?6vij3nSk9jcNejOWMczWR1T/K5o7yw2yGD48fsbvd4gW4djc2oPc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 447bb968-f0d3-40c5-a23e-08df54922100
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:44:30.7794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UGFFjQDhgS22aiEg0vxApOzwLfkd2HSGg8DCcLxO5zccLghZ3NP+vb6PivGlIZuhkAx+YT6YHi0ch/VtjOiXmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9412

On Mon, Dec 07, 2026 at 01:15:10PM -0500, Gregory Price (Meta) wrote:
> On 2026-11-27 18:01 -0500, Yury Norov wrote:
> > In preparation for switching nodemask API to runtime nr_node_ids,
> > update the boundary checking condition.
> > 
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> > ---
> >  drivers/acpi/numa/srat.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> > index f5616830f5a9..d7acb2e973a3 100644
> > --- a/drivers/acpi/numa/srat.c
> > +++ b/drivers/acpi/numa/srat.c
> > @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
> >  
> >  	if (node == NUMA_NO_NODE) {
> >  		node = first_unset_node(nodes_found_map);
> > -		if (node >= MAX_NUMNODES)
> > +		if (node >= nr_node_ids)
> >  			return NUMA_NO_NODE;
> >  		__acpi_map_pxm_to_node(pxm, node);
> >  		node_set(node, nodes_found_map);
> 
> This code is used during __init to actually fill the nr_node_ids map,
> which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
> during __init.
> 
> That would have been helpful in the changelog.
> 
> I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
> but please update the changelog to reflect this nuance.

Or switch it to the __first_unset_node(MAX_NUMNODES).
 
> This is another example of "subtle changes" that aren't laid out in the
> changelogs. I agree with Lorenzo that these changelogs are incomplete.

Yes, I'll write better changelogs for v2.
