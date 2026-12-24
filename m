Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113292;
	b=jqVyrek+DmikbntZFYufpGPfVemvqz7oz7adY2FtEyAbVBAqbVDt3otizDvrGfBWKugw
	 QdJX1DiiZDIzK5X9fXrYL9gR4T94zmntOnv/P5wtxpZ+ktNcIPPjeLGcAS09vgTiGmyBr
	 d9BjRq2t31eMUso7O2/alrOLqDPH+qyoKAGKhmgkmLptgY+jFxe8qmUbtsaP5m3k1DTCW
	 1+/x6N0rPINBQ4XqV3VwNoFFyLLcF+v0YP37WVOR2tVr7oACUU7Fdh5IDnVnXSj+ylhys
	 TSV52nMxq9vxPMkHgV8gx5+zX6VFup6ARDBRFbH8U1IIRXLZrEZ5goSEjstRONJ4yUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+ArsWZAbxjUTGSZaa0aGiOkoZcKynFGd0TG/qfPCU5M=;
	b=CV8N46bgFRdcgCBqeH7q70J5PFeFDOEewa9jmxazXho4/8SzQmii1019MCdDedXet7Tx
	 v4vU0Ao0eH4izzWjBv/Rbe8n+rioeIPSczQJRbYuD5mGBgFVMYElHB9I3e/smysgwV0ru
	 aO6H0Nn2lBlqNbyyS5oPk4DmfMtmf6kahAAsY1R4PWbGRavhpxprKGQLo08IT1Msaj1Bm
	 DDzARTShwYAsSGxscz3C5AtXPqQaSRv8rJC1yYnABp6d4xHvR+cFKD6IVps9xrR1yRMzO
	 lmWgKjUcWinZ5DNMCmS2tA/TToojJQNPzLCiCZYroEGVvMj1yDjeSKiOLG5uTH0ce0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=A4n4i1Fh;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=dJlqxliM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BDD606A31F
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 11:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=A4n4i1Fh;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=dJlqxliM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798113291; x=1829649291;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Nv/OTyqJx3/9KcwLhQNYstEclWgKfkpo132Vkcy4HAw=;
  b=A4n4i1Fhe4k5nYkxSMy04raTbZEA9O03E3S8FkAt2Peh/e5Mh0ilUQNY
   lhHEeNDbD0jNf/1kG7HvZZy+545STuMmnEc3teFz8OribIi2HgLUo2LWU
   edV4J4/KYrmGDangst6sOaGHzbuHan9FPhM/p22NFMmdm/LZvrOtxzW/g
   YGnK1cFG2WMH4iKzPB16IveCbuu0WNYP+p5su5OYzVSkZnILiI0leCeUo
   ZYqSOE7aRKbkjTaU//S3Mv59ImThd0h4A5P/UDyHScdYkltiysvGFV36i
   LF/lXfF9CIvwDnKnX7HnyEuF6m3cFHtsKUQQxRJOw9og805mKKf/J58/r
   Q==;
X-CSE-ConnectionGUID: dXgvBV/KRSWlY1kLUF+xXA==
X-CSE-MsgGUID: ey3kGKwdQWuacH7x9V2qcQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794844800"; 
   d="scan'208";a="165178159"
