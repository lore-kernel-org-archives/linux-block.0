Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290111;
	b=bVZ0R48y0ItPbUAl07WQwPkcGY4B1QW1XCGhbVMN++noBdzNeAVH/FyDAkawwD9BIDi6
	 Xq5pcfZVPwjYbAX2YOVTAlvY44tMvyeGcKtfIzzdnaj1uvBPmEkfW48o9Hkbw4t1rjetB
	 BZwOmJt7bl03r8pMVHA3xWexu4ZwptaGKipWlO6gNnm4BwtUuXYBUwtCr1hc054voQKTd
	 q+umDC2lAn3e3A1IzwreT+ma0Cl9zVu44nIVNlkYOQomrz9H6Yc1cDZCCL9Qd7wFXs9wp
	 f0mof/EyehGttiWhjlTri1dIUpsc5p+j5qWdg8R7nQ/aP5WdN7xBpmQq7BpLygTqKbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290111;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=H3p0WcG9td44nX7ITL4uY55U5jPSP2iNKpK/gOdp8gU=;
	b=M8Ssp5cX/5zOV47j19NO8EOfI6mycdBmA1h3lQ0J+3IoJVBa24Q+60JkpTrSIB+V+iOn
	 pMcU7Ne6JfIXoubmQ+eX8qIFY0FNvCnHWarHNtp6hxYes6WbKGQEzjSLn21aLljn6AFXj
	 ZGnTKE8UsHNe40m/Rc1iWAF6DZaTw5ofrVtulJo0hAWG/cQZtQVRsAflJ+D+Tzga3+ZzL
	 dVu/5/jAlhq4oc/pmpPXBFZ0QRUk0isQDGvr+Vgc0RY2Cbnu0o+3C/7XwH7PYp7hyVqPH
	 aphmK8WJnEm4P5cAXlTd3F7m9GUv5BNYqWrBiu6zAmXAluyuxs90IRudP3XJZp3ObKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=pEaieRQf;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MolhSiUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38D8606A332;
	Thu,  3 Dec 2026 09:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38D8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=pEaieRQf;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=MolhSiUO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796290110; x=1827826110;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=NzUrXyp9ooFM/If4PKyrgQdu+1rHXbupq+3IkriBkgw=;
  b=pEaieRQfJZUHB7XBA5AmtWm1nGQ7t/IE/nCe6rOd6CTAI/OAFJAjFwcc
   ARmuXouunczIg9Ih4rT2xZrP6G5Ud4/IYPYcYpbDfOLDREI+6tsvp2f13
   tLAy+I1utg33wEMwOxMcBtewHq1OVjAJtxxYLV3O2mgkq98aHBPR4aUfA
   VJzmWci6oHcClSc/QYJq9MYxlxt3Oh7KZgdWj6wjQK4lEcuFtpKbJnFqB
   KSxBTBrkbe0TzPTK3mofgb7zipJg6whwvgGvCke44nlj/RAFDODMrTuAZ
   C2Lai5g0mook/EZ4va749g7DckJIpmOp/BM35ewOreyPGd1aYQDAB5WAG
   w==;
