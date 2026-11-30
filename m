Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056380;
	b=VCa2gDnM5Ok9KKr+ZWvnRA9b0Gatc6CMU+D9TdEEDfjGA9qxzOEQ5cHFsNksJabQYM2r
	 Q5yLNjTQmtd4VMxqIrHDidjbD3S7bD0kaTBeiejJLo7qpdWcWPRuy0EvZ6zzTtHSlMWoW
	 0On9iOph8VMRhUd19uiBYNP9ucYacGRgS4peeTlS+zlHiBF92m60IXSqX7zqjVLNXHd8y
	 XcaMYkiBcSz1xHZ1gecIXAt2ts4K19KNjeri7f8PmXUbyKT4oDDJrqO7Hw0XHZtd5omaS
	 B1uahd6faazhck1k/tKR9/5eMBddbn7vM+HJOr2PmW67tdQFpaFJTavNdCfJ8bAws4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056380;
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
	bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
	b=nRnHcDZBi0oYlUy3OOPjmpb1VjoEOz9wLp/htvFZg291PkfJzsvQobXcqKqY71upCDed
	 KkeVFNgPGQuL7GsVp/9ygag5cCS6f/GhhhDvQd8vSfz6ZRa5bRNC0fQNeeyBmnihwOD5t
	 H+gAvQYfffNBwgnt/H9dUKEWkxwE95by8TFPbVdBQuYX6MYBEtQjvfKWvZjqPpCo81Te+
	 zIr9UT8tx45GhFm5T3rRg+pSLZaB1ChwDxkKgcnDZSf8ilcHX6oqZZKkH4gLw7jLGcrBz
	 KBwaWgldoyeAMieA76Yn2cprZPWtSLjjo2JiRT9uwBhS7zQIJNzkNeLo6s6IIcaijwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DVuddF6W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012019.outbound.protection.outlook.com [40.107.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F910606A32A;
	Mon, 30 Nov 2026 16:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F910606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DVuddF6W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xyHx7iQM5fUAE16gxoi9e/H2grCGIBr0qkJdFzQxJ5M7oEbS6GWdEY1uMX37WlIGtWII+ndgnCk3hG9UBNxzctyamWaVixnAI7DyubsuOkTIbH8aOqpdnO3ABGaico/57Y0VBMbZK0ot9yU/AFV5LpM1bi/Uo/+K7hLRiamSDsBDiJD1p63KlhXsy8nvRk4izYlCjcslnIB5my9h0s3XVzoUw1kY+rJaUHsLbx8G95W5Ta/IfkvAybTbm/XzMvtGfLIYWKfT84vCVThHjYv/UrCo2G6qVyL3d7UCc5IKKMs0kcdnoJOsT1GBv5g4ISW4aCbFgZMtAcZJ5Bk6EXpNqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
 b=QvlRJY8CK29Mez3JO1V+oiRr6eX0o+xyNEXcqAS1BZBWf/h8POEl77BrQ/+prcMA8LqYU380WIlbSympEfjq74NOX6F3SRJyjnty4gKPu6GqlDq+2YA6A72kBYGctHKWd8uNfYBBcZ8q//J+u+yJyy/Z3e+/uVMGkiK0Xhgyyk9MN1TJU1xOD3pMABiXVR2NKEdkmJwxYQiGuqwNQugfrWI6tL2kRG4CeDAhF3l/EmW6nSdhE3p5iIdOjheH4S0vRSf2NEQ1Pyja1kwQvrlqDDOCjCfLjfVT+cGFVcZ/iVWfaK03PBjAIi84RYBT5KNbudjPOBicW8hW/mu1TgaGEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
 b=DVuddF6WXugh9xtam9TMtrOXb0UP6NJj37q1VhFLtF8HlSw2F4bH1HSyLkiIhC0+FVjfVSkTZW9BMshUnktCTaSkwmuBVcpu0fZwqrKrkqWar85mYFr3WkqFcIXhMyHQcyueTCrsNivRZOeamWaLp5qQGnXaD6kAz3//BgLq+pqs7iA9JoNdnIrgF3ezS4a/liRqmaodTWD7/6950P0GYPuc4pKJKHG4SkVTIt35MgT/vXoF3n7IQ1pDNccI3UK/sUtBNATK/Q5Ry6v9B7w50pCNwuvKLKopP8zAQdzsll077HG8aWh/EfMclf+f3P3GhrSMUQ7ATwv6F8xOQgk65A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by IA0PR12MB8227.namprd12.prod.outlook.com (2603:10b6:208:406::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:32:51 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:32:51 +0000
Date: Mon, 30 Nov 2026 11:32:48 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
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
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw2lMLz-q4M9kMKU@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0112.namprd03.prod.outlook.com
 (2603:10b6:a03:333::27) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|IA0PR12MB8227:EE_
X-MS-Office365-Filtering-Correlation-Id: 449fe207-b211-4183-64bb-08df4eff9337
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	AmAO6VLlf8HPx8AGVzuCg8yDhUy44p80eMusG3bIiNWL8+EXz1by2Hzm0WWHyCWynhXKOqSfRJ0hdpnXecKRt2rg9Btpa5fl7S7g+R1U6kOdJPYbRIYcjJUssb74sY6N1Ntwg0bSfkiNJIkDAhmgTyEE7fvYLeSLbVIAny8RP9sRLWU2XEq/iNqczJZ4Y8oBQkZIX9cThjdqLnGm+junZlYOW+eMISVukkgh0R0g+WQ1pY1HzM9WC5obPtf2lR8LoptVCWIoLExWqUIGahGqKTPJO4Xh8Dg1nIpyISUavhvjyZl5xA0DbjFsRRKiK+tO/DVUJbA1AxPSgszetiwS/bTG6SuNbMs873uICC7r8g/yGCF0Y5DiLarPkjGiEJb8ziHRPcp+yyZbh5bfHO5JH+6NMg8Od+e4TAciPB8E3ozUG6FFUmi+pLplvO/DkWQ6dqvaZ/xLF89GdcpqLrWfEUd/2ajVQ67Eo0s98j6j2BLF/pkbCdLJOlZxwnIDZRPHTI+kojreF7cwyf8fMer3Lh9pCH/KmU0JmH36+VdlFW7CqL1SReRR98218IVUYesPt3FDQSp6rWnRM+8ZxRAoHeNZt/l3incePhIyTPq+L1k5wVa295YLMCSCwCNUaMjfmLxEdLl70ManoyamuYLshQbK1gQknMJ0RD2nB7Ano+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SraJNHMvjF7qklaKJ4pcXwhk/6/FX0lXgjhjMlG9tEF3TOe9ybc7Si3IT7HZ?=
 =?us-ascii?Q?OALKQ5nUL2qSOaE5FtMSAzeswuBofBI8ENq6X5ngkWGw1yEp5EhdSpWoNAvz?=
 =?us-ascii?Q?J1WzHC2cxQPjjmpunDgcOJ2QwSo+kFsDaeD+5PXaynr7qeCUdF7xNRGdsPF8?=
 =?us-ascii?Q?7SUELwI7tHQfavR0GYWDAT7Ht16j8Qai/nWwKRc4EPduSPBYdqfI7EwrTTQ/?=
 =?us-ascii?Q?HoFYEtiN8hQ+vE1U+No5N+dP0pQffwRB1RYtYoOk2TTboRCzgBV2lQb+Jsmj?=
 =?us-ascii?Q?gTzWua9PbOCb2gy+gZ+gV+nbvuuB+9xqaPMb36i5PkxqsnZ3OqJN2LzxxiiI?=
 =?us-ascii?Q?3TFEA3bFKOmCrUMhwAQnKfZnsx8xBM6+MJgCVoLr29/KlGLUvDRzXjOAHfiR?=
 =?us-ascii?Q?mypmlbgdQ5lJ9AtKH+dtIoBMYJnp5xoo4aWifchAH5ahJ8x/F+Kklnt0/D2l?=
 =?us-ascii?Q?Z4tNwhO7mPst7DIaov6KCQuoI5yYrb30IlmeCQVM1zf2hbFNEbuimXR3GP3F?=
 =?us-ascii?Q?wVIAegX25FJFQFTsG0SjrQ1eEhWBEF0YAwYnAZRWLqxI75wB4u+CxnLSCv2P?=
 =?us-ascii?Q?ZUn8lkFfeTlfdkQDMXK0p079D+Y67/h3vjRABQkcVyZQuz/wOGtnKwEmYoa9?=
 =?us-ascii?Q?21P8dlGUiDSzpOFmryAx9u0MDZVif0gxy3+Cpb2JGDIJXMBFEex0u9Z3Z4bg?=
 =?us-ascii?Q?nReEUGgHxfokXWpGscccWq/oHDY3La2+SwpVbCvYFVQm4Cxm2pEjWkScNgy/?=
 =?us-ascii?Q?tdGLZnQdPL27GTSV/X4QfSxJhej/UgeoL5+F8Np+C8S5e+r8RDuY2VG5zqpV?=
 =?us-ascii?Q?rqLOTBIPgIT8F2TladXSYO31DQeZNtByfSenbkG4itTN3CX44c7Wz/74zGvQ?=
 =?us-ascii?Q?7yjwHiL5Ady/C5TzzZT1pRrz05VIHMZCmgvMULnxhZClQhiuA6yIZR3ywoSv?=
 =?us-ascii?Q?fhuYDEzqias9gIn3RWCvskUxAjFIWP7ZZAdPY5nGxEVN8v3DB4woYQdo763f?=
 =?us-ascii?Q?nDjsQoK4fuKDsskQ4yY8yZ8M0S0aSDE69C1lPc45QnmqjykprVWGyCTdTI7d?=
 =?us-ascii?Q?e4cIjnK+2ne9j2z08CTXFJnvuqxtlcQOKbC0RULI9q4KeSKQzWspHWB8X0hL?=
 =?us-ascii?Q?+Bmg0qmrUV6zzjrHesF0Hh/z8NcAutorkBWC08hwZ2F6PTC/XnTgXViyPQij?=
 =?us-ascii?Q?AsxFJYzAoFZhtu2X9xGCEn5zL39arpXebBirgiPVnW+CXeGfdt8SNfubBru2?=
 =?us-ascii?Q?UEhqySQ3QnooHwVi4DImixphc0qnhH8VQg1ztHv8yGFIfPw4AAM7Sg/GxdEJ?=
 =?us-ascii?Q?r7DGp0N2tZVWRUPcEdtNPOgvaIAutVsojzEVj3vIXAnV4GUGCNNEFxHgeriK?=
 =?us-ascii?Q?uK3ehnVKFAXhkMqcN1I9d9oLo9R13nps72GNWMdjCy26b1vZTwRCOS4BHq7Y?=
 =?us-ascii?Q?XKIv3HXWXpZBLL59X+XojGBaG1Jc4x6VkNnY9bPqETvYrmv33YMmfkiDEfLH?=
 =?us-ascii?Q?Ysd0P2W2wRoPHmxOPYlcSaWL27vByMm3ud/Lsdr3TxwNgMiwy4gpmxtjPbi4?=
 =?us-ascii?Q?uUngq8NYWkbp94FWdwvXMAeENjKFmOAQGZdnNu5L9EZk3OTfU0Xbn+Fs0SAZ?=
 =?us-ascii?Q?WcD5TUz1SOTRJTursDHVq0t32+bLqKeWidIrDaP2tFNVo7GQlI7XTwtE6cBp?=
 =?us-ascii?Q?/TK9N3fy/iQa51f1c40L+XHpFKPrXliOSiDaPqvA4O5ZMtBbADbmmz1hEA+L?=
 =?us-ascii?Q?w2woPPh4vCa+tQybsJsPkWfTaxvSJzndtWkx4Q9uTKU9/TctshKb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 449fe207-b211-4183-64bb-08df4eff9337
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:32:51.2354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rT1Gq2XnhFS9BInc5Ts+WBFgG/sR6fpGPVm52PdtJp9Q/sKDuxVNH7tezcwMKeyKCtVe6GQpSySav26VddkpIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8227

On Mon, Nov 30, 2026 at 01:17:53PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 12:51, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> >> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> >> nr_node_ids describes the runtime node ID usage.
> >>
> >> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> >> actual number of nodes is typically smaller. All nodemask functions
> >> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> >> on every traversing operation.
> >>
> >> This series switches the kernel to runtime length of nodemasks, which
> >> also saves up to 8K of .text for minimal config, and accelerates basic
> >> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> >>
> >> Yury Norov (11):
> >>   nodemask: add 'small' and 'large' compile-time sizes
> >>   nodemask: pass nodemask length to node search functions
> >>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
> >>   mm/mempolicy: preserve full-width userspace nodemasks
> >>   mm: switch to runtime nodemask length
> >>   MIPS: IP27: switch nmi_dump to runtime nodemask length
> >>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
> >>   mtip32xx: switch next_online_node() to runtime nodemask length
> >>   nodemask: add nodes_copy_and_extend()
> >>   sched/numa: bound cpuset trace masks by nr_node_ids
> >>   nodemask: add cpumask-style operation size bounds
> >>
> >>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
> >>  drivers/acpi/numa/srat.c          |   2 +-
> >>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
> >>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
> >>  include/trace/events/sched.h      |   7 +-
> >>  mm/hugetlb_internal.h             |   2 +-
> >>  mm/mempolicy.c                    |  55 +++++++++-----
> >>  mm/mmzone.c                       |   2 +-
> >>  mm/vmscan.c                       |   2 +-
> >>  9 files changed, 123 insertions(+), 73 deletions(-)
> > 
> > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > looking to take anything non-fixy further this cycle ([0]).
> > 
> > David, what do you reckon?
> 
> It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)

It's not a fix, no need to squeeze it in late RCs. I plan to move it
myself, and submit PR when the merge window opens.

Thanks,
Yury
