Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330568;
	b=hVUBTdK7JcHdfTO7PvzOJz77Pft4Y/qsbNp+01ny7K85MU7OEhoe4/9EWeez67KEJPF5
	 /uZriCYevNGKSsx20AyD8u094dTfRHAKBoPowILEffM0qAaVSjDVqwZGuPbws+vbm8GS1
	 Tf9Mpxu6gGy8GUnERD2GzhfnrXpXbI/KfaU12NQJQEkXZRGJ4kmqrvNP4pB3Wpv7VT9uV
	 JvnHUfBH+/68CWPNc+kiw/9nICYz/Cwl4SOFAYXXajZNSRlLSHTVGC4FyQxHsVUBte1PF
	 daK+2IMZVMtQjVJyeVfaMbTTimvRLsxO6IKXC6IYifQObbpp9Btas+6qO5WYSbt62HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330568;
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
	bh=zzLyrAum/X7btjhgfD46HIaGGxjJjWH6rANyiG7bPfY=;
	b=XgmbNwfGBIoRaDsLUiMjwXZXV5uYsfbYkDSzM6OvkGbRQMhEvyBsVvBNOaJhssXKQfMP
	 fxGNE0ZWZVKuMslEBiMKojYyqIu2MmZuVMSyhRxGt6uhpjqBC8Y4RplmWJqijhLul15B8
	 DTvht6KdbbvY7hRZYmfqPGcxZfcqv7IA7pVYEw4Iv+JanZn9uN4nOzSJ8T2uPuMmwNZ5g
	 YesaOIOx5kNEMTqjJNnw7ovKIuvCNsjYHIc+1D7yW7asg7GBlEodZ1TAfvjHjdVDfl8zY
	 yiYLY6FQNzXQ7ywIyVuAdEBM0prYR4RYIKeP9HwbhbMjzRGfKsRwKDQFXQDuahNOmcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kqcnRMJk;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eKsJq3nl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34326606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kqcnRMJk;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eKsJq3nl
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797330568; x=1828866568;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=y8VR+rrgxol57cD2wb/ioXSCR1dgns12CjNIABT0GX0=;
  b=kqcnRMJkrn+YCbrORYmpBOxwcNgIMwOyRFQNQZY/JnbGz7I/B16RbtwV
   BXYUXCWMBb5Ucj0wPGx29rg/Jsz5qcXh3eCpzvzu4UNpTJo3rveeB206s
   NcsBhWpmugtm10nkdSGwiDfVdYf+oHiGaxhCxc0lSrwMTYMJcps8LBzgD
   2N6PBbjBZXmhnn2DMx7wrncyxAXuD7AudQX/4sGUdT5ck5KG4YKKYByNa
   ajLVkfqmX0umhbY5dU8iXA8yuvW02/klX8YQ3+pGGaB3Bm7ZD6GDAkiaX
   ygTwXZEDfMQoVdUIasPAc8R5NoHIKssDRHVv4US/a0et4m7X/NWiyBiR3
   A==;
X-CSE-ConnectionGUID: jfquqxo9QAyVMix5BGJzPw==
X-CSE-MsgGUID: xL8tYZbjQ2aVO0AkfMBS2w==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="163366461"
Received: from mail-westus3azon11012061.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.61])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:29:28 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QYLqVdGiVRl92neJyVyZ7z0iUdvngSqpMOCUTwnD4R0clRdKz3+CxRbB7bi8bJVQSH4M805p8LGshG6G5lLJCdR/RDHyxqRwFUC3lk9tym0uWKguuqQvy3MVCde6zhPoeDG6zHF+xzDq01tbALpA3MMlel8m5fn7iZ6nDrsMQxuCGQkzqj7WJFImQXIx9EVmS92G1PN/ZcNOqIDrxs9k7oIWWZdvBF6FeQHegAxzGkivKzW5nt0SXw4joGLUgPc3oVS53+a2CiSGAA0bl1ZWXMLQdOoyYir1NlJVR2LTKMSSnn4phsuX48a55MWqLekYGFPz13iqhCtUAWadpqTioQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zzLyrAum/X7btjhgfD46HIaGGxjJjWH6rANyiG7bPfY=;
 b=UYAgsmWasS91uBaNEuQdTXxmo/vE+BbYKgsYUcSsm73L8H63ZC6SeKggYlPrhciWdc37rQdFEDThayVLSWBIaHvTZuNTxemq4TdzPY7JYvoVlaT6Xso34NnMAJT+lYVcuvSB2fGFPAypbtOqgLn/zD31OfUS9gICEhQ6/urKepn1m9TvBKXnj/EhIMOpH9Z2ydMua13q8lDdiHcqndufmpRxKaDDaCw+LO0rkcmmLH7gWenZXnPqUedOJbr1rpQIwVdtVcSythd3j4VfiiTAqiKm2ZLAl/VrfRNkx3bQqPN1AIAXzXOUViKtfL7HJs5NRrXa5VhuOoHAFPUhhNKz/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zzLyrAum/X7btjhgfD46HIaGGxjJjWH6rANyiG7bPfY=;
 b=eKsJq3nlaWLhBAVakyQGEMmO/8R0ydk57ccyNTrQTpzkkLtvLR6uzRhYNTHcASldoxMufrW/CpMhPy10sHpaB1jnsirHQQ3ZzgtDgyHs2oW8CH5zlhN9sc7IzLYbv8CXHmNr8rrESD5ZA/43WFs9tNcfOlEglxgqvd8PE1ekxXE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH8PR04MB8711.namprd04.prod.outlook.com
 (2603:10b6:510:255::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 10:29:25 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:29:25 +0000
Date: Tue, 15 Dec 2026 19:29:18 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Damien Le Moal <dlemoal@kernel.org>, Chaitanya Kulkarni <chaitanyak@nvidia.com>, 
	Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH 4/5] blktrace: check ioprio output of ftrace blk tracer