X-CSE-ConnectionGUID: FwSxoPfGTxKqImjKptzyxw==
X-CSE-MsgGUID: gyrThLK5QkO1JO9aohkFyQ==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="163374565"
Received: from mail-southcentralusazon11012046.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.46])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:28:29 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rz+X5HZobo8hJCZztH/9gBSR5H0Cj5YZaaULqX6yr6v5Shk/x634hBBbLdv+FTuJagpgG5bypLftYguq7LQ8Js0ck3RRqzcxzAU702h53fZmWTaKdAYGdiRWAMxKySsPy7XbYwtxPF93IC+i9IG2yORXWjfeDNnTrBTwjBq4h0I5L1tK+iTKHrG8ZP8m7K7/AzwuiRaSrYS4P9tn6FaYRxY4JJd4H5A7589rcu4WmzgWnSwnq3m8I4R5924XzY1YdVxRzsODik2IebZJcZNWrq9OptbCNLMLxY5M1Ej8YY3FXFa05Dcz2cllcJtbx/pZVv26vPmmUB3y5xPFOSZAlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H3p0WcG9td44nX7ITL4uY55U5jPSP2iNKpK/gOdp8gU=;
 b=swhRle8hRv1CHFGtwxZp8EDsgUog1A0Zq55AD1Ez/DkdslchXh7KL7PSwXHd9Is8R46D9qDYisP2DZeeOvuLBjncds8lRxlr96zeO0ZqE3X+JwVrwRYRHuvR5KJicJJQSOc2b8ZhFDNlXJQIFfYOK8e97+qD6vWP1eG8zwUxjraA3IZhPZHe169oPR/lSmVY1ADigUd78r11pm48K0EfuYg5qwIN9IGLntIo6xxrc45BHPyarUJzWdO1qvBRXdipRwZKn7QeKretoy3EohBnh0oNso5xHaL7wyEJVQQD4A3IIpppo3rWYirWbte0bLxg5W/B8ClfbzeCJ95xWZ9wtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H3p0WcG9td44nX7ITL4uY55U5jPSP2iNKpK/gOdp8gU=;
 b=MolhSiUOwpNtUkE9Kv8Dxisgm2A2z0xoHKWSrkVbI1VXJqgnW5WpifxoGXUGoSiadqGovcxAnShDUAYPvfBl05XYZOxR9nEzWWZjENGyRSes3hFMX7nFeetauVcVFN/YAmtxQKUCBKr+dIXvn96h6A2t1IfgzuzoC88hN3s05Cs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS6PR04MB9917.namprd04.prod.outlook.com (2603:10b6:8:368::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:28:28 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:28:28 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrace@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH v2 5/5] block: add ioprio to the bio based tracepoints