Received: from mail-eastus2azon11010009.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 24 Dec 2026 19:54:50 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=veHjrji2LaskWGsaOOgIntXOn/lBZWVxqckDNVRMydqyOLDs1hW8HWw94fGOucHwFERTMEx6BKpeHxfBuxduyh3mnrjHhEMmktEf4hsK89NSmOltSKlhUzS7ANrVSy+RDaCaL0Kcza9IhzIaUgTTmxTAELH2ZwvOE8v6LM2h1QTEdEfksCJt6RnQsXPkXdslbC4JTS66IKdANHzydLfP+asSOPJYsIlGZ+e90FTYhNhVVsM1HEdr/zIfQ1VzhpW5rVve+cxFZg5kR3k//lskGzJ4UG5gEeFz3D3NBen7DiUSsSmyMCSupzNdW5SO3BAWCuX57sf8ibbmawFa+uoUVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ArsWZAbxjUTGSZaa0aGiOkoZcKynFGd0TG/qfPCU5M=;
 b=Y6frSyG1hUaVluut7SsfN6/2jVqaKxZPFV2t1GVn3IPlw684CWeNCwCIqT56uqOo2Q6vLwtKJbL40D2xheRblXpizKjd8nTCNENlaUpWbXfQw4VJqh4aVqu+y1SBdfUrjPECdr2MXO1HTr5M+19ZNgdVohc76JkqdsbuLy8rkwMyTp2iJZe/Eq/v/vS7WT1yOiOtpzFrohwL2aF+cT/71DqTmMpLSmZF97W1SPRXH1gkhK9h0mfjqXGk53FAL4rPKjnfHZuNzRuMEezyC++VmQLHR62b1WG5i2xW390qcOxWk/Y1PtD1teJ/W1RrXkdVBSnkimfVnfjMGQ+r6wXXng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ArsWZAbxjUTGSZaa0aGiOkoZcKynFGd0TG/qfPCU5M=;
 b=dJlqxliMEnixcdToPNtH6BCMLcgUMA4KOsyfbLobuHMmaG/ietw9+F4FZDs8COmtB7OsCbXfzs3d49hUJzOMLIdU+C+On4RSOLxg6/oZUn1CRQ1Uw/BLIiGigcQTUYpGCfQoTAazpVCpzgaheKOZOCZQ+3GdmQBqtIhE60zc3Go=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by SA6PR04MB9350.namprd04.prod.outlook.com
 (2603:10b6:806:440::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 11:54:47 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 11:54:47 +0000
Date: Thu, 24 Dec 2026 20:54:40 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, 
	Christoph Hellwig <hch@lst.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Message-ID: <ay0F3_4SkUN-YL-5@shinmob>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
X-ClientProxiedBy: TYCP286CA0034.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::11) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|SA6PR04MB9350:EE_
X-MS-Office365-Filtering-Correlation-Id: bde445f3-16ea-4f0a-6efd-08df61b4b517
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|261223233116899003|11063799006|56012099006|22082099003|18002099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AzgC9UTtSMqOrv+bIRui1a17cq46okx4UjPPD1uSUlJ8tBxQ6MObZnMr68qj3cmXaNKzqNRl+4yFzsJhmRNVsXDGN8pLnksGRU+ivZK7TNNRPb6oNz6xsPwoTuEVh8LQEwmb4uKm0k0jUunhreEN96cTXo0LKEQBLip+AGhDRhuSziXk7B0cIleRvO0BdC/qUtfuja7QdY7tJzXeJUC6K3XhwaVLH1YBAuo+xb5iUm87Yb0wPIRgI+BPSaNm0u03VpxyumstbejsInylnXDsqOk2IwTJepvihWnDgCk9e5V4N7NmWVNp2+cnkAODlzYgIke8HuBJGcfHgHGKj1xw6j6QRWIVETMos5qZqzs+4d6b+d1u6/Kto+ZEeQfClPBLOROwIatzVLCOm7eCLxvcEhvqYKON4vZnZgmyaI7hoZ/h+WgbjxSOuCz2/0l70TJHso11aam7bQy9OCw+KLa4I8gO2GTCG7OzK7/rE22isJiV3M1woA2fVZ8yyGVWccJkgdRmpIUvb40t35TZiuYm87i1oL316Rl9MH4nK2lFOFhO/B6wpM0rpmBOsbhskDo/js1if5yAzFb3JE3WqJO9HXF5V9aFlswxZaQYNOc1rBp8WxFOE+5DHu4WSdNRw24etbRRcMgZ/nd2kJ3E9P++gBEf2BUfhj0kUy3O3z7jBvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(261223233116899003)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D3MfHVW5SRGc3eYAZ0wa2E8W5dOJxWGHHAiBdI+Id9Q8ODgjvp2yUSEjnNaw?=
 =?us-ascii?Q?K9UK4dF+WogmG6UA9tHt+c5ooB/UbOg2UsyZAnLE93AWf3mE2Z27jyYEFtA8?=
 =?us-ascii?Q?UvYN67rx5K4d5z2cjjRu7hGrSP57aJHJvX156Qeb+9ityCvdnah+jw9gZAF4?=
 =?us-ascii?Q?yX+mZSUO9ihmjXODOE5rUCKoiYJ+sbwCUkSSa1cJzoyUeeBFIoTA1vtIskyW?=
 =?us-ascii?Q?9ehK8YKMJbQbSy1YDS4tbbUx6zsNu5QadFAwZS76XYxRfjapTPfB9OwQzmM+?=
 =?us-ascii?Q?hHMN064oBP+f2iFLPYvwrXYFxZyHXlz8wCvbxYuZqUH5HZjKgVnqQmA0svcL?=
 =?us-ascii?Q?zuMD1u+XhduHRRYXnw6stS4h9OxgXCW46Ht9OJ/76VtuGGS9cMaZ6G22Jqkc?=
 =?us-ascii?Q?CLS9sRqgaIkRn6DEb/PAcQzWqa3Z7c7/0vK9EHZVzR3M/jHa6y1vp2Ay0DUO?=
 =?us-ascii?Q?kGPpH8TUmORkVZSPpkPtzjp49il0Z7czBJqr11uEk2QJmGnwkWTQADDbyhjv?=
 =?us-ascii?Q?JvzkFLv5vEsVXNPJ14exFs/8BW1invmnYf/OnfLLTfTgeT6z1CrWnaD0HJ/I?=
 =?us-ascii?Q?EY8vvWXmhPYPaH6FQDTjw+2usI+mrLW/ZO53zUh8+1zFAI3Z4lUVO+15PGYz?=
 =?us-ascii?Q?UgJdGlH+q5FQyio4ffmI1ZqfM3HgOBQ5R4OhGapFsE/NpQzuULUOoXBcGITe?=
 =?us-ascii?Q?WDaew9ZhiXTsFQqMx5gGpPbo7aDV+r5PGLInRa40vGtQcFBCQC2J75U6XG7g?=
 =?us-ascii?Q?ceuQ36L7VddbY+25xYvEjhkr8vnHN2gIz610J0kVOrfl6gp6z0WX0dpcmIIU?=
 =?us-ascii?Q?APc/zynQgFnfW1q65HLTNQ3B4UFKTtzm4alZVCjChuQvZHrCDE3R5+F0e2O7?=
 =?us-ascii?Q?ot3hUNvJEh8YdYh2iibJ8oHHFuCbsrbZKQm4QCC6Aix50xQyqHlKdkTcJRQZ?=
 =?us-ascii?Q?4D+zP5w5cqwioXpV9V70WB0I8VGVZQ6V8IWvrtJ++wt9Kgp5dRE18/PMlq7d?=
 =?us-ascii?Q?ISSis+o69axDaAsdVVJBsY1jB6pLbPqEsQSU4gNmmSaTjDn7DxOFM7VUVPd4?=
 =?us-ascii?Q?XsebP+QdHaz0NDf8iicNzD/c4oY68K/IE6PpQcKtHOcLYGg2qAwxN0ALZLT6?=
 =?us-ascii?Q?8kwllpa/JLBR74K5k6aa0aay9U3FvlnIqFNB4m5TDHNmmNjXWvb+m9lJpkE6?=
 =?us-ascii?Q?WNR8FToo40HkufXjdpImCSTs18w77Cqoouwr34V2gZHT5T1AFQcLMA1rXIWk?=
 =?us-ascii?Q?NHPlhK29fOLtRGYQcuMuF57ojQyKGAKFPJLKdELJ2mLwUItTpgVNy+FKgw3g?=
 =?us-ascii?Q?+UYBwP9MAoKfSAWQGHcMmU63isLAjfeqYKOM8eOGGtEicEtDje9YLkIqxkJd?=
 =?us-ascii?Q?h25F2Sq4AT1ME8t31stzsGjOCy2JBjQWmf0l/W5HhRFi4LaOgJNgmdrpX9s+?=
 =?us-ascii?Q?yAV1j7NHP+laj2VxwUG5XPLeenV5ePjVb+cWuAEktRD5J1acSK+6WhFWG31I?=
 =?us-ascii?Q?FlOCAlno5XKSu2iBHId818lZ5lrsgq7H9fiN6IsbQVtwyuI41S94jydQdRwO?=
 =?us-ascii?Q?ZZHHKwRFKNzoP9rV12+Gn8UH1kNohHKz83vYOeuCvGoPyEqNnn9LnC0xgoX1?=
 =?us-ascii?Q?CgjYvyYxyl/mkW88iwtMm8+Q2qgfxhP2UHLJ9iaM88qzkljbWyfl6F5v626R?=
 =?us-ascii?Q?1YbiWN5MEoZzDR2LqCFG6io1MDOkfdp6rdU5V40TXMmhWactG7nrBIMMPEcZ?=
 =?us-ascii?Q?5D03BzanuqYKkzpC8TE6Ar46EEtuhsc=3D?=
