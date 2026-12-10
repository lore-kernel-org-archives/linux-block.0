Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894626;
	b=ZCl6J5snnkf6aawqIvLeplQ+z5THY9ew4XyKnKAwXUIfQ3YRLXhCdXnYtxoHYjXyy6XG
	 x+w39L6CUOmnjXKI3QTLZkNyttKeXkVS3V/rc+I+Ntoxt6ubYZ7LFe5R47R5d/1E0ulRN
	 1rC+1ugwFyHXt5YZV6zjEdYdUaCD3MgJdwOrWMrmc8aO3zyPVBljbkPxay/cIyYDY4wm8
	 uQvEjedLIzBcScSaOXXb8kb+b7AqkCsA5TpNIAz6qpVG/uHPd6dKR5MoHjhEbQYslE+Dm
	 nlQcxqE0jsab4G4eGgyac/Ds64M0B6sknnsDqyYBLAaZyVMolwTVCipHkH+TMzERBNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894626;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=tp9MyJgVGppZVgMvlinVzIGzb/cRHRi3N7FZ+Yd4x70=;
	b=o7zCqPPzBGYnZ+493eXbDGOaZBqlmSuMJ3DUivFt+IxxD3FqxubydyU1onN+lu5QuiVB
	 FPdP75E0TkPTMbWn8Bqob0qixAIbuDI42X6NUDyUC/4xb+pxj2lQG2Y6hXrp6SSAUX3nI
	 fTKRtlwfdX5OQbKzd+p0jz9rk5gEAtXg0mfgSpn9PyX/Bwel6ZXBUyekZ+QkrsFGSAqAA
	 Ou/9XD9zXN+GdP1/itUJprfRgTSlNthlczATQr58uG8za3qTqVYSwNibklWkXe8PJYgbS
	 o8Elf6HSO3GLyNOBuKd/Az9UxmDM0t2XV3mSej2aVwRlrVABlIZbIcWPvOGDqi9qNrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=UbHl7xoY;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=LEZDKQlO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D340A606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 09:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D340A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=UbHl7xoY;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=LEZDKQlO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796894625; x=1828430625;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=tp9MyJgVGppZVgMvlinVzIGzb/cRHRi3N7FZ+Yd4x70=;
  b=UbHl7xoYm7aSJhkcAgUQ61fBOxSuYyHI6oYo5uPj9E4WddbTlkQlIJZf
   cIcnq8ffXFQhaWMl37H577D4eosEmNUHpahaOHA4gP8BRbiGWD8z2SLf4
   LBjzJ1CBbgzBcY6RHw/8cknp3MXsDUPhKxXA/yXOqiEEoJ76+hYkhaT9V
   PGkFn1SBnMjhXA/kEX1+oqiXyZBdaZVyLGYvlqXjb9C3n+SF1ZZajJLGd
   VOiFhhFj/vi0yxGoBVHCBJgVShEi3HVI8+3POtCsF1gRognnOTWoAUVpo
   bSAzVx4jaPdg6uS7KaFBcSqBYEkW75x06KeR30Afp2BGRbIXQ9v4LeTbB
   A==;