Date: Thu,  3 Dec 2026 10:27:48 +0100
Message-ID: <20261203092748.1960101-6-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS6PR04MB9917:EE_
X-MS-Office365-Filtering-Correlation-Id: 359deeea-0277-46dc-572b-08df511fc9c1
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261026140227099003|261026130827099003|261026121527099003|261026135527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	q2ugCfwsuVXpEbr0KFNgn3yksEZLErAz2NNyjYyIOrRjCyQXnZN79Tvsxk2VlQrdBZHCPbbQwPLAyFGulvBututKHFoKcikGL1fvsskBhdUNdhoMpfIC4L7jnZNaqr6sWOIea5LNCQWUdOcehmMO7puQKRs016t4p58Qv7wRZ//MhcQC95RBw2C4dVozTESBEzZRYSRGiYHT7OT6GqDNtrPvBp3k7s4VD2k8d44TFqvQHMY0aoM+Xz7c3jUC2UlO1qJHxmuKnoYZIjrecJz2CG8WR4sjOg+254Csg8ytHscDhArHkw2nGps61IE5uy/2GS1Vic7qbtfZnrG/euuw7WsBffL5n4hiX7cOC/xavefTVTnTe9Nfa1B4Hf4k5o1oIa8UvXRdhkf0zkFQsBocMqGPpEoLV7U1nwK8snj/REPDBb4v10Fftf/hSV7bURaoRzABQrt3+wUeSRLwohgk+OW9gWjIPDfvEc5c8VJMhQTkIOhtEbYyZYx/+6q/rJaZNqxPnS7cmXv8kAaDyqjUXjHoWMuRcK4t3mR4UcV+7HYSte7c9nMwOc9ikAIRJLPsvdqnHXiweTbrMz5n2Leux3E8lVQYlIXHHWJQV8qK9yyjY06PqihDf+lGjY5dDDVilRVZxVDgth2CgQMX+dz5YnMTzymBYBZF4+IzBb73mcg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026130827099003)(261026121527099003)(261026135527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kYF96PM5HGECnrPEf2ZtmAJrk83zo7lud5LhkaPxodHXAGgBICU7A3FoxXi6?=
 =?us-ascii?Q?OVmtNp2Q4VM60Np3yP/5G7U54/IQLiVAbo1tosXRo/NEMELmAM6qZBB4v1TX?=
 =?us-ascii?Q?dWyPSW6ZtBTBJOinTz+MA9QTBmCez91friugjOkiCY11BA5outRK5L4aCTGf?=
 =?us-ascii?Q?hOQRIGwliXaBjodQY1E0EFLc6fGrtjwP2pbpmlvR+z9YP+aSw8CWx8mPv4Nh?=
 =?us-ascii?Q?9r5Xpnjf9ebs1SE/nNYHudGp+Yhdvz0/8xbw8rApSbACrtuz5UjDB0KxoUHS?=
 =?us-ascii?Q?3s7z9Jr1p1w7myigVeQuMI/lpUU0auNtzXiQFL0ZHGDrZ2XmCl4Cs+04UDH2?=
 =?us-ascii?Q?GMlloJ/tpZs/+CDBJyJAxDQfmuEsgfcza2QjY7wBvQtXVYfJMhSFxKXLjIzD?=
 =?us-ascii?Q?NVDKryURh4YZGzXUk2wjhhzGQtrVZ7KNpXKLqQ5xVpiSfRW5hZxrwqY7TiMy?=
 =?us-ascii?Q?n9hBRUDF1m9XSCXSLiAo+Lu2VXofQcwUWSzNQWux7R5u5h2XzEFvtfQBTH3A?=
 =?us-ascii?Q?PcHr44peymX1WBrPInNYxpO211g/J1I4SUs2ndjqiqGIvonjVOSwm0QYQHUy?=
 =?us-ascii?Q?OWXolX5a3gpviYkTXvqDJ9Yw4jrEdd1LWcHXHgT7OdZ055GesR9v9j7MWLPT?=
 =?us-ascii?Q?kDT69ld07q2A39ywaQXma3TnWv+iMQGMOsbzXDOWSOdT8hXq+xMtad1/aZH6?=
 =?us-ascii?Q?fMhZO4+XRVao0BIK7fnDdYZp4b7zUhlZXZtYMyT9+20OjauNXS3K+hM5uE0f?=
 =?us-ascii?Q?UkdVbYd+k0Kt0XpPe4kmT8efZGSdNAwUcgASW7O/My7AS+4mGe9ukO7fltc/?=
 =?us-ascii?Q?HgFL52VidqAI0bGQNz/cPUJoauYA3Mxw6js3dG3xqv8XAhgudzuLRPbSH+UY?=
 =?us-ascii?Q?Qv7OaEngQJWjDg1PzVzVRh3aUnQIgs/3kuWfgTZuUPcZSl353z+c2jAd97Fd?=
 =?us-ascii?Q?17kLCjdQYnvIyOkq5HvSGZrg42eDKB2zzDFW+VP1fafAmOTDTW3SaGr8EObs?=
 =?us-ascii?Q?jknZ0laMCI9fB+GhYo8FkbMYegPKhTQTkyWWUlTYIuiQNFWkLii6ZRd6Vkou?=
 =?us-ascii?Q?CqKabb1P/Yomz3baOmjLg0YC6hdoj0XHJDH3sa+jHKk0OhuPVNw77JjDRhQS?=
 =?us-ascii?Q?z+VHwcMZMk3ot/P2+EJ99fMvrhYV3TEsIpPzxXqUxw+ubXMLbrDW2mY61wve?=
 =?us-ascii?Q?zErL50J9zuLiQ8HmSqGmQtZswsGOa6KctNNxzIaKmO9WbbRRPbPXR3aUbyqT?=
 =?us-ascii?Q?nrYc4y7KusFwKY+XLGAli7Q5YbT4INtEoYJbQuAd7vtF4Rau2h2H0z6c+Nuh?=
 =?us-ascii?Q?Sn0O/YtD/k1QRq0Ya1UEcu1uJYSwhZ6No9O9nxa41NtpDewiltRBAuC0GvnO?=
 =?us-ascii?Q?N68+oBluQ+HUrQGHl/Zh7c64WAzXCNoWr4KHLvoT4KTs1w0VsFRIjcNs+rX9?=
 =?us-ascii?Q?epu0pLJROEsqTzljBPIJu0VKrMHsGMFIZ0ciKInZ84ADD54Kn4sjuspRkuwa?=
 =?us-ascii?Q?04q1PcJ0dmnKt84i7p/dEAVDrcRC1Yks5xn0E8O5PbeaM5fzAVCpHV2EimIg?=
 =?us-ascii?Q?Wf5BuTXo6qdiYW9rg9sDxTV6Fs3eQ3WEM+BIwfF45nl2OH3fth/GYuIT3XdX?=
 =?us-ascii?Q?mBAwnC9d7jk90Erj3rR0SlriamHTyHMVjAbgECLJ950eszGnxb1XYLB2iXnJ?=
 =?us-ascii?Q?yXnkAz086A7hbHpWPKvWG1rTTddJz9rtcuw70So6uGcGLkaic7I1GQ8BG1P7?=
 =?us-ascii?Q?obhEw02oHGUKTzxO3bKRvROVXjSjkgf714QR7mmgblfwjpUxLET16XgjilML?=