X-Exchange-RoutingPolicyChecked:
	Td+6bY/a0rDwjhmcnZiMcC6ebb+Y5moEp3OEG+6hL5P1GOiKdSXSc1ClMpUvFoik9Ar1lMlkrHW9rdbsjtciMQI+lMTxiCLkVVrl0HBeBq5Ols5S3SjsmU38jAEVZ+TGu0F4Uc73IlhhDOaX0PPAw9NNIj7/EC6AiUPR2Y0iop4Y9e7VSIeSXty/2lEZDTBGn0N0zLpcsHLIwMgBSnhMyl9pBo0FMIzElSdcQsRq16vrzwBYgiMwRO9Cs4ExrP3fkcUiIPp4SgPWitzH2UMbzfQOPnseEiwbMo2k+wC8ZTBlBb/6laruIXx/bz/b7M+3jnDV3E+ukFi7a3bFqd6Wdw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	NWY9mVhUzDxDP9P0IB20PuzNOV01vbL7iwi7JTbM7y7WwDv4l1Zk00Wt/dtsqkkyfUByTl8VNCljgCn3GH1+FSp2gCKSoe9oRTCvDPgqMVSq6Hut4miviOEhO+jhH6e2jionZrDRaw91U9PpqccTH80hsNvU///2FN9QmscxqZ0kFhsLjolkxC/wn4LyZts1bRZDvGE6exBwTtysUXN0jYe+LTNqdezfqk7R27G91mUrkngEaUTCEDEDNz3kZrmn+dd3iIO33VLOk0vzD+dh8efgC9P4WcC5CFxIwc2DzUvIJ9LjBjKsnx2eTUKpOjZuMFapVWFuxrlu9btxSOSNYI+DRHo3WOgS63ekJQIphI/K3Y7sf+/SPuyCYcjYNuGGxCuDH78aWvd4E1LAYFXDvnEayZtRbfHBenLsXsI3CEbKUWDFjSVa/Wjf0hkj3TCUwVm5JNyHPeV0QRlAV2Sj/W8dz7zlcFHnKZJY5Q2Y0/dln73CZ0gq/qOtlvdQUub1tZWAirCgZd6UtJA4QgMzCpo6G8WaExuBRv+YgAgsvNshwg75wkou4MESrOLoudcs6bbxS8HWMuVKGe1np33mMwI+kTiUmGnTjlVGniSk9COJmWOiTEFdXhd7p0PVMJUq
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bde445f3-16ea-4f0a-6efd-08df61b4b517
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:54:47.1158
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PkKumD2SKyNt1iSf/4QVYonQFyL8v2mGZrs677nK6CrV0C0RsemRBQCzFqtBZ3BwnvnDbkCCzJeqPdvm7wBmcBa3TR5w+KPkJmakeX4iy6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR04MB9350

On Dec 21, 2026 / 00:53, Chung-Wei Lan wrote:
> overlayfs leaves the i_blkbits of its inodes at 0.  A target that takes
> the block size of a file namespace from the inode reports an LBA data
> size of 0 for a file on overlayfs, and the host hides the namespace:
> 
>   nvme nvme0: invalid LBA data size 0, skipping namespace
> 
> Back a namespace with a file on overlayfs and check that the host shows
> it, with the size of the file and a logical block size of st_blksize,
> capped at 4k.  The kernel fix is "nvmet: use vfs_getattr_nosec() for the
> size and block size of file-ns".
> 
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Thanks for the patch. Overall, it looks good to me. I ran the test case
on v7.4 kernel with and without the kernel fix. And I confirmed that the
result was as expected: it failed without the fix, passed with the fix.

One nit comment is short options. For readability and robustness, I suggest
to use long options instead of short options, such as,

  mkdir -p   ->   mkdir --parent
  mount -t   ->   mount --types

This guide may make some lines too long, so no need to be strict too much.
Please see if it makes sense for the options in the test case.