X-CSE-ConnectionGUID: fok3949fTzWi1gpW+5jP7w==
X-CSE-MsgGUID: JqdAc9EZSY6yG3lAhjznSg==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="161978640"
Received: from mail-northcentralusazon11012015.outbound.protection.outlook.com (HELO CH5PR02CU005.outbound.protection.outlook.com) ([40.107.200.15])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 17:23:39 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O6sH9PG5TsdvnopRhPUEJIl3nrRCtmD7l6VGHAyPfINLzaWq5FPUWlb7Ie1Zqg2k5eRv23sLmSnOinKWdctowg++WyYt+0eGThL4oWOOSTFiSzdQyrSEdUAnvXKpZsLV4ytoNGGDsSEv6ZHFASkRZh90xuQQ91ER1UNfOMKHFK1SLZQq2tJDCglQmkEXeYy2zRiw/tBCg/70jMvnGC6XNh8CE4Gi7lq4DHBI66FkvikgAN4NlE/H2v5VA6WxumzRo9xpeoI+6TasvS49UzGCcSENFJJEFkEHicYXKIB6Ucu+wNv69iM+LtfIgs9HCwe+e8oBOP4trKcepxRVhEOMSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tp9MyJgVGppZVgMvlinVzIGzb/cRHRi3N7FZ+Yd4x70=;
 b=lB2NTEjjPvVnXzsY3U8KB7Tn2T7rB0zp86TJv5k6uijROJFz4br6e4KZqph4yJQb44fEu1oO70BmSEPFdvs9uDTvzGCb60N6+d3M4WIlJu62Q9sIPx8V1sdzhJR3O82Z0vj5lbPU4Ti6TD2lGZ3qFCvaHP9i9PlPj0X5B8M2n/AjXmqZ9HuZPLb1EbjB+hvqYXrrWbXTpNbjIGus0b3/ubXSlPQhTVk6LtdhB/eJTQd4mPgXmr/NacG10eIMzPTKoTYAwuqjgTGBriHIpyzo95yQEiVJloYLmgcXrHCJwd2lP+F5WLD7Rr3yVzxiMO3PwmzZJE+29FeKiMtSDkdfBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tp9MyJgVGppZVgMvlinVzIGzb/cRHRi3N7FZ+Yd4x70=;
 b=LEZDKQlORG749xIZJSZtmQDQMUSb9FqOkY1L7s0gWR6oAPOjTwJfSZTMCwCRK04Z2LiaAT8Nk/LhZwa3DqsGBSz1P7npWiGWLJkO4J1/Ij6LHVOFunImWt8oIvk3dmd+7Qr5r+U9N5cy537Wm8PaRRGkkQ7qmDr67t3sL3lsyZM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH3PR04MB8875.namprd04.prod.outlook.com (2603:10b6:610:169::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:23:34 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:23:34 +0000
Message-ID: <e9bb4e25-936a-4e9d-878a-463518cc4b24@wdc.com>
Date: Thu, 10 Dec 2026 10:23:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] zloop: fix NULL pointer dereference when restoring a
 device
