Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667203;
	b=tgzTLMQTz7sgKXw15/o/utkOVcVt2UQNpEy0xFlfWL25b0bpmBYPpp4xbgXn+/YaQDFT
	 2parUVBcbbx1xNPq+Dzw+oO3W3XHy+5Ca4FAwTrmzyPnFQcoTNXdsWZCQOvobHtgpH7GQ
	 JvLSlxYjWm0+kCA4btLqzyRxA6HPA6CIWxIM93aguBqhDqRZAJ3flfkdeEybwz3I4wbY6
	 Tdlev4uCJOjSOVoWrUnBlhWANhPiySa+V1noWJ5QukRfCHuNe5nqZs25d/JR7amI07qSP
	 rLm1j5BZraTuw6Ag0oLaJZzMys6hWNRJdBXhVUjc40qtiDcwyMJza+I0kMyJTykqzQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667203;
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
	bh=lffxY1Pgv+FzZ5jzKtm1sF/qizcdplUyaGNFGIM9EMI=;
	b=FMnkBp5cbfBawTPW6+X9s/MnI2RYD9sKQ8A1FTAdZjnSHLS5tny67Il7taMpcT0prqxm
	 RTupXstfwQgF2QO/i5+tbrl3mcNdrKpxQcSKo98B2I+o9Fc5g1RBDDlNzZbkGNk4G+U17
	 J0euxpGHDEAfoZBd455RTKHzzJ+J3liRIzYPrieHz335jfd/bl5CKu8lqDJahBFaEN4Ek
	 WDjx8baQdogMHELJRiWf3UCooQRvlQ+80SR8jRhcZw2HUPwQi6GjRs8qgVumHP+pLpkLY
	 jJyx0XxhYf7wDpTjlUDCjG4DGLZUqehGZ6a+oydOt8aApj1+6pZD8U7vEtfaCpUsOTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HJkU1Lm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.23
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011023.outbound.protection.outlook.com [40.93.194.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C35606A31D;
	Mon,  7 Dec 2026 18:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HJkU1Lm0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rEAozlT8CefugAhCfeJiBvZekbodI0HaUTj8cFLaCRC5oEc0KhM6ZNiPvZuX1uO0+PfsyXJqzzpSRcwIbWhDpw6lurGEzpi7WCLpraxqtbiXuycEzs2cUt5msVvph3BdiuIhI9MS4CKrdbagtm7vPUxWEKX1807Qs/cRkeoyalQDO6Enje1QhT+VrWiuTqsDYYzQYCUuAcABx+PRo0Sc90+uqnoe2/aLMgJz3hvwBRzDp1iKSAXiqWQH01SJ57aF1ISkmyitwU+XXXq8pUx2rP6Fwb+p/w7pfpAprxt/HZEDeA4B/pV9G5cjlDkV8dGBypWsYqu7F1ui1TYZC0+HPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lffxY1Pgv+FzZ5jzKtm1sF/qizcdplUyaGNFGIM9EMI=;
 b=N9gBL1h0ZchvNlHYPvIOrHmTYYkqZwWJUglzkjZk/Gd3ibHT5B52zyq2Rg1fTcV6oy/2QJ7FcrCstzGGe8EC0UViuBk0n+HvH+NZ0E/KK92bEaSxre/nDCVPa6t8FOHWbEd/BAnYsuUh2IBqByElLf0ZVWyOdPP50uYgpVUziil7Fmgx+CQiKeIqh5+m3KjB7pHBWZD2OFYc4U+f2A0WIP4uRB/daJ0CnjEUcENFMBIV8Y6bvq/3gZFsVjUGXTebxILSt1UPCe4t5IcC3LtcQ6kDunEtaynXxXMMrTIQtRmi7pr7TQsQ7jnXliG7amWzPJpeL0Do11lumL+HzYskUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lffxY1Pgv+FzZ5jzKtm1sF/qizcdplUyaGNFGIM9EMI=;
 b=HJkU1Lm0Hcvh0z+p+a9DyBdnsSHJsczfEUTpCXWbAVkNgQkc9Frjsrg2Mujx/EqyO/ErAoXxNVRf+w3xBvh+g/c4fNbj9VFHdgmIqkCfYbNzklsFHivEgRRXEfEaquq4j/cZDh47ijXArKmydqT5mswiboWm/qfO8GmaUNHdjI3oOvuYOqP1CkUBakZpaZ9Q21e377gFsL6/8r9kv9it/ZCtyJtvjSR+psKFhJDvge4LU3c3Zp7B8oPmoU+IzTC93+vEY/uPZWADrGNFMtPE6HryV3JO/LijTAh1MYTtiNO8PRh5uFGpuArnwye34PwpbhY3Y5nRn3R5a9njQxqBpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DSVPR12MB999259.namprd12.prod.outlook.com (2603:10b6:8:423::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:13:07 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:13:07 +0000
Date: Mon, 7 Dec 2026 13:13:05 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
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
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axb3MdS7EIoMJiIp@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury>
 <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
 <axbrjpKhfsZ--lQL@gremlin>
 <179666497694.2841792.8004094931466633273.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179666497694.2841792.8004094931466633273.b4-reply@b4>
X-ClientProxiedBy: MN0PR05CA0001.namprd05.prod.outlook.com
 (2603:10b6:208:52c::6) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DSVPR12MB999259:EE_
X-MS-Office365-Filtering-Correlation-Id: 76b54e76-6e96-4443-e636-08df548dbe67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|7416014|376014|23010399003|366016|18002099003|22082099003|10067099003|261102130727099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021135927099003|261021123027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	oyHxTiT7VyTfDyiJaW5NWooojYwED2rjqj9dw2lBBgiDe238KznFO9OgwdVzutaybn4xOU3hYRhiLs2I/6gAuv7AsFJLWyrjUAE0gagL3k1aBwjjLV0rjCC67pO2sae7OwDsaMOCJXH0yjWMPH4VDP2hoBegtOye2C3aEEXRo1hkwiOGy01e0o+sRlrhw8oAlIJJ/jVfOmv8fo5WV8O3sgMh97NEg3mbWoQz0T8tLSGBdJMPx62zXqQscF8MK2Spe0tsHrEM+nUdqWdvt5r569yi0gOITMbkx2YosfMleTA6Lsce/prAnWpu2FE8vE4fg/QRF4tky9NoCiTnYrJeeUoxSuvVHK+i/QbhnvdHj4FHSgtaXKuy2uUkeRxTpMQWm9C7B/OE4hwLIHPBIPdDfEsgvVryYO5E+7m2WYr4Mr2CQZwF+9Dy5+GNyYJC970+izEEe5DDQO6k8MTT6+FE9FL8svxEpL5AP7x5wMXOMKHmpndAyUcM7PSk7HlTs7aIrQ268GpaItxl4rXHeftSWkGqKHBWcJ/LzsTtCfqCy6ef9jsZ8xZIMSJEZOi37mCUHqPt4BDW1ePGOgNHL1aZZspgy2enFTFHWYvgTqQX13XtYh9Hc96dG0/KeiA1FLIqFJL09jMtWZUlnJwH7NdbHt5llzpiwpzf5gQVn7w1KNo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102130727099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021123027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WmjhHz3RQmHNVpsnLdJybsH1k/5/Cjt0I6PnbZtUhTcRgoxmxW89D9ar2WZx?=
 =?us-ascii?Q?cuZ50LqyMGWULZv0Jtva0QD2vYX0+inFgLQ6DQZijdh/rKUFGQsJt8nJ2lq7?=
 =?us-ascii?Q?G/6bt9FtiIHzjtcAx4mAHyyU3HitkDGzrygpNEO+uM9wy1geXDzwj5uFE+qd?=
 =?us-ascii?Q?rE3EXBkRYXH5Py786VgSiBRb2uVo1NG1Rt8q2vwCd5QVLS8i2bjEG1Wc8Lwz?=
 =?us-ascii?Q?MLVhu3MKCFBiRogzmJrYj6Tf6kTsI/hVbdjMyiK3SoR3v3Mk01ELT4MbZfL3?=
 =?us-ascii?Q?fKHepomXFL5tpyy7KazMqDU2bH5LVdByV3N/FAiYkEHiiny5BWufyLy/eIvM?=
 =?us-ascii?Q?/OeIOMsp0t9bOMebRfGA+Z0IrYGBHSKp0JYlD5DRrMNanb/WAUtZNsti7RCA?=
 =?us-ascii?Q?r0kZZYzxm0DWAsgiKOwxRg/zeKWYNhOznIj+f8JG6ySVcPCJKTmVtgWuhnM0?=
 =?us-ascii?Q?dK2muetRh+4XZ3NSoOmLNZnpKHz1RpNAUzW+45rQapE2ZG9okVhVBumA1lGO?=
 =?us-ascii?Q?7jB/GbDn/G2YAgGKfIC/+ftROBOTqz+tNj/hMDxRByOcCWA89/YJmUOS+Kre?=
 =?us-ascii?Q?iALx2nvskC62fZzBlONS/JllgciMvIVdyeyt9xTQtbtoMmfmqWJIbRA+EFIh?=
 =?us-ascii?Q?y1QJoQZVzbEf2vvlKEGEIx6LpdP7WKA5/NB9SC28bU0JtRG7X1WHezbkle1T?=
 =?us-ascii?Q?Za2a5lkLg4aaNBRJKw8XQKtduREGuvYUzANBkQB2SfHYUEz3LVxffEj6BLSi?=
 =?us-ascii?Q?cGOErbS0+7hpflKxwzQkz8dohuTatc8CWDciXl2pd+zsMIbEvYncqjrMqpsJ?=
 =?us-ascii?Q?MvFG7Ag7uyegjr6fTtMLTKcQ03NBpWQgD3yMk00qiraUEhIypYHohV8s9mf/?=
 =?us-ascii?Q?axlJKb2G3n8ZcgtA4rbxrZtUcTIIiBnCZviEIrEl+NJ6WrjKSPAcQT2/O1LX?=
 =?us-ascii?Q?xJYQzxizE/BLrBdx9SmQYQQ+O5R5vIUnG2bcOfj3+gO4bA0pg83UiJNX/swU?=
 =?us-ascii?Q?gPjdgvDyKWkD5Rc+RPWEUP8IeuGuHqx0H75NoE5ZLwWJG1tsETS2utpbeX9l?=
 =?us-ascii?Q?7FlLWY+DJtm0/LeQeYsgM0j7wdwMw75DmQTJpbeYQin7RamCh4gm0DI4htHv?=
 =?us-ascii?Q?AHWMHoVcRfsm5tXMGsIR9rW532aUUalUvFKEyid9VZisjlPwGnZvnFND0pUT?=
 =?us-ascii?Q?1X4+UG616BdKiLlrFDHNg2eR0OrOw9yWNlhiEzcdPebFSSrrtRGRfbRDBENM?=
 =?us-ascii?Q?evL8zxppoN8skuU9R/DuyGB9UoBMprwjBPU89g46O+kD3jqPuhTQudcWmj7U?=
 =?us-ascii?Q?THr4Ko5KMcFz+/kZFtwqb9zyyuFggHhHHHIHg+8tYovpNXHRepfPv2W0S8+p?=
 =?us-ascii?Q?g7tEBdHGGt193L49GwFXh7b0EWoozx9gjvil8Rh2YrkAaXAL89Pr4ZifJl0u?=
 =?us-ascii?Q?4bvHw/tOe8uKZx0B3nUDGOkaqnS445iaEgyLaZZBXpEcezKRcs27bUPxjtER?=
 =?us-ascii?Q?sBQNmANvMOkQfCbXUZYQPCNAZD0hL/t6KpmrNq86+sA88VNqXU84hb71rA6f?=
 =?us-ascii?Q?EIDnFk/UWeLWUekzw54YcYJ45qFOV54LgXyaF6LZao9fDqfLuQg4XOAtdiaG?=
 =?us-ascii?Q?YMpSLAPa4xpbOgQZLA9B3q6daUlYkcuE+p/B3IX+WCuXAfK7oV3iZu6TVPFB?=
 =?us-ascii?Q?HwRnsADnFrNKi+/KfDsvjfx3rNxuggyaIuuxzJG13q/fLFVa9JQwmWzYdY/e?=
 =?us-ascii?Q?GcBsXzPgjk1w32zBvT1T83Bvfn7HgGxX0iOKdvvvn2XqpnXfbG4h?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76b54e76-6e96-4443-e636-08df548dbe67
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:07.3582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sgK8PsxdvvySNX2+45LrGCAiuXd6105iscaodF0tOisSgrL491luuGj0vuhkUZOPei9PvIkll60b+qwXNsngIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999259

On Mon, Dec 07, 2026 at 12:36:16PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-07 17:26 +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> > > Lorenzo asked if this change has visible userspace effect, so I
> > > demonstrated that with the most obvious syscall. I'm sorry it's
> > > not a hot path in your workload.
> > 
> > Just to clarify (my mail client highlights callouts like this...), I was
> > asking Yury to actually mention the user-visible ABI changes here and
> > explain why he's doing this change + how they were tested :)
> > 
> > Gregory, if you feel any of this is unreasonable do let me know! I will
> > send you a nice HTML document with an apology in it ;)
> > 
> 
> Set seems mostly fine, nodelist walks and operations can affect
> allocator fastpath while things like hotplug events are holding
> cpuset locks to update masks and such.
> 
> My initial spot of UAPI changes on syscalls and cgroups just has me
> concerned there is more surface area subtly affected and I didn't
> see any callouts for it specifically in the changelog so it makes me
> think it's not well tested.
> 
> Might be good to test the linux-test-project uapi regression tests.
> 
> If those are good then it's probably fine.

LTP is the part of both -next and 0-day testing, AFAIK. I'll run it
myself before sending v2, to make sure.

I'm pretty sure the MAX_NUMNODES is not exported and not supposed to
be visible by user, other than through the NODES_SHIFT config.

Right now we rely on it to assert user requests. This is conceptually
wrong to me. If some test shows regression, I'd carefully review the
test at first.

I think there's enough comments to address, so I'll wrap them up, run
LTP and other API testing and submit v2, if no objections.

Thanks for discussion, guys!

Thanks,
Yury
