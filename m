Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399935;
	b=uX+BrjcoUk2sOXkEaHXVqxz1Tzcbumau3qv8kO3t3HCxcnFOcXCFZv7NtNlcbsgUGGQl
	 ykzfPd94O/u9I8HAlWitgigG5k5fxZTeerbcomzq5XVjrz+S3JTlhQjFR8C/MvNfjJVSv
	 myG7oFhhbDgOn84pmpp7AmTAeQFPZIn/qUy+pMnGUneMgSwQbdRczPhsEuaswZnd6OxE5
	 3/wRjp9sEkqFsZScquTdM0hu95+Gz+BGrTanZdO7fwdFSkMPEOh4IUICJ+x9RlZqZv/5p
	 mhnTtzU5f1uWEWldtP0l3yFAQY/A8KAZFwUM2INl7X3FaKvFKKAjQWUlqfVDW95QURg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399935;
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
	bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
	b=0n8UvmBJSchjgtMRfYzEVh3UqkxIkBuqHIX7gyHIFjBmsgDl6bl74BLfeojooGUIhQvQ
	 7dnuzGClWFyyUzZDQKMcjT9JwTdTYY8LXIqbcdEtKBgi/VF4qvxXbyxZIxHLjotw76Ih8
	 8OzuIVIIX3hzx0/N4jj3ZwBkz/10sDdgAcJ+21voEcIOIp+lYLef4jiSGwj0fm3e+ZBGN
	 or9EdxsAP2GpBnVVmkrO/bvqkTTu93HnT2m6V2A8fvQ4Yw8mDP6RfMGSm4pjUrmRoV27p
	 HDb6FT0lrNImvZQBdymMFLRvR6cAImkUR9t7NA+QlzjpT9MHIgFBpGqZuI7tiOj5PUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hgrPVPeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.68
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012068.outbound.protection.outlook.com [52.101.53.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865EB606A322;
	Fri,  4 Dec 2026 15:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hgrPVPeg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pt52+jJ/s6NKCBLee5jcEZx9HlnGBq9SNcFd2mQcv1souXdQskSyVAZTphCaaloB/laouNmqzx1+Q63jwnJzg6LBHbNHMSCHdhkveQQL1ZlNURtSCZnUo81uywYZnhsPCxhtTQlajQfsC0GNUS3ZODU6QpWm+Tq862bTa8js2mlXTdiexqzMEFEvU9gXGoeyn9DOAAnFKDBTzVF9UbkxOQO85pKpoGz98pFFqbxKdL+dcHNKQRU0iIszBratAfMfLYk7Sc0dhrXHiKfgpuGgpVvRrBlz1JOszcX/5E/tih+9nJC+6imksD6KH0hSQwdlzxEGSl17U4m6W14KR2f4+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
 b=IZfHzecC8ig8lRsk4qfKBhjWQp4fF4n5MPAp+QtFnyNOipnGQORABTlr7RkKUO9KrpVFSeXAAFg5zT1DmAOLkqr22XngBT09M4YDsR+lvQcT4KHKpsjKiS3BpJxqxpy+CaDEzgy+deAA1mGwDHvbUPhuU+z/NsZknD/0pokHMbSbNzVKBOCsKXK1hJAEhG/WeXAuSPSrtOBRsB9IyEa1iKgxvXdeJDfMq2lgRmMkNUsrdsRZvfKrrB0zlfwgT+/H8gB5PP8yZzQ+CKtBxmfhVuJPaUekL49IoaPRhW8HX3D1qaz2keldA2FPMgjuj2V6HQWeAxEBh9zc2XTzLJHHBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
 b=hgrPVPegPR5pOSfYKwEd/AgOPzxq1e4EJUrpwAcpGGYYSWOjt3FLGQ5QWvaj3eybmsBFFsRhv26wMfKNn6pSboh1hvqK+DZP9LnNA6caIo963ZKgWhd+bJndMO1ZwEWhdswxcNGxmAFxb3LTRB73wutk/oJXIfEVtk1wGcdg83lqqcjjiXzR30d8gEHUAf5t9u8L2Lo8jOmHpr6rovYm8R08FzTK9oDrrxC1T+dZvG9BQCBEBn+7mA74LIWgRoHWwd3OoKVkyn4Dey5Z3dioLZ7dM24F4iYr586AZYA8/C5ik4txykxzRb5VwkaNM2hoNxfKd5p0a/iXSEIl9w5y2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by MN0PR12MB6102.namprd12.prod.outlook.com (2603:10b6:208:3ca::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 15:58:47 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 15:58:47 +0000
Date: Fri, 4 Dec 2026 10:58:44 -0500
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size bounds
Message-ID: <axLjHvU2UAmjseM4@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
 <aw9f3BAkEtF3-4TF@yury>
 <179635540504.2841792.2005044088717378533.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635540504.2841792.2005044088717378533.b4-reply@b4>
X-ClientProxiedBy: SJ0PR03CA0092.namprd03.prod.outlook.com
 (2603:10b6:a03:333::7) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|MN0PR12MB6102:EE_
X-MS-Office365-Filtering-Correlation-Id: 98c4b468-67a9-428e-2608-08df521f7acc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|10070799003|11063799006|5023799004|4143699003|6133799003|261009223027099003|18002099003|22082099003|261026135527099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	+Ja+Rz818bkv82Od3xaPhtTyBWreL9FYIQZrppe/MLgOdqIDWRbJbuGxgwLDtFsGtH7+gPfU8yuPQBhRetYAJMQ0fIi7xMAXh8qvKvGsQrrMnt5bKAsVN3Y5H5OhsHW9uLJLbxMxzhrvWkOzzb2TbdeaPwTESTdRpLezDWMA2Km4EjBj5tOabmxeYHKqCevITHGBR2t7rHhGHEoAnKPp1U8cZTaLhuFo1gXIhLFrKt2Ho1Wv72iQ0fsOCXvEkIwwdK2RwIDHwQTSOK0RHjVk7fVghpeXt+/ILi0oCQ6wDlWXueuiWJJ5uqIACym292PzTznqHNtcFBdhpC/fjyDmTJckntlEXlAa28UWIr1g7xty7xe/7028LK52a73d7UK+i3n/iEaDslRTP0ROtvZYbtbXPVCDdcPLpdIf+mfHmeAXXOfN7AGJWT1GtA32Te/c0Ym8SxTwuYe3H77OoCommQLxY1ncUitLJRMkW1TayLEOuBQZp3EgPorIN0hpWe9aHO31CEiN/MMM8ysuQaOiud9Q/6B9VBZ3y0N1HfrRjMQ0aHc494cDED5+dpvL4Xsq+JvYgE5//EUNVzg/TApjWSrCkKX5DAl1qvxo5usBW04NVfLmiccMZ3uDVlgHFWoLBvKwkCR2Usr70VxXo8bS0FfA6rL5PxdVpM/YtCBTM2U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(10070799003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026135527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z4XvD4HGmoXjrNPa/Jbux9tUNDL0+korq82qO2zLeSjfETKqxuM5++992zeG?=
 =?us-ascii?Q?VTWSLoDztCdVNdquPv/5SWHUEStD4cvuQf0v6rTZ0b1dVB6uUFcAbiFKeZk/?=
 =?us-ascii?Q?2h4vsw5KlcgLdZ6AxAzj5etk6R+ZjxZUC/PEzq48MWedCrWFAvJ9dW8ZS8RI?=
 =?us-ascii?Q?pc8/b6pKPuDwUPOY/CdYRHzHdMDYjJyuRC7j5uOcuBbU2M6/lFHnnjGSPGg5?=
 =?us-ascii?Q?lrdyyXFsbxjs3dH0cUgm3eKOAlrx3VehbZKBBAKc1f2FOxoS05bSQ3kgSjjN?=
 =?us-ascii?Q?91jO0ZN0USw8HX6euDyIXd72iu9X6DAK2xnfjSmCeiyV9+didhabqJbmlaRu?=
 =?us-ascii?Q?FkkX4H0yfuBLo2umiZw9LvXK+6lh5VOgFBqEeYtlJisusQcnlopFEg+kvdDL?=
 =?us-ascii?Q?ZRIB2ACqzR7cfjmS51BNAP8EDh1k236sEjnahIpfWJ0u8XvDtRBgN63drvM9?=
 =?us-ascii?Q?NpRei8qVDwFRE5nI2DiTK0Jhc4A0i5znk5sqfXMPBEaHHoEA6Kk9bA1+MBtW?=
 =?us-ascii?Q?2Yi2TalAs5flIwQQQbq4/jLnPzyOe71W7IY8kERKnHeS06Bklye+lZJ8Z8/5?=
 =?us-ascii?Q?p3eM3dhkCmFuEmPknCXwlV1wPhA8lRTZBVp84tQHy0/Ls16WdLkKbNP24By7?=
 =?us-ascii?Q?uYBh3Hzjv473OqWoPrjiN1h22lDE6/2VutcQi6yWRFrDI8XrQ/H3OgX7qw5W?=
 =?us-ascii?Q?EGIhDs2cwq/H8SaEp/pQK5gM2H53U4guJFoQtEUtLAQMl4oHbEJrUFmhMj7q?=
 =?us-ascii?Q?ctHHKFxde3k1uz7eTfxJwf0qx/uXjbGHPfdHHb5Gt1gpjBrIJ983ue3ItKb3?=
 =?us-ascii?Q?8GJC6E9UoZK+3JA//EZ/OyL9Mzfvju1FanyGurMSeZpPGXzmstJltVyLpliR?=
 =?us-ascii?Q?Rbbt6Jod3CCWKews1LZLxSWgtwfma5ROip/EGW0exFoaScwoFI2A6iVkp40f?=
 =?us-ascii?Q?hqAnzK4tnHwXNSijA0ddZgpsb4Btd7A7TkXr97pR0BJa0MlvYFZ3QEhN/vh5?=
 =?us-ascii?Q?LJmNLtHQcu0BkR3dPMjWLSjh0rkWgXEtBjKXhzzS4zJ/5ZK6GCUD4kNcbl69?=
 =?us-ascii?Q?wEV+j0B9tvCcs1MvIo33uslLu36cObjX+WTIcLBqEzKegtIZ9gKk/nIZ4nVt?=
 =?us-ascii?Q?lYeM5QY6WOw2B5g4PdufkJdS7gK9GDafsHpZHHBOW7+elZBOgoDTlqZuu3tN?=
 =?us-ascii?Q?KhY1NplIbLhO2k49QrCaHfuidvZ0+RlcqseV9dboXfI/den6kMNCTyLo+9oz?=
 =?us-ascii?Q?hI/NrwywrWYAGPgfxANWiaA7xoY8oTGmJ0RCHPxxATi92JlYRIHq9WB3u3js?=
 =?us-ascii?Q?8gNDejw4GaBu7KIowkSM1N6zoTsDrJAfYnbU/TQrL/eTbrLK4pwQP0QJcYmS?=
 =?us-ascii?Q?Gf+BZDBUOvfdPmw+Zi5NjvTwybYeB7ft+WZIm5mvhkyy8yDI3tdVjK+ydWOH?=
 =?us-ascii?Q?/JrE/4AOIV3lT2BGYqXnouNeEeqlkyRSa+/JwT1xFx9cyq9fHRlEPx73u/Xy?=
 =?us-ascii?Q?g+mYswGKz7Ir3AJGkPCcLeS74oCvdg1R1P1YljjCGw96dHw7cupWSCibfkxB?=
 =?us-ascii?Q?cyMUrcYs1azDI/B9tgDOAdPbXWUtKkR6M4fOfYYEgPEyoEAxWP7Gz3Rbr+Kz?=
 =?us-ascii?Q?SwYVKyfk17BZEJbPDI6h5A8W33zzYpUa85GwoGL02Dl5+b4t6g4Yg74DUDSX?=
 =?us-ascii?Q?Zt3tKlaOAo81+EHdCLmlta0II7rHgg/R1Ai6izbIaQoC1ygN0/P09iHVB9eb?=
 =?us-ascii?Q?PKugM3BvLFcmOT5L4u8xXFw7XLRAiQLJANFGNaW0V3B77ThLUNr9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98c4b468-67a9-428e-2608-08df521f7acc
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:58:47.1791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fLXM6Uvxwk+ZSpsll07TV70m/C9Qo8AZ2UmeffSM8IUzj+PJr4ZbcOfSz6PQF28ZW4Gizsz25pVPbzb+HyTSrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6102

On Thu, Dec 03, 2026 at 10:36:45PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-01 19:01 -0500, Yury Norov wrote:
> > > This breaks cpuset.mems :
> > > 
> > > 2 node host - {0,1}
> > > 
> > > echo 0-3:1/4 > cpuset.mems 
> > > before: succeeds - result: {0}
> > > now: ERANGE
> > 
> > Here user explicitly refers non-existing nodes 2 and 3. So, as for the
> > patch #3, it's unclear, do we erroneously accept the invalid input? 
> >
> 
> You assume they're non-existing.  They're not presently hotplugged.
> 
> cpuset.mems can contain valid but empty nodes, and this is allowed.

Not sure I understand... Unplugging a node doesn't change nr_node_ids.
It is defined as last possible node ID plus 1.

Even if your topology has 4 possible nodes "0-1,4-5", the nr_node_ids
would be 6 in this example. (Notice, there's no real example of
non-dense node_possible_map.) That wouldn't change if you unplug
any node. In fact, nr_node_ids should be declared as ro_after_init to
highlight it.

> > Any example with explicit boundaries is vulnerable. The above 0-3:1/4
> > would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
> > will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
> > It already happens on master, and nobody complains. 
> > 
> > > echo 0-1:1/_ > cpuset.mems
> > > before: succeeds - result: {0}
> > > now: {0,1}
> > 
> > Did you mean 0-1:1/N? 
> > 
> > I'm one of those who invented that N notation, and I'm pretty
> > confident that "2 nodes and 0-1:1/N" simply means all node".
> >
> 
> Before the patch, cpuset.mems parsed range endpoints against
> MAX_NUMNODES, then checked which nodes the pattern actually selected.
> 
> After the patch, it rejects anything in [nr_node_ids, MAX_NUMNODES)
> before applying the pattern.
> 
> For example MAX_NUMNODES=1024 and nr_node_ids=2, 0-3:1/4 used to succeed
> and selected only {0}.  Now it fails with ERANGE because the endpoint on
> the range is 3.

This is another example: nr_node_ids=2, 0-3:1/4 and MAX_NUMNODES == 2 or 3. 
It would fail with ERANGE on master just as well, and this configuration
makes more sense than 1K MAX_NUMNODES.

From user perspective, MAX_NUMNODES is a random non-exported parameter.
It's unsafe to assume that it wold have any specific number on any
particular kernel. The only portable way to avoid ERANGE is checking
 /sys/devices/system/node/possible and /proc/<pid>/status:Mems_allowed

> Maybe we want that, maybe we don't.  We should be open about the change.
> 
> Another scan, this can also affect the tmpfs mpol= mount option.

mpol_parse_str() already requires every listed node to belong to
node_states[N_MEMORY]. It seems like both mpol=bind and relative are
first checked against N_MEMORY before doing mapping.

I'll check carefully on it.
 
> At the very least, please note this in the changelog and make it
> obvious. I will likely test this all a bit further.

Yes, I'll mention that, and update the documentation.

> > I asked AI to find an example of using N in the group part of nodelist
> > description, and it found nothing deployed. I asked to check all distros
> > and major apps that would immediately observe this switch to runtime
> > nr_node_ids, and it found nothing again.
> >
> 
> "clanker says this breaks nothing in distro code" is not good evidence
> because we don't know else is using these interfaces.
> 
> It's good data, but not itself an argument to go forcefully changing the
> ABI without discussion.
> 
> I'm otherwise ok with the overall direction of this, I just don't want
> to overlook these rough edges.

We've got our own judgment, clanker's opinion, then -next, then 2 month of
RCs, and almost a year on master before this change gets to major distros.
We can revert or fix any regression anytime during deployment cycle.