X-MS-Exchange-AntiSpam-MessageData-1: hQZJG0ddGxA76mLT1jUv79iAEhWpxQFbYBo=
X-Exchange-RoutingPolicyChecked:
	I9EyQG2fCZu9Y7cJafriUzeA+J45eQE3JAapKObwpbvXPY1ZuK5kTtx+PcM7/dtE3X1y+yaV5VwJOXJbCARImAX/CAqCo2T0wrYzPcRpmCcQuWTS5fn1KoaN2f8u6bQpJW4mgKoZFOlbAXP3l0YAr3cFEojiunk4FnfVLTau5ogIewTJSmw6OrVUO0I7h7uWKhZKcBm/zyNv8HdlMGd4gIvrmrRVz+aD9ocRyBcV6islDfOhA7G5twDhWKB4e4x7PhvBHQRpEwE+nFPPV+skfNlf4deFpjOvjIfNG1IKAoBIZU8eC5tfmRhuc738DdkkNO5zkKRyuQ0AppBpQmLwiw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	8dnGxNo3gwCM5HeN1+IJrT8zMzDKF98I3d8egy7qlpEKiuzUd3VKc5+q6xY0sq0AqeytGESm8JXEKnxmvvj8j13doC4FBSOsa2Ey+6eg9MiBr1q8xNssi+kRLgFd8P615NZ2jrgGS7486yN3w8OShi1Kar1zG9s4IYrrjfyDWP8hdvu6plFZJPCtz19xEPtoF4PC0XHA09jqFyHjllF4/CiEE4DL+GvLVoyCseIKPAPPEWiTA3QsZhoROp8VcsqMNSyj/1eA5D01vI7R69AZJc2JmMbY1Ih9yw4PbgaXaWxNZjKEgS5yQfHh0Mn6QLh1qMkBVEwZPTCrZN0TeKGJZXKwCzrl5vILrY/ogAfD/PBqKvueeh/ednkC65tFtLuq+PGrqKL3cS4yNJxjFdFYqb6Z/m7AU/6RqJ+tIWnYZBxrlTrFM413AH18jSRHDa5XocwMbLKHIvOPmOQPSWAYAO5Drd+FVhWKLb9SWusSNHwHiuE4LgopAoHQOM37sa6COscrcw4mt6Lfo4WvLOtZob1etDh03Soj96WW+CvOlEEKj+QCaO60YprLzUrHs7VXmBkehVqq/9fWcZWYl3Aby3j3Kdg4VuEC29lbPC9l9KwOZ4u5fZT5MCEWvQ4tB2Ot
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 359deeea-0277-46dc-572b-08df511fc9c1
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:28:28.1470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FCHqMGVprQLxyaTGG9s0gtKCoOTbdRZz5gEa6LzfwZ/NR7q15F0EblnItru6n4BNDgZsOD4I8gYouKgh2HTdZFL4ynTcTyqel+0BMsLHd7U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR04MB9917

