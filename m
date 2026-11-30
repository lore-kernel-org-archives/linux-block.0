Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059726;
	b=OkHbEJ7RfvcRrTBedlacq1F0D2WDWrdYaY2SXiwSmrga9r0Psm4xhBOgdPPq221264D0
	 2gCafDJ/OOU7oTng6M3Pw2xIYyiau3Tf2s5WUlf6AyNeR8FAtWT8sDt2YujXrtZarQLjR
	 /bSmlPNfKhztVMADVfCVKXZzLbjg1cbD3Y30aoxY4djStRX9k7+OS4IXuU5sdvXMWRLfZ
	 tksoIUwqChBI3TjTCFpAvs2q5FS5zNAu2ljY3otDg5tLvAZNCiO6rRB933LMBQaSlbPiF
	 J3Uj6t03IGsawMdb05qccKsm3MZbSwzM5f9qZN/oqEcgFNYbKcp2/iP24vOfnkmrg/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059726;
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
	bh=o5IfsPLm2nJKeXxe33xT5guTvV24aUm1LwWBsEcvMDY=;
	b=UkZsssy1Pcd7kJLiNYivBEEBR3xNn8VGGzjOvyEo4KpmkQcFbhDezS/h4hbcixnU1lDU
	 7OB5q+UaJ32x/3j9Yd2kBsl2d29kWIVRs4rh81lEvH8VA7yleWtRoRipaKqgNxx+4eKiJ
	 cHXNT0KTmf3L2QI868Yp6Ooh3I4nSP85li5z74/7Insl9H2I9kMxiGUTGXqel4+7Fxjk4
	 jsZezH1xKeEnCE8mlLZcoJf0G/280ISz6QrQzwX0SHLnOQpBfaZLvibKZ5lUUw3k6IoE4
	 BL0jjMWyQcdrNao+Ds56X+Vx4PURet1J2h7DxAgIjYz+ZuBGQdXb7bBHfprv5de0s2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GECZaj1U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.54
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011054.outbound.protection.outlook.com [52.101.52.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A0A606A320;
	Mon, 30 Nov 2026 17:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GECZaj1U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xsL2J6n8GSLaVzhtlDWhlWLq9yHiVLN0WySbg22AEVJiYqiG78jlf9hPykeexn7S4su15sa32wBOpx5dwwEk/PLp45Bclj2oKgeOeJnfXtOdmOFkVRqqUXwsQ39Ep5ByyAndFhkjZclGMEpP1WJctXJNzDuIlUFO21ASqUXmhl+yeFwabVHU8efsLMhcBbag/yWizQr59Dd/xyBzYZgNy7rC4TvDGwDCtjJGtDxcloKCquQQsrNHofYScZ5JLL3Zh8gsvXJPi/myJw0VjgnYR4KvL5mWBnq3tkOYGxNYIaZJbHqcRn8TS87ujMaXaF1LXjBMO7468Iakj6HuaKHAXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o5IfsPLm2nJKeXxe33xT5guTvV24aUm1LwWBsEcvMDY=;
 b=dk9p7wwrZCrArpy4tJqdVXh+baSI/RdvBYUWlDKK601/wpt1chhjnpw0dNqGZP9QfZX32grykm4FTI+NoY4WxJxnFtkmvMSbRfQj8Vp0tcRFGgkHB7R1xJZUVaLurnp0oFmi+PZOD8uFTiwBv9BEoHBCDGsEKPftt+AblOCWZZQXivHG2kU6vY2+AI5veo3p6IYi2Hq2+aKxZRm/9t9hVRnpzc0xbh17NkiaFu1B+Z+OoLGAbBjoRwJZAOCLD+8p4jdQq+ZwM8Ej1QVR6dEj7fBxba7159w6BDR3z+p5VCnK3mazJi/bbboSRvver9MVoqiVzEFmJBgw1dhMpgwTIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o5IfsPLm2nJKeXxe33xT5guTvV24aUm1LwWBsEcvMDY=;
 b=GECZaj1UJxSxk5FFWsWlKwJrY78UBRtgNHRTwmutqseledl/PBEZAmFZhpva61b0Vj8JePf/tvJdEzbny8VWcAb0Zd2fy2Hgq3nnhbcr6bv9beC22NbaqFXWbn9QsWq6je/hUJydczdqZl14iHHu5WzvLi6VAmj5DchR1eGRYpQD0oc0MKSgQQDRyVBkSRK9SKwh8xeMSY26FKb3oWYw4GxyA1vphrW7QcMxByt2x7FLQ4Il8R+kYlwDdRUIfdojPkUjgJWPakKo1WlHNNrW5TwTS+SqTyTtb3WOjkdVpGp5fi5g0eMEJsjBydngLRFuDuvl4caCW+wv+yNaSo0a5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by IA0PR12MB9048.namprd12.prod.outlook.com (2603:10b6:208:408::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:28:40 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:28:40 +0000
Date: Mon, 30 Nov 2026 12:28:36 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-kernel@vger.kernel.org,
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
Message-ID: <aw2yRNAyAetE5380@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
 <aw2lMLz-q4M9kMKU@yury>
 <aw2moc5e0bz91uHE@gremlin>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2moc5e0bz91uHE@gremlin>
X-ClientProxiedBy: BY1P220CA0014.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::9) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|IA0PR12MB9048:EE_
X-MS-Office365-Filtering-Correlation-Id: 72785eb3-0403-4913-316f-08df4f075f5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	oeK1DjpZ/rtEY2ieE8d7BEhRPOKlOTYCLL71rXv+3t6Lf/4yEFRerJQ/Gj+H57btlOhcti38BQBau/mWdsYanB8O4Sh66qodCxfONh03vOvtmmKgNICmWpIZ4Ca3+Ai3yQD1uE+jdZtr9Lor9cYN+hgBZjbbIlQl799Oqe7xeZK89hbHNS+4ivleAFfV0NJN+8EEzFTkYZ9XngpZvsUaDoNFF/fNkD98nPPB6lteTXJTpWk8hTLbbVINEEVcm7rJ5TgV6cd5RNtkcs9HobipVzuSlcKtJaUgXhprNXo3AFwp2zBTtUX0ge6EygFdW1nY8mLOLVvt1HQvgihoXsF/+52rwJn71IQKZ2Q9JG231/aHIhf5v0q5UMLeOrULpRwvs0n3nj/swqQNU3akbRCG+YU1fpGeDftWesVo7b4DR4G+2iWBrGJUaEBcPoX3vh4QIjXto38sFw3QtkcQF8VYSduiBLc4emi35UHo7g+WNRiyU3d0PpR/F+mOZFhOoEHeFTe/pzRVkono5R5i4bp7JiEmbzwTQDKeKmX07JbSWs8oF2FPnRlxSVHewMvwRI5E1ypFnhUF2ARAOZCcASumhw9WhBmHpR565bCBxEgtCItm9KQmi8KYYcqm7v9p9nlXTX6I1l3eFghQuEB8CpE2O8bb4GtXDuuDB9bS1SJrrj4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XnxvRT1Z1ga7WLRcKhd1aPL7PDd1AWkIfKb0lIENYdAJMt2Pmr3ngF+Pfxhd?=
 =?us-ascii?Q?HHxo5n/Hf3CSy1QjdSQKQtFMCLkHCBlXx1FHB2RNQhLzvAxlSlOazZ4c/fsv?=
 =?us-ascii?Q?zXMCZdf1HJd/KLM0qx2gncY7gLbQNz2Ii/ej9WRm6D9wowx6AEalGxA7wCwD?=
 =?us-ascii?Q?3S9ON6dJ446x/27wnsDbYToDsvX5OZyoBPqiBvZ6haOQKQm4/gX8H+YBw4eZ?=
 =?us-ascii?Q?rGtC3g7/KZ3MgfYcNNfr2HNk5kq1a35cs37CK+MS9mxAsrFiZiEbnDTyf/LC?=
 =?us-ascii?Q?ViqQxQyhgM4lkvTfNjrSRWB3KRdzbiY8NA1O/OmeHqAPDa1laIcWlomEt5Zi?=
 =?us-ascii?Q?tl4Wpqc0vxn5cxaGAu6WsNJ/LHdvfnLIFFxoul6NgWu/EhCrIexRNBjWHSc2?=
 =?us-ascii?Q?utO3V3sqb+eTcAFbUOYobiBpk+wGFhTF9+jFm/HX/HAotX6uaMajt4q65m6Y?=
 =?us-ascii?Q?VygGjBCzWy2JswElLcXBusVSk8/qqs2qDbST+dqIEiYAovtT53WihG/qvFcV?=
 =?us-ascii?Q?eNdHVHhDK6DykC+vrEfcXEBQ4VGom6r86fR4V2FxFXphkfMp+DCpo+Nix5Nm?=
 =?us-ascii?Q?zv1MVbmuUS2fQDQcYRIq4uOgnqJp0dWOmY72jtllN85JMadnVGxtQAqriQlo?=
 =?us-ascii?Q?fRgv+cp5o3qPwVZxAhYB9UJHO5bSpi1r9uddJPIEnhiFhkxuHEK3BfjuzczB?=
 =?us-ascii?Q?hUwb3gE4QPommQLCVq5sPvHau0fa2y4YDSiEbUD9jtMJ1+1RXAqXNiZmyZRY?=
 =?us-ascii?Q?doP9Bj7KgvHGNnKDmJY/4ThTOEN4Z+2tRND6GWghtJQC6PRoZ/eFTKeWqyaH?=
 =?us-ascii?Q?giAIZucsEgzc0UWyqxUDrVby9MyppZaRzJCPKwGJ+oZE8qwNDarEGnPYemH9?=
 =?us-ascii?Q?sCXw8xIi9MpFBBIPXIS426y6VyPJoWf7QFRVsYKFVzgx1kBbxnTGctFgQYBy?=
 =?us-ascii?Q?k/1kiV81VNy+DL0QJ0DXwj8iebFfX27zGUTia+BDUG/cyLM93NA6hvWUajUV?=
 =?us-ascii?Q?lRUbAbLJ9KCk/quKbPLW4rpFr6L/2+sxmOLY8kAexShEvhcc7JppARN6Ryij?=
 =?us-ascii?Q?5w0d7lDgyBV7bB0ETvmNaDUTtUFlHLiROyfW2POXym1d9VMlxrmO6VVxm3JE?=
 =?us-ascii?Q?xA9ICw8GcVpLqBT9NYtolcu/wUiB+WF8/PB0WAiBRiqo2oAICDgBW/7Ycx7E?=
 =?us-ascii?Q?GvO13jxl11YiEphwakrZHtXPqRsC+QPHAPGEXJgU9WHaWXrsZ1ACIOJYglie?=
 =?us-ascii?Q?nihh242Yu/ZqPWq+ZArLm+RGmfjJfspo3eDaH8hUy0Qa/f9Zq1OyeqACU/6J?=
 =?us-ascii?Q?DOvzEkE+ZgVlHp9TmUlD/nGy4V9W/XbB3FcYhjsl++JoQkFOyqQZJBVjjsl5?=
 =?us-ascii?Q?NYM+yda9EoUzjGDpoxbJEI2YDuQokE2BO+aDOj7uXmayOlHFAOJQFOA853Vj?=
 =?us-ascii?Q?DcDaBl9fm2GK/ghpZqXqcDjsH77DtZBRQauN/TMfHdf/61OiNFZpNr7kSVq3?=
 =?us-ascii?Q?EhqehmSH9gSqbPaVy7BN35S3SSDX7F65hBDGE3/+GoUF6iH7dLXv9TVJtwdJ?=
 =?us-ascii?Q?vBSV6iNg+WzHUZS6iN8Z69RSYNYnKyB22VkGo4zKGam5hXBwPnTUBP96DT3n?=
 =?us-ascii?Q?3eVW2RywMImXy+UC/Jmtd5bqCbOCB6/nSIQfmRWanX0jFTNmxal5zLHwfIQx?=
 =?us-ascii?Q?TzE5lKsk+cyynE7vAPSDg5JwkNQQlmSYuYqvfiGXl+5lSFydiBP9zWsmglTN?=
 =?us-ascii?Q?ZtIhGpcBWOkKgHKtwqeVE9HgSAaOev2FCFXj3VrxGIBvSxjih8rV?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72785eb3-0403-4913-316f-08df4f075f5b
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:28:40.3616
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0mKJ+eYYk3BA5dhRub7UT2osiFzum91JxSSfO9oO9/OX0qpXJgGe2LT3NGnaS6JDz3vjiXSQcb4haQhBmlVbiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9048

On Mon, Nov 30, 2026 at 04:42:12PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 11:32:48AM -0500, Yury Norov wrote:
> > > > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > > > looking to take anything non-fixy further this cycle ([0]).
> > > >
> > > > David, what do you reckon?
> > >
> > > It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)
> >
> > It's not a fix, no need to squeeze it in late RCs. I plan to move it
> > myself, and submit PR when the merge window opens.
> 
> Err, that was about review resource, not who merges what and where.

Ah, that bad?

> Don't merge anything that changes mm code without mm signoff, please.

Sure, waiting for careful review before sending any PRs. But I'll
likely move it in -next for broader testing.

Best luck with sorting out that storm.

Thanks,
Yury