Message-ID: <ayEVlmF0AOvXUkfB@shinmob>
References: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
 <20261124135016.153657-5-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124135016.153657-5-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY4P301CA0028.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::10) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PH8PR04MB8711:EE_
X-MS-Office365-Filtering-Correlation-Id: 748cbf87-c3ff-4dfa-e791-08df5a964a59
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|23010399003|366016|1800799024|4143699003|11063799006|261022105027099003|261022113327099003|261022075727099003|261009223027099003|261021121427099003|3023799007|22082099003|56012099006|261102123227099003|18002099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K1FPEzzxlvPlb3YgKpJsD7fIEhq8JM4zPTLjC2pRNJUlcyq7AKC4Ksz2RgbqOJC+LdeCeNyvNfNNd4AxYwO9Vps3xjXUnjUpczG8g6oFsQlElUD658jc+txVRf7oMGngSL8zhrxFWt3hH17vM/rBPsjis7h/igU6M+K/o6xxA9uAEQdYdV51AR92XPGLWUThTBdeeTw7CvjrnoNWpujX9E54hSP1OsBwJ2KI/GJj9vvZVKuHRAxg6+RLoFD0kRFWi+9WtHRStjbMCrHV54QtujMTsF7M3KSYUiPMboKQED8XMla3oMbOq3m5NrcqsKvbKT5BpqrVZ5Jvz21TuW/XaSlt+v286X17opOUIAYU+ht9q/LxzQXocSqlIT8V3I2MP8Ki9/gV5Z1+XUrSNUv5u+oD/m/F/kK7e6oVdjS96Z7pHj1Pth+zOt32E+rJ6iPTOMcPsCSHd2gFzZ4onLTm3T8lwRkcTdLS6guGoHOXfPvPqduzVRSwaYg4BMiTQc8I7jNrvbkt1/tpz4mxHo9YBwiiPW45ll+bM25QCl3ktygNh/INr9VfrdmyYoPg6blU68g0Sp55Nu3ZIR5jK1gxmIvdsV2Z6yG4tB/RZRRfcON6tSMfj/Kr3D9nNlZCbSbiUv+qfnLTC6f0NmGfwdjs3UzxaSPwvkAKVWGrNgqeysM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261022105027099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021121427099003)(3023799007)(22082099003)(56012099006)(261102123227099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sZskzQ+kvZk3ZV5Po7StlHLcS+K38KDUVfyg8LixoSrS3AW4DLN7zdpmRFaT?=
 =?us-ascii?Q?sy2Sns0ydQW+4j84PpuJg61n2Fwo01ixxgvsicDCz/95QwaLpAw2EZwPgVMc?=
 =?us-ascii?Q?JQaSbUE0rXIlG7hMFdCI7NdE4dGW2fKvP594pmCqKIJd3uU39hXwuBeKGb/O?=
 =?us-ascii?Q?EiLRJElmO3JAValrUZ8GwE60nPZ2c7br9MLrAQ5d0rA6ZqfLjtH85yiiu/ty?=
 =?us-ascii?Q?r4NBKzOz/na66N0/3c7M3oVMlx/BwUf0onTn96Isj0WdvYkNg+2TKlHnCt6N?=
 =?us-ascii?Q?CxgdDlFyix/n71xDM3+pRDWctMTMIwBIjBhtWf9O+Et9/BQwK/KEnwOelznd?=
 =?us-ascii?Q?zb6PKwLte4OHJYpG5HDcKxTruzgJHB0gbGJWJeSwJkpnDH4yPFr+9WlhUbb8?=
 =?us-ascii?Q?bN+YsDsTLxF5BhA1gkrkJpcLrJw5MlLPlRBqIKwznhRGtk28Z2zUNKCGEwHm?=
 =?us-ascii?Q?KhN8YkzraUVLXsNv9CTitZgek4OvbSrjVA+3LUrTTSGFTfo9TOwkfDHN4BK8?=
 =?us-ascii?Q?uy+fMWZT+9swfebq7N9sQvjmqc+dGGuKnhojwUiS2RGMWcn3M7fI/MsehBYM?=
 =?us-ascii?Q?PvP6DtNRrB8RtSTX+X1zVJQGKLSD9b7oHoxhBo2adpS0Ib7ncCTKsVpEr4eP?=
 =?us-ascii?Q?uzxHYHpq+K224A7TZDC7XXULcuS+yUGnKjn2/4J8uRLaYBzv4FqNQaUsszq9?=
 =?us-ascii?Q?JBPvNrGokAXqeN29B+ZCypuz8azvhRW1apixMJpqJyDGkQe+3FT1A1S/JvDv?=
 =?us-ascii?Q?+pHEfjXF0hTWcjc6ZT7ff68/PLdru9C4e8/OgHx/QPGx21PEBRh0VZ0uZ8bF?=
 =?us-ascii?Q?WnfyQzLlj5pfSEnLBNoh2ICArO37HgBbTVVkd0RSy/GbNeDGCmCkYw+y9AEt?=
 =?us-ascii?Q?+Bp4FcfuSs8+8fJVr752mOpS3b7zJdR984o64/T3AywTd+/eKyWFMkflPoNB?=
 =?us-ascii?Q?nrSaNr7o5Mxm21VsDZeXV1GM5LvSAZK1rZkBURqfONgz+1zZrJ+BK5m7k58C?=
 =?us-ascii?Q?NStT0s2wUqPxPMbfXmbML1JHlbw5+EkF16XSiddhV0kNGpDAicajJKXgN53S?=
 =?us-ascii?Q?pj14PrFC4qOeTr2mxY+vk80+PySJyzo3HZTfPOXXYVJk2U2bEdmmikadycJx?=
 =?us-ascii?Q?khHJvuS5r++592jJZMsJDq20/pQoXYAnSmGZStXlXwXI00z+WTo3DzunwLaA?=
 =?us-ascii?Q?hiHkpv+X4zjchVtXUZI/PGDKzIigweSCI0+1OG+KgXIEStN0iTb2K6/0krie?=
 =?us-ascii?Q?AVUrahUPt0BHIZrO1PZ3uO+is3mDPrcqtQYlcdAdtmncHnF8x0e8grZxd0i9?=
 =?us-ascii?Q?mKa670kJyY32mpeZ4DlPy9ill/GG7pO7ecfxiLIP0E+Y5on5QqLYCvUxkNMh?=
 =?us-ascii?Q?8pkCBsjaE3h2k/bS5Dk9GY4FbLcwjEKngHNwWy7wMwx1t0sRKNb8ERNK2Mx5?=
 =?us-ascii?Q?wxRGcvjJSk8fNwA1q0XrzUz+7WdjIXuxQ5uE6LGga7wQr4H9206EPSCehDPp?=
 =?us-ascii?Q?u6TefoF2Th2Tb+Y2nwLUV63F33533ehOeOseqmUBzB5Tgfu6oxQ0eo2e4lrH?=
 =?us-ascii?Q?wXSBOO7ShBbykYeG78aRzvSNcGjR+wHVVPFDORa4E2185zSTuwla1zoKjdrk?=
 =?us-ascii?Q?rKjESX1eFFMaJHdu5auZVFV8ApryE1/6CEqodwkY8SEo9tMfSEPykW17940r?=
 =?us-ascii?Q?RU5QK/K6z8cqUK6PdRgGzpUl1ayZbPBtWflP1oNl5RByqh88yKs8GQHiodRU?=
 =?us-ascii?Q?BHA1apdIVfAXOzZY7Da7fJ6mdAjc3xY=3D?=
X-Exchange-RoutingPolicyChecked:
	hOErWkcwYuwMD2aAtgrCaVk7MCrNyRtF3purx7kF/UEBX4LFuIm1ds3J8HsNNnCgKpFUDUwORHWSZNM3iU9wY7+mRuYXCzHiiYNXxIEtfIlycXi2Vpion/E9BLsdWOm36ESLj5r3NKaMiwOy/GEuwFoyzA3VVzX+yQ0PSBhR/fKtsEWRorjHdZm4KFyOCWambPZd4cXkaXLMBmJafsHMBCh734Pjr5C4wGekyCftZra/CPIUlPu9JKhF4zHdaz9gBOuirCTk0SQ0/8c9TcdKW/3GUok5KNdi+DFgjZ29Fwqpg+BDZXrQpCs7YUbEePtU9d9jPnk4qV+FyKQjGgX3Rw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DoY3RHG0yHCcybucUJZzhyxURnQmPcDHV12oYKSYCwhfaHiKFuX/nHEGRMybUFdKDU8Ki2PCyAY979dPCuE6RYI0f/bgqBaGE0lACMCM8RyfculpK/NDfT2rSuUiE0f0qnYl/8OGMHD5NfCeh+OK7Qbqi4S8RALBId4L5Ku3AtDPqNTXuDl2I3sp3kvtIBPQSH+VeKg4ZOFFnG+ojfEDlRlaCAyrix53JpkCBrzptbqnrc5k+f1Vzzcre42inB2kTby28wH16PqAu6PsA+uUL3NTLgHw2eMAXBNUPxGy5CNxnzMMvvJmzwd5cmy1CEAukekZHHmRXB8EQlgAVo8q1TKA7DlH+lfLk7fQaWR0aVQ5cGlT07QyX3B1MORZGkWtis0Dh+T+HTtCRasUzXddxfLuuhg6iArZ74As+EujjOlOLoTGccelbc0RsdwEERQS/a8p9z4BV2ahqK4oUsyZVHxlKAnoomrnPxhkjgiuZ2z8XvaqsBvOalj0rkLUFsLv6ES68dIT9oVrrhkRTxtKFbF8WFH8+otnpex84DqwXCkvgiI+X4mE028+o9zysNgBaAOjK5aSewHdoak8RXcEB5uSowRgjRBRal62BdvfVtgQbPvgThMYZ3yQk7bRqrNe
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 748cbf87-c3ff-4dfa-e791-08df5a964a59
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:29:25.0026
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 17X984og/yZzaQpQ1SDFgFDVwZk1NIECvVoBPPrHghAgqwUa6QL37SEG4AEq80IvN8qUb4MjENTflLAKL+oUl6CJmpIE8d14fU58FLILZZ0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB8711

On Nov 24, 2026 / 14:50, Johannes Thumshirn wrote:
> Check the I/O priority output of the ftrace blk tracer. With the
> blk_ioprio tracer option set, events carry the "class,hint,level" token
> after the RWBS column. Without it the output must be unchanged. In
> neither case may the trace contain "Unknown action" entries, which would
> show that the __BLK_TA_IOPRIO action flag is not masked when decoding
> actions.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  tests/blktrace/006     | 77 ++++++++++++++++++++++++++++++++++++++++++
>  tests/blktrace/006.out |  4 +++
>  2 files changed, 81 insertions(+)
>  create mode 100755 tests/blktrace/006
>  create mode 100644 tests/blktrace/006.out
> 
> diff --git a/tests/blktrace/006 b/tests/blktrace/006
> new file mode 100755
> index 0000000..4e9158b
> --- /dev/null
> +++ b/tests/blktrace/006
[...]
> +test() {
> +	echo "Running ${TEST_NAME}"
> +
> +	local trace_dir=/sys/kernel/debug/tracing
> +	local dev=/dev/nullb1
> +
> +	if ! _configure_null_blk nullb1 size=1024 power=1; then
> +		return 1
> +	fi
> +	echo none > /sys/block/nullb1/queue/scheduler
> +
> +	echo 0 > "$trace_dir/tracing_on"
> +	echo nop > "$trace_dir/current_tracer"
> +	echo 1 > /sys/block/nullb1/trace/enable
> +	echo blk > "$trace_dir/current_tracer"
> +
> +	if [[ -e "$trace_dir/options/blk_ioprio" ]]; then
> +		trace_ioprio 1
> +		trace_ioprio 0
> +	else
> +		SKIP_REASONS+=("blk tracer has no blk_ioprio option")

I think this check for blk_ioprio file existence can be done in
requires(). The earlier check is the better to avoid null_blk setup
or trace attribute changes.

> +	fi
> +
> +	echo 0 > "$trace_dir/tracing_on"
> +	echo nop > "$trace_dir/current_tracer"
> +	echo > "$trace_dir/trace"
> +	echo 0 > /sys/block/nullb1/trace/enable
> +
> +	_exit_null_blk
> +
> +	echo "Test complete"
> +}
> diff --git a/tests/blktrace/006.out b/tests/blktrace/006.out
> new file mode 100644
> index 0000000..3396640
> --- /dev/null
> +++ b/tests/blktrace/006.out
> @@ -0,0 +1,4 @@
> +Running blktrace/006
> +blk_ioprio=1: issue=N without=0 match=N unknown=0
> +blk_ioprio=0: issue=N without=N match=0 unknown=0
> +Test complete
> -- 
> 2.56.1
> 