The request based block tracepoints already report the I/O priority
since commit aa6ff4eb7c10 ("block: Add ioprio to block_rq tracepoint").
Add it to block_bio_complete, the block_bio class (block_bio_backmerge,
block_bio_frontmerge, block_bio_queue and block_getrq), block_split,
block_bio_remap and block_rq_remap as well, so the I/O priority can be
followed through the whole block layer.

Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 include/trace/events/block.h | 50 +++++++++++++++++++++++++++++-------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/include/trace/events/block.h b/include/trace/events/block.h
index 9c97a16850b9..5828ed5df872 100644
--- a/include/trace/events/block.h
+++ b/include/trace/events/block.h
@@ -373,6 +373,7 @@ TRACE_EVENT(block_bio_complete,
 		__field( dev_t,		dev		)
 		__field( sector_t,	sector		)
 		__field( unsigned,	nr_sector	)
+		__field( unsigned short, ioprio			)
 		__field( int,		error		)
 		__array( char,		rwbs,	RWBS_LEN)
 	),
@@ -381,14 +382,20 @@ TRACE_EVENT(block_bio_complete,
 		__entry->dev		= bio_dev(bio);
 		__entry->sector		= bio->bi_iter.bi_sector;
 		__entry->nr_sector	= bio_sectors(bio);
+		__entry->ioprio		= bio->bi_ioprio;
 		__entry->error		= blk_status_to_errno(bio->bi_status);
 		blk_fill_rwbs(__entry->rwbs, bio->bi_opf);
 	),
 