To: Priyanka Mani <priyankamani2100@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org
References: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0084.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH3PR04MB8875:EE_
X-MS-Office365-Filtering-Correlation-Id: 494a97e4-0b30-4a94-f88a-08df569f4376
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10070799003|19092799006|10067099003|22082099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	5W1kBNilkHd6XM/TwdonLK+MF9EzDMxfs/+NzfpRujROotfq+sH+ELR+jebi3c2aVkyv7DcoHBftfHZ/PKrxGO1vDzPlqeExYTuksmxqHR5NMrbc5fp4wIJ4al3zKVdFYb7gPhSUbjnPc/sKu+sgeKXsjhTDjdxoz0F53IJkZqj9PfnKDm0iFjFW1XzP+eMRT7D0tiL/8bG7is6p2iRWPRQ2nSBN6RDNl5KU2otmp62E2C4CNtDoudSlnD6CTRYFddBIZSH/74dJeQDxDwv9T/APL7uu/i8xsJGQQ+Rie04sY3d2Nyh5QEAUh9zXqwIhlXqwndy0Ho44591lLH1NzLAMzR5Fvgm6l/WUjejNkrHBmLCoqCe/CJ5+X3Eg+cGUX2ZfrlNsoLurR+Bg6Emi0UMJIPGBkBMcp9DRBaPXai7OZZJtJaZvthBKMxC5/fezNVlnZx3M3RKkYaO4FDtTJsiafEWYw6OJjd/7/RbiUxuwFdgJ9sxLRpcmcf9t6/M/ehI49MIiNS1stklaIpUKBZVvvcILb4fDQfFuQI6NkIOlTXjdflh3a4qd1mGK05s3l8dAoWumetFhAxITysA0RyRjZiPhQ12rYb1s6PxEfWfNx+m14DE0OJ1msLhnemlY+ZIWIddObLhoEn95o1VA+J+0/4qJGqQicVigqNUYy7g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10070799003)(19092799006)(10067099003)(22082099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXpVQ3hQN1lNS1ZRd0ZuNHFIb3VHWXBscHhsbUhsdEF0Y3NHT0dvSTVhczRI?=
 =?utf-8?B?ZW96WmdtRnl0VHBNSlRTTmFxWUthbmZBS05xNENDZ2Z0eUcxb1FZUmdib1ZH?=
 =?utf-8?B?ZVRQZFQyaElXdlY4K2lUTTVydDVmOVpBcHZFOXBOM0l2Y3MvSkJkcDFXYWFH?=
 =?utf-8?B?bzBqdFRZY0hlYmY0Y1JmVHVoaHl6bVdYekVVVUdwUEI4WDJRNTdsaEFBUlh0?=
 =?utf-8?B?Uk9RTGxyWHB1OGJEUjMzeXpnaUFkOVh2RkN0YzRlRlF6eW9BN3Q0L1FBMUpB?=
 =?utf-8?B?UCtNNnBrM3BxVzNaUUpXcW1Ca2c4MHR0UlppZHFZb2R6NmpRRzdvSld1WUd6?=
 =?utf-8?B?QXZCb3F4bG94SmtjQ09KaWxsNG1iN0ZhbmdsMDk3YnQyYnd2OWJVRXg5azU5?=
 =?utf-8?B?Y0tBbkVmeDcyMmFyaFJpbEZxMUR4dzBTQ2MrdDhabHpSb01VcmhLdmcxRTF5?=
 =?utf-8?B?YnJNeWlpd2haNmpzMkkyT0VmbHlKTDh1NlBvcUJyZHpkNUdTc09yNHVudmho?=
 =?utf-8?B?TjFSZEhaVDhZYWxyeEFiSUNoL0lRTW5VbFk1U3k3VWo2SkZjYXRLaEtuTkFx?=
 =?utf-8?B?b3VTb2I2Y0M4YzdTMmZMUVRSVmIzZ3U5WWQyL3JJbks0WDNsc0x4RnZ1eVZJ?=
 =?utf-8?B?cG5pNFRUNUh3M3dZeHZyWnFzUUF6aVdzdGM0VG9Tay81aWtHelNmR3lCa1JR?=
 =?utf-8?B?ekFMYS95TGdFTkJBNWxOTE41Q1hhU1ZJYlRJVkZISkNpb2F5ZXI5TXlTT0Zt?=
 =?utf-8?B?NDJrZzdER0hubFp0TjJiUWpSLzZ4aE5vUkxyYmlhMmNhWDFtM3pad2FEc011?=
 =?utf-8?B?MndpaEJJY0V6eHVveTY5MStob0V0dzY4SXhlY09aV3FOQXV3d1ZxVEIyUXNq?=
 =?utf-8?B?YU93aXplbEdqQkRYOHN6NmVDaDRkOWlGdGhuTVRuRjdjd2xOWGEvQnFWS3F3?=
 =?utf-8?B?c1gyUUx5VDVlRDlsWDB4K3pvOWMyVnhtRndSVjM4Um1kRUswSnFjc1hwaEo4?=
 =?utf-8?B?cm5vTWc0TXVoaWIwbGl2R2cvUnFBd3RTbzNkdjMvVHhKMGhwcXlJenRPRk1X?=
 =?utf-8?B?aC9paXFXQ1huSExLMUhDNmdNVEJDeHRSWGE1MDNmcG5OQ29BQXZpaVRBQjdq?=
 =?utf-8?B?NXk5QTlLQkRzR0dKRU95UzhCdFg2Wit5aW5nNjBkL3hhRmFLVUZVWVhyUlVq?=
 =?utf-8?B?OE1HY3ZvWC8yWjQxaWprbW1xZy9OcTdRZXNjbmRIT3NnMUpLc2kyUzR4c1k2?=
 =?utf-8?B?ejE2SVppNlJIOW9DbHpEVjhnTTR3cHlXLzJtTkhvaHloK0hWVlp0T1hLNUlt?=
 =?utf-8?B?SHRQdzBEMlRzdHRESXAxbjZuMWxUUWRmZTBSSExPRk03aUxiaUZmVTQ5bzN6?=
 =?utf-8?B?OHBPdUxOYkI1NXBmY3VJUTdJYUtHZGJzRGptSFZDeDZoWGx6eXJWNUgvc1lR?=
 =?utf-8?B?aXlaeUpXK0ZTL3diWVFycnZvbmgwWHRtdm9iYi9uZkV5MEJCd01oM1gxRjRm?=
 =?utf-8?B?ZGlPOTdaQ2Y1c2hsUHJFK0FoSHk5alErUCs4VkRrZTFXWkpPaFpiYXBsTDJQ?=
 =?utf-8?B?NVlYNS9mV05wODRycTFXYUl1VlZ6bzBwVHFkSDF0S09Ud3VUQWVqS1dHRnRN?=
 =?utf-8?B?MjJuTDBCUU9heVlFRlZZS3VzY2JlL3VDVFFmUWlZamJtS0xYbG14ZWJnb3lC?=
 =?utf-8?B?Zm1sM1YrTXRTbUJITGtsMUppZGJRRDlTQVh2VmpRdmU4aTM4TWRwa3RSYm04?=
 =?utf-8?B?alo5bnorMEUxd25SUENFVitGQUQ2dTJVUWJ1N3dtK2JmYk5teXJ2WTQxc0Zo?=
 =?utf-8?B?d3FNZ2ZjQWIzWEdVZW92elRPeGUyaDZMRm1ac0N0OEx3TXVwQ0JXV2NkZkp0?=
 =?utf-8?B?SEVjck1hUnpOZzlMUmhZMEVYSU1YMjRWOVNHN2tySWIySXlSaXpHK2ZYaDVn?=
 =?utf-8?B?a1AzQlNGVUpxM1ByamNRSjdCeUFGL0lWZ0F1MzYvNWpRVzAybmZ4aFJNeDh6?=
 =?utf-8?B?cGQvd2o1Mi9rRS8vS3dnRzE2OERXQ1hmYTcvSmFZZjRKdGdXVE43VS9NU09P?=
 =?utf-8?B?QXRBUThIWU9uM0czRFhja1B4eDl6aXJCOURFN3dxcjh5dGF0TlBoNjQyVjZy?=
 =?utf-8?B?eXh5V09aQjFZZEprTVFUdVk4WnA0SSt4cllUOTh5VTBIRC9ncVlLaVRSZ2hT?=
 =?utf-8?B?UnNsQ2phZ1lTbFBqVmp2Y3VpY083eGNoeUZjblRHa01obHRWY0czSGtjZVo0?=
 =?utf-8?B?NHQrRDlyNDlUYWJLS25zM3JjdFdCTGhNWUtmQ2JPRERKUFFEN0lyYzI0SUdu?=
 =?utf-8?B?dmhHSHM1aW1CbkF6dTRTZ3NNVUI0MUNTTVhBUnRvNUp2VHFwbEF5SUVlbDNN?=
 =?utf-8?Q?oIe1uSjYROmuoYIvCWMVtbkH/On76q40JFZ79/Aew4DXa?=
X-MS-Exchange-AntiSpam-MessageData-1: jyb/+Rt3DyJT3TtFUEJqFeoS9Z1mhutFxHs=
X-Exchange-RoutingPolicyChecked:
	UxicCMU07wxQMdC8VWlnhNL75Ghsb8i9pDY5YKX+hjfgakQxWoLi2O0UOjiT9KVZLCeiRHzZdHAERBtbEbBzGQeotHV+XzujueX9tD5Lfr/227q/uURlFdsXx1hQq0HO6Bv7Bw9zAJhPNcTDj81yoAcluAnGEUTzEM75i4OkCxDqrcEm9nfqhI0EMnvKFNyU0sC4Ez+5IWpe7JU0Q8KUAMiSQlapIbEq1tIv8Dv/URBY5OlBqmgibpeMKUzB74oRqkxNEqHvTv78V75hSAbUxlIVJK5yMO1Ss/tGIyHQpBfopeKKJAb+86YgJlLVRjqEmLF9HUtj3rqzHY2Jis2YXg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CKOohKrx/wVezfmRuEzm8S3vEakahw0PI4wiOw9tzhg+XwlPpLIsToZePoNakP2XYJSsGL5NSu9hrmQsC65hyd44T2Y8cggJbaLVimxdZ+61O3wQPsf76xOO4w1LZgJ4HKp4sKirdrNEj3fJS3YQyozyT/cafbPNl1XeyEGCZKBoS+YpnBY9nJuWCa3h0r6D/E211v8l2xPC70N0M2WEa+0CYVwzW7yyKB3hfPRcsnltl/UBvi3Zujjc6oWcZi6+lRdlgW1VKTiaBYryqNymJ6i6KVRT1GaAd+fzbtieZtxqlXnp4pX6N3j1fVMnfaX2HQrTsJ6ungHmgb+qruW2fBYOhMdEjSATKSM0qQRfsS//T5Q6rcW09gVF8xwL1KmgetlN/4zYS6v3Do+gn+LYGqmUzQQHx6DdLmrJ4trHrY2sL1VKVBxmjGLTMp5SwtozNJUPEyUeO2SLVGPFpszse+sceP7FSsq/CRC0PTgrXqntUTL7eKY5uwODjtShRHRkZHHnQe5luh0rU8RWPkogDv/mcWIVmrzkvI/+8zC6MnhQEj3gcg2o55WwSTKNUoV0Tuc1WSP2RdOW4jb2XsYGIfj+/atA7EnNYRqfSWZW2LQhkcJdHjcVPNuPNUTf71Gb
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 494a97e4-0b30-4a94-f88a-08df569f4376
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:23:34.2595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DeS4Z5Ytc+TYDpG7PAPstyX2nh3C0MhgZc90lXJ5zoYyQNAv8MS6Nh2hJbbu/jLy0hofA1CbbTU1fNpFJBdUCN11KxIN0VLsdlt4NmkCr84=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR04MB8875

Oops, my bad I'm sorry.

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

