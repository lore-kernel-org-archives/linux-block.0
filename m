Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159143;
	b=zQb1/LrOjuDv2lEqX9UZspwpKPZL2RlReaKZ2kEsVV5iDGTnUXGryOdEpKmMvOmaB7xA
	 s0tJOumdg2F7cvZxiGXp05luqu7Ewle2Vjzvx5DkFSXr/IAQPoFBoSZYPhW4APhg6l/2T
	 4oMN95D+euGudqpkfrP0SaPlx8yMZpBqXdu5MEswr358jUrkeEKZ7F6xQeeTEJiPAGjqE
	 IGJiDmVFBPlh3OBjKApzClTwRsVeU4XRGaHnShjIp8cQGy2Q7o/T/y53qPzCfhadcPdB3
	 6Bm7080zcGYhlHYuIzDSXh59JolZzRVaUpJ8cvhpr6AqVV2aeKRD703sm1Op7Q018tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159143;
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
	bh=kGpZY2maRYS11O4uFzHZftWGTuM3LiiNrK/xS8QdR4U=;
	b=Egop/Zwc0zTUsQ6A2lXwzdfNYLWoSXg/Lpdvz5s+dwV7C4YJ68uAlvptSUL9vJP5TaZa
	 CuthI1wM3KLxtVVSkFHPRvdQdhBMAnWJdT7AAdhtziHRLTn/oosH+5ygTNd76A5r5oK0s
	 Cb77TfkjXcw2Lo+Fi4v+tjYcL8FkEdQysA1JJ8bw//aAfOTz31dxowsR/2PwMU2Y/VXTn
	 1uOvY6HwWkcjAWeGxRq+k/FCZKn/J0LcWveNWqfBB2HxVG63wM2ZLJAy6OYTeLKxk+W/6
	 Q3YPbpKi5qoPxc33YVG3OQc13AL6BZgKhsJ31ol9LWN4T8wrNFjiWiHCE0lQQYjxHrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Qc/38Icv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.40
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013040.outbound.protection.outlook.com [40.107.201.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D067606A31A;
	Tue,  1 Dec 2026 21:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D067606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qc/38Icv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkuBV9g5VRenN2II40gh2oNo2LZhSbk9bxLrQ9u28LBe5b42hzc8aW+IQmEEje8T2S/Jh9HgnbzAWNtub0UVSdWH4cmrSTTGSBCSGf02Po5+OpjzcpjvXeIVjLYWX+aahQgfobOhgGeEyaG7VGwhWA2w7IkidH09JL8jDNcLLZdxG9FGlbReNM2bINDZS18fv0VcBCFj0Fy6SRnXf/ry+0tdTdJNCnHWE+vWwmAE6tLT0qzTbRV3eK7fOc8vVj5ZWZsU/rIWmO4e5uIvGmVTF1BvOn7cW7fnM8Tli8Wd4PKe9d3kspl4pHyrYQ7cn6GcqPLGZUktL741toREfqTlfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGpZY2maRYS11O4uFzHZftWGTuM3LiiNrK/xS8QdR4U=;
 b=RYUiTANavOHElerg27hOa4JWBCJrioz9umSUsOTr+9IMkkVFojqM1FrQ5IoVBkyN2afEKXcvh/bL01osP4I/Xr/GF5K4pBde4/X3//D3vJHOnBAeT9h6hnfyQWFELcuEQsTvGVNjPjvI3MclwZxnlQKpOStA9rLbyprHZnrYGQpJqBBFskmDh/fJ9gflAkMR7yO+K5j9RYxMR/ge9WCB8hOXP13Xc/rhzYdl+LLxuxG79DNUscs3MCC+4zYmuYlMSKCoQfgY3NhYFvLVuCwNOq5y+lQfLbE+536VMzmIA9ymf/Z/yH3ZVJAYwJ4QFBHZxwRU/C/XN1R/TTBQe2BjiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGpZY2maRYS11O4uFzHZftWGTuM3LiiNrK/xS8QdR4U=;
 b=Qc/38IcvFaek7uuFk5VZ9phgd9usvP6Ldazh8G7MALZoPpvrsyatdh8RkbWpjHfz/BNxWJmjPVNJIVoZSp11SIgFH5HhwWmaN5wBcocEAULaDFk7ubPo9pSirRae6xT+oL6ofYZuTSRo1gaj3PcV+S3tWPLWz6y3eTIfQJjX7LmnHR4j7gkxSR2uOhfsvsAk2WWBJZ3N52zHTu5nm3LHzjtpju1aTrd46V3hVQg1EBlcrBZyDwcS2RC29QQzI4vTpeTZtP5KnMrdv2d9N3nc3PQRhSxA3kJAn6D+BGnLPMl9weolBklwZLfP86GhE5lQ0jubwHfcZJSx6rdZvnx19Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS5PPFA33D606F8.namprd12.prod.outlook.com (2603:10b6:f:fc00::65b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Tue, 1 Dec 2026
 21:05:15 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:05:15 +0000
Date: Tue, 1 Dec 2026 16:05:12 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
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
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 04/11] mm/mempolicy: preserve full-width userspace
 nodemasks
Message-ID: <aw82iHAqF-0Ys0Gu@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-5-ynorov@nvidia.com>
 <9492e5f2-13d2-4392-8d28-8bcf4fd4a411@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9492e5f2-13d2-4392-8d28-8bcf4fd4a411@kernel.org>
X-ClientProxiedBy: BYAPR02CA0037.namprd02.prod.outlook.com
 (2603:10b6:a03:54::38) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS5PPFA33D606F8:EE_
X-MS-Office365-Filtering-Correlation-Id: f21abf09-3fbc-4298-c8e2-08df4feecbb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|10070799003|376014|22082099003|20046099003|18002099003|261028144727099003|56012099006|10067099003|261022105027099003|11063799006|261021121427099003|4143699003|261026140227099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	AyynaEN+oFKUmTmY6ppfzZddMp8VhyrUAdzp8mA0OiFdJpOBEW9bkDc2dovIVnJ5qa02O0229I/EIqk3pp/RSv1zBNOCLlNzc5vtY6uqbgwsJwiZ++2rUN1YOfX5aVqVzrDQWRY+fsbxvRp9/UUpBoOu5f4hoR/cxXOyp+4nabVXup99pAakdbhezGNPGiacFPkqvQ/Rb0xv5E2goD8mn0X6/u5Fv/zUHsF580rdXtNx6ZlSrdGv2Vogq85X2TVK2hfeWzv4NmSZsd1fsG+7YJ8XYDaGRyq4smY5d2fKWz6yf2wnc7hESrTHMbG4uZjv7ZV8IrwFPE1ntzD/fUe7HxKMdu+5/AzadcYRs30yZ9vEvrQ4SJorvzxA9zcdBttM1Pq0qGvzDG+am7ZgvDvxTXdOMAPN5HDnYrDLymalXV1yzfSIX3nZLG9Vj/Jd3sNx+TOJkpTEr99BQbSFsSJTDlJQuAS/Lme5THsIgDuR8lYqlo41/lCY3/OyPEaZ7GfJjxkFU37PRlNe88BTpQRwJYL0nv9NDyyTgZYlcFFCfhfz6vqiYGg2DEtbos6IvJGXRlgs8NNoF9wNrL7LW8CikGH/93M8WK2QASNAaSnQyigNcuXbjBFtxf4P76ZXvdSwhwjIgqcSzq0Ru96rzaelGveWdQENTKsD8AfX4H96qFY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(10070799003)(376014)(22082099003)(20046099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261022105027099003)(11063799006)(261021121427099003)(4143699003)(261026140227099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1fKx/bys+TcD64ONT+tfRpR5OcbmfdzMFyl4DKfa0zifFgPQIlMiy4T2r47i?=
 =?us-ascii?Q?dbOEJDgW8kzJU3P9Naxf2Rf4l0Cl/+vncIn2ZdSIRzBCi5itOQmciIfEdzQ4?=
 =?us-ascii?Q?Q7ahSh2YnTLjJpguJzvTUbKKVpn3bEWfvfsfzzTdBU47HqCg9K1pSroWOIQ1?=
 =?us-ascii?Q?W8ongDJFCUWL7j+yz1kvUcEER7ukUpsVOeG3xNZlMBR8s9ZdaCZKnCOaZdR2?=
 =?us-ascii?Q?GWHCVjQ4u+1Y6RgELNOuopJ2vN/5REcxDki9q1TgTZKG1bTnmjwpusu4QS53?=
 =?us-ascii?Q?vq544UVz3NHwqPIvfDFa/BQRTNhBC8xR/tvunkCFqv86m+HY6k0vY9wts89h?=
 =?us-ascii?Q?lsxLlR9YJ+z6WI6/lp2jx39JT6Ag2YEII/qZlEhOpYg4e86SUkrvYo+nl+jC?=
 =?us-ascii?Q?/KYL/K/onGg/GPa2LDvktRC9ZTsRTlzD9PTgYVy9bgzaAVyw/iVBZmHW52oq?=
 =?us-ascii?Q?2UDfVtc78wFiMbNVn5F6wRXecclmVDT3NMUrdgR9Pp/FULseb8DXQkm+OLlb?=
 =?us-ascii?Q?hw3eZWgMcuMQME5SAxsGl7TnSeDv+5Ntq6Tf/nzTQbTLpmtsJ7u7OzLT8sei?=
 =?us-ascii?Q?Qpbn6OewGwP42hFKIqkHCrai9J1n2YbhWx7kU+eC+XoWrpqoMWH5juk0gtzT?=
 =?us-ascii?Q?YErxPskHC73F2tzP3F6MlCYFFK7fppx2rYnAe1w5S1rXzhOy5NHrNgNdnowR?=
 =?us-ascii?Q?7pfIN0GmIfkXj9WGM319nLsCgvznM7bay5UgrflQqCrdHYvMX7SOjqLOKPp8?=
 =?us-ascii?Q?8czm7swGnee80I8nULM/Fqtf13H+2EedTZWH6HBgUjYuGDhNv7dZE0xBybOx?=
 =?us-ascii?Q?3kF4J/oeScesATBF36A7yNd61dHCxJlYezgvKCRF/4cVKPHfGCTasWGnF5GS?=
 =?us-ascii?Q?U1jyghZlFdFmi1VU56scteXV9Vt3pvg9+AO8Fvto7aijwUmL8JGyVTmfWBUD?=
 =?us-ascii?Q?FZ3Gnyv0NM/RrTXd7mGIMTWT8jDY+CDZVvagB8tCMnMS4t3iXFY/mtcvCjc1?=
 =?us-ascii?Q?DvU6ozn9WuVjD9/Oks/MDif4IUCVnqnJ9P3tIw0k+WMpV2sPCC4cqJtQFD0C?=
 =?us-ascii?Q?720EEqzEUsdi+68RgT4TEQEYhiqwkF88AWVeMEszilcjqF5Tubr1CH0rsq4m?=
 =?us-ascii?Q?/7tSAY+Pov6gX+kdiMdUEOJRIvtllj23okgAdlEFQr7IWkz6kOQUtRlBAzxn?=
 =?us-ascii?Q?G9h4k8Qf55Ak9wHf2pKKWzcPXg18DGXr+Phqd9FJ7d2iezN/DdJ6ekkDq83B?=
 =?us-ascii?Q?I41sZS0sfkbLC/0dCJAN8+Y6Ok3tSk2hTKpIjxd7V0wvVatd3sGwVlsjmadL?=
 =?us-ascii?Q?x9gjmvbrpt64dg36tzp+tsfLf7jzMk6FWRXIKEpUMoFpxR+lRT5aunYVd7w6?=
 =?us-ascii?Q?LOXi+mOubjt7vWfCNYyeSnP8XIvQ90hhyAMMvV7cWQy7OaJ/cWFWhgOG35PH?=
 =?us-ascii?Q?Bu6nA9beIsoRPUEX3nIXV4TkHldlSz1LWH8bxSCDGH61GjQsObFoN6oGrQxD?=
 =?us-ascii?Q?maLwb4/eRESIFeyNjC+ABoqxFxR5bhiIlaKm9SMoHq/aM938o+83ccWBIngp?=
 =?us-ascii?Q?TnouLHmGDzGV2BXKggAEQ3wu1SJLFMFcsNhg+0o16JO5P+lKc6TBjgaapQqx?=
 =?us-ascii?Q?18JCtsUrFruQLpJwsIN2gL0TUVziH5PxQ/3Dq8Geth5cidD/yly+tACkK1tM?=
 =?us-ascii?Q?dqLnkiOzglH3pHbFU6hAmYKsgZPq9AGaDJitn+NivmUGCoUJR/RNfVtAm+sl?=
 =?us-ascii?Q?XgnyCBJW6TnupOpf0Dh4iUA2NL1iOEMaTp89AiaFfAKBsE+l4wjt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f21abf09-3fbc-4298-c8e2-08df4feecbb6
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:05:15.1496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j4/VS87CJlnd3PMcpRZ7XEI+9AFJQPesdVw2jIXxgQgWISAAPmNHnSgJA41n4TTZmd6rA0dIKWJwHr+ltHbNGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFA33D606F8

On Tue, Dec 01, 2026 at 11:10:42AM +0100, David Hildenbrand (Arm) wrote:
> On 11/28/26 00:01, Yury Norov wrote:
> > This series switches nodemask API to runtime nr_node_ids.
> > 
> > Userspace mempolicy masks can contain static node IDs or relative
> > indices above nr_node_ids. They must retain their full MAX_NUMNODES
> > width when the nodemask helpers switch to runtime bounds.
> > 
> > For example, with MAX_NUMNODES=1024, nr_node_ids=2 and allowed
> > memory nodes {0,1},
> > 
> >        set_mempolicy(MPOL_BIND | MPOL_F_RELATIVE_NODES, ...)
> > 
> > can specify a mask containing only bit 3. This is a relative
> > index: folding it modulo the two allowed nodes maps it to node 1.
> > 
> > A runtime-bounded emptiness check would reject this valid mask,
> > and a runtime-bounded fold would discard its only set bit.
> > 
> > Use underscored nodemask API with an explicit MAX_NUMNODES bound where
> > needed.
> > 
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> > ---
> >  mm/mempolicy.c | 29 +++++++++++++++++++----------
> >  1 file changed, 19 insertions(+), 10 deletions(-)
> > 
> > diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> > index 67e258c62527..ed8b20b27753 100644
> > --- a/mm/mempolicy.c
> > +++ b/mm/mempolicy.c
> > @@ -396,7 +396,10 @@ static void mpol_relative_nodemask(nodemask_t *ret, const nodemask_t *orig,
> >  				   const nodemask_t *rel)
> >  {
> >  	nodemask_t tmp;
> > -	nodes_fold(tmp, *orig, nodes_weight(*rel));
> > +
> > +	/* Relative indices can exceed the runtime node ID limit. */
> > +	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);
> 
> This is a bit shaky. It means that we can silently introduce new issues by using
> the "obvious" helper.
 
That's why the comment is there. Using double-underscored alternative
for some helper is never obvious IMO.
 
> Maybe we should just have a set of helpers for these cases
> 
> 	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);
> 	__nodes_empty(nodes, MAX_NUMNODES
> 	__nodes_clear(nodes, MAX_NUMNODES)
> 	...
> 
> that embed in their name what they should be used for (I assume, whenever we are
> interacting with user-space)?

There's 6 direct users of the underscored API in the kernel, all in
mm/mempolicy.c. Let's maybe introduce something like

        mm_usernodes_fold()

in mempolicy.h? If there's more users, we can always move the helpers
to the system-wide header. LMK what do you think?