-	TP_printk("%d,%d %s %llu + %u [%d]",
+	TP_printk("%d,%d %s %llu + %u %s,%u,%u [%d]",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->rwbs,
 		  (unsigned long long)__entry->sector,
-		  __entry->nr_sector, __entry->error)
+		  __entry->nr_sector,
+		  __print_symbolic(IOPRIO_PRIO_CLASS(__entry->ioprio),
+				   IOPRIO_CLASS_STRINGS),
+		  IOPRIO_PRIO_HINT(__entry->ioprio),
+		  IOPRIO_PRIO_LEVEL(__entry->ioprio),
+		  __entry->error)
 );
 
 DECLARE_EVENT_CLASS(block_bio,
@@ -401,6 +408,7 @@ DECLARE_EVENT_CLASS(block_bio,
 		__field( dev_t,		dev			)
 		__field( sector_t,	sector			)
 		__field( unsigned int,	nr_sector		)
+		__field( unsigned short, ioprio			)
 		__array( char,		rwbs,	RWBS_LEN	)
 		__array( char,		comm,	TASK_COMM_LEN	)
 	),
@@ -409,14 +417,20 @@ DECLARE_EVENT_CLASS(block_bio,
 		__entry->dev		= bio_dev(bio);
 		__entry->sector		= bio->bi_iter.bi_sector;
 		__entry->nr_sector	= bio_sectors(bio);
+		__entry->ioprio		= bio->bi_ioprio;
 		blk_fill_rwbs(__entry->rwbs, bio->bi_opf);
 		memcpy(__entry->comm, current->comm, TASK_COMM_LEN);
 	),
 
-	TP_printk("%d,%d %s %llu + %u [%s]",
+	TP_printk("%d,%d %s %llu + %u %s,%u,%u [%s]",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->rwbs,
 		  (unsigned long long)__entry->sector,
-		  __entry->nr_sector, __entry->comm)
+		  __entry->nr_sector,
+		  __print_symbolic(IOPRIO_PRIO_CLASS(__entry->ioprio),
+				   IOPRIO_CLASS_STRINGS),
+		  IOPRIO_PRIO_HINT(__entry->ioprio),
+		  IOPRIO_PRIO_LEVEL(__entry->ioprio),
+		  __entry->comm)
 );
 
 /**
@@ -554,6 +568,7 @@ TRACE_EVENT(block_split,
 		__field( dev_t,		dev				)
 		__field( sector_t,	sector				)
 		__field( sector_t,	new_sector			)
+		__field( unsigned short, ioprio				)
 		__array( char,		rwbs,		RWBS_LEN	)
 		__array( char,		comm,		TASK_COMM_LEN	)
 	),
@@ -562,14 +577,19 @@ TRACE_EVENT(block_split,
 		__entry->dev		= bio_dev(bio);
 		__entry->sector		= bio->bi_iter.bi_sector;
 		__entry->new_sector	= new_sector;
+		__entry->ioprio		= bio->bi_ioprio;
 		blk_fill_rwbs(__entry->rwbs, bio->bi_opf);
 		memcpy(__entry->comm, current->comm, TASK_COMM_LEN);
 	),
 
-	TP_printk("%d,%d %s %llu / %llu [%s]",
+	TP_printk("%d,%d %s %llu / %llu %s,%u,%u [%s]",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->rwbs,
 		  (unsigned long long)__entry->sector,
 		  (unsigned long long)__entry->new_sector,
+		  __print_symbolic(IOPRIO_PRIO_CLASS(__entry->ioprio),
+				   IOPRIO_CLASS_STRINGS),
+		  IOPRIO_PRIO_HINT(__entry->ioprio),
+		  IOPRIO_PRIO_LEVEL(__entry->ioprio),
 		  __entry->comm)
 );
 
@@ -594,6 +614,7 @@ TRACE_EVENT(block_bio_remap,
 		__field( unsigned int,	nr_sector	)
 		__field( dev_t,		old_dev		)
 		__field( sector_t,	old_sector	)
+		__field( unsigned short, ioprio		)
 		__array( char,		rwbs,	RWBS_LEN)
 	),
 
@@ -603,15 +624,20 @@ TRACE_EVENT(block_bio_remap,
 		__entry->nr_sector	= bio_sectors(bio);
 		__entry->old_dev	= dev;
 		__entry->old_sector	= from;
+		__entry->ioprio		= bio->bi_ioprio;
 		blk_fill_rwbs(__entry->rwbs, bio->bi_opf);
 	),
 
-	TP_printk("%d,%d %s %llu + %u <- (%d,%d) %llu",
+	TP_printk("%d,%d %s %llu + %u <- (%d,%d) %llu %s,%u,%u",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->rwbs,
 		  (unsigned long long)__entry->sector,
 		  __entry->nr_sector,
 		  MAJOR(__entry->old_dev), MINOR(__entry->old_dev),
-		  (unsigned long long)__entry->old_sector)
+		  (unsigned long long)__entry->old_sector,
+		  __print_symbolic(IOPRIO_PRIO_CLASS(__entry->ioprio),
+				   IOPRIO_CLASS_STRINGS),
+		  IOPRIO_PRIO_HINT(__entry->ioprio),
+		  IOPRIO_PRIO_LEVEL(__entry->ioprio))
 );
 
 /**
@@ -637,6 +663,7 @@ TRACE_EVENT(block_rq_remap,
 		__field( dev_t,		old_dev		)
 		__field( sector_t,	old_sector	)
 		__field( unsigned int,	nr_bios		)
+		__field( unsigned short, ioprio		)
 		__array( char,		rwbs,	RWBS_LEN)
 	),
 
@@ -647,15 +674,20 @@ TRACE_EVENT(block_rq_remap,
 		__entry->old_dev	= dev;
 		__entry->old_sector	= from;
 		__entry->nr_bios	= blk_rq_count_bios(rq);
+		__entry->ioprio		= req_get_ioprio(rq);
 		blk_fill_rwbs(__entry->rwbs, rq->cmd_flags);
 	),
 
-	TP_printk("%d,%d %s %llu + %u <- (%d,%d) %llu %u",
+	TP_printk("%d,%d %s %llu + %u <- (%d,%d) %llu %u %s,%u,%u",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->rwbs,
 		  (unsigned long long)__entry->sector,
 		  __entry->nr_sector,
 		  MAJOR(__entry->old_dev), MINOR(__entry->old_dev),
-		  (unsigned long long)__entry->old_sector, __entry->nr_bios)
+		  (unsigned long long)__entry->old_sector, __entry->nr_bios,
+		  __print_symbolic(IOPRIO_PRIO_CLASS(__entry->ioprio),
+				   IOPRIO_CLASS_STRINGS),
+		  IOPRIO_PRIO_HINT(__entry->ioprio),
+		  IOPRIO_PRIO_LEVEL(__entry->ioprio))
 );
 
 /**
-- 
2.56.1

