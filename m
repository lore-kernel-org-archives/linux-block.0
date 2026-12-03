Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257397;
	b=tCeLQVy4LJUzAnc97LQcxqHtu9ugypgMxlFJJAvVZGAHswl1TLJX1zoaJTfKW+VvgHd2
	 pSW3doRVGaoFn5PNQSbxtwK7ZlEZ3ipsib9ksbMS5XvyhaNedYcpB1ysn2PeMGf8r3zO5
	 lMmgM8bmtrgDFH4pmxPz5nEt6Aw9+9XKweeWlMf01HSzWTuI6ZLOqwzgumCJkhMR3ApdZ
	 cOCcC5BvBoPQi4MuIXUX7kLGLjK+kQQoGW/qSbIf6QiDfb8JFi62C/YYJ6v9k0Vz7aGJ/
	 OSAK+btAfXcNi7m0aW77ZxXPQCWEvKDh6mtL3heFKWdMJFZ20dYPgk0HcdW3HGC15xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257397;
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
	bh=ZUT0FNmQBnxY0KS6DmHXZkA4/o0WW1VRqIbfBFgAeWY=;
	b=0aBtZtHuOuIeuCMpEn6LBonv6p6pasdZDrmj1fT8XmqF2PIvi4LyJ83UbiMQ+reqCTPW
	 XGu1PB3+jymhu9wlzm+KNDIaTH6eusbZkScJGpOHQGUgplDv09RmpUXucx3/SQrA0ld+q
	 kdRLYCM8Sb4eceIN7fJOB7py8aLECaMnrXnfdd+Y9er/Rp+VztWJXWWksb0l8RZOX0lVN
	 mJA1JcFsmYtOjpgIgxgI9fjx98XnubeuBhX4k74Re9eWsrhfocKMqsrCS4NrAPMyMRKAR
	 8mKfaaDyT/I0nS6dwI1qE8IOq5VA+F2za2GaSxEAOWS43VeZfhFxX9qI1J/ptZyt59Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=puY4qxZ+;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eDZB2v2L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB79A606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 00:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB79A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=puY4qxZ+;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=eDZB2v2L
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796257397; x=1827793397;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=oQfIp6ZpXq5NZSabv7BLQMO369BXM7G7SHVK4fMHomE=;
  b=puY4qxZ+gEQ6h95rBYS+xn0tQxJQ9iQfPE9ZJSzaMr58cgtEqkxxyF0P
   jTQ2Hn0QnLIhpbeFd06KMj9N+jlCzk+pn2dIqTxDRmzN1E/7MGQDdqMvn
   oHkWyCBTw66P9epC5mVTTB+xlmV/xBCfIWegUyTj61OaZ9eA8cVcVv7vJ
   RVr6i00bC6r4GYfM5Fm3Y18Ghp0DmyWzKrKDkRDbNyBQ9OBmyuv4YMrmB
   jqigCaztUFUxDgRWSKkg60VZGzbkMc1w1zDYUGiMbe4oxqWs4onU61z10
   CnipDrMtgGci4ZalFFQWaVwVHGjAoHR8HPlc6t2tmhQp9Zd7irkOkKR80
   g==;
X-CSE-ConnectionGUID: 92fJ0eoYR6ejh+VpBluWBA==
X-CSE-MsgGUID: gSgaTcnHQ4yW+T3M6vlsVA==
X-IronPort-AV: E=Sophos;i="6.27,247,1786982400"; 
   d="scan'208";a="162344416"
Received: from mail-westusazon11010038.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.38])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 08:23:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iV9rXswRZNkzcJY5mmmvszDbo2bEXoyix6nQY5JQe6wV+cISWsFjAwG9UePM1N01FQwgQ4YEJXN9qQV9AOLTr8Tg/DsRi3F0zybNiVCrzFy6UCFMbwIMDuVHYxrFrR/noW0MOEPym7xVAd7EIzIjSvq4twk8COLD8z9Ev/o4GV5L9hfgPHCpPBKN87F1xtTSPblnAnuNMkJGG5fb8R3nrlnc5rXRuE1jbsgJdwqnobjDUtQg99gy3FJ951ghzx25twyfRczNcoKUBOuUqBam440q4UtDCGt5/SLdWo/enNRZ2/WGySr4KIeYMk0IDPz3acUPyUdEx1jLXwKBpT+8bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZUT0FNmQBnxY0KS6DmHXZkA4/o0WW1VRqIbfBFgAeWY=;
 b=EHH5U7adE+e0iMeFz3wSqMOBFvGbSNwmAsPF0KmiEP2YbhP9zJrwnyRUJ1A7WSvPrMOpLCuAzq2Y3mgWU4f1+pk9A5756jwB7SB+FjI95bGw08neKOZLX5ZGD3eRLjT/xmtmLzH9J3FcS885/TUNS4QERYC0xo+F5MgVrC5zG30HgyUtY6fIv0AAscKjmkmMggLz8/5CcmPv1brz9W7Hu1KOsB7jikyeKFcvaaphFUh6V8myycnOP3stNSD9DOll42EVm1AIPX8/Hohv9McfAHvlULu8RIl9G9Z5b7CyDzqdGl7uZCToiOTas61qWwftrBd+LMSQTcOUQrXcd5HJ3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZUT0FNmQBnxY0KS6DmHXZkA4/o0WW1VRqIbfBFgAeWY=;
 b=eDZB2v2LC9LcqvBU4mtFmz9yanhTnEdKs5Daavu1DGKGPmpu/Tsctzb4zDqJM4UTTP3PeinamFIsKgo+RO3vTE7Q4g+3+FKL53BSuttFBDvkZ+mJNFmfm1GlxVQXYmnPMb0emp4aa8FVgsELaw/T6PiDT8AH4FPgA48z3rC53jU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA3PR04MB9680.namprd04.prod.outlook.com
 (2603:10b6:208:510::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:23:14 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:23:14 +0000
Date: Thu, 3 Dec 2026 09:23:07 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org
Subject: Re: [PATCH blktests v3 0/2] Add an NBD performance test
Message-ID: <axC0sbhx9y1UCNyw@shinmob>
References: <20261129235238.3445710-1-bvanassche@acm.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129235238.3445710-1-bvanassche@acm.org>
X-ClientProxiedBy: TY4PR01CA0038.jpnprd01.prod.outlook.com
 (2603:1096:405:2bd::11) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|IA3PR04MB9680:EE_
X-MS-Office365-Filtering-Correlation-Id: ed6a72be-26de-4b97-c2a9-08df50d39ea3
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|6133799003|22082099003|18002099003|11063799006|10067099003|260925021311599003|260925021911599003|56012099006|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	6cH+0TirvDYMOP7LSZpRSIGAnDYx/L83/IRs8EiOKtOQMH1/vcFRPRpu3wBMrdgNbfDryCjNabU4Yey7HGl/Jpvh4VHhRp8rM+CYzg4U33rOIxs2aPFzoh7PkexVxW6mRRt8lnZE6bTbyyT9US9ocKSZ+LZuDOsFHyppq4xSz3atKKdHgU+BMtwpvA4G503U8WKTJ1ffHqNHkykmTYe2iPyEU1eDc2wVqxVWpLnwQJ4y6BdaMt3hMsdQFTy37MnC/f4VbIDbndCtdDz2wOM/u0Fm4Zu2gPuPNvalGnJlBRrcddlnJ/zjB+8u1KL6ZwiJf+rBHumJIXVl2j5Tg5zaffRUqpYO+7gnua3nmseqCO7MwA9AhV7s+4Enh16l3SaMJp2/uQHZbyhv6sadDt6Ne0WPXejsL5rU3yg7zb1UxkHWbH8qNc5mCYh9SneUqGaEI0U+eHWeJF504aIgvmuOgZj4KCN4zIfpoTQyFZ6U5xVkcZPNG8iulH4QH16Q7Y+1T87KYEWys511jZ1zX6OCjtifL8yDATAJUZnzrSxdvKehiamj/+5gCweFUDc6yvc2RdXv9fMSud2QZxaLUGuK9+2NQ4sSPrdX1Zxd6yaHCAedQDw7L83pn9/xCZI0E6Im
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QSC0mS6L6vOw+EVM8K8jRzoKDMpU0rbc3jaHWzxjmnOD9d71naZdYC2ybgRI?=
 =?us-ascii?Q?Wr6GioXa6glyRQzsqxjGd61iHuCr18WpYdM7YGNftYRiSNTqYyULN8Mc1Se5?=
 =?us-ascii?Q?oa6UegIPsZ3fKjso0sQsQb3GycRVZzjuRnnuLzVmC1t9M5FgE09LO1Gr2WRF?=
 =?us-ascii?Q?bnIOrNMhvCupHTsfJzWvwjOxz35KVdvkTXaDQtQwm2ZSwLW4VvGke2/4UE9k?=
 =?us-ascii?Q?8C6yqRt1573fKgC4kSOJAiN0sDDF1sRk/O0+i/8r+ReCuS85cncICIJS5Nev?=
 =?us-ascii?Q?PqA1ET45P3m3GYlw8ODmBAdZlbjL5FjrAJ1Ltiebnf6XxQSHwr81M7fqOhy3?=
 =?us-ascii?Q?ZOCIIPMR0pqQaVLUyNfmJlFWUL8fyV3EfWAPXKTu/UZQGkGs+pXrOdCpbZKy?=
 =?us-ascii?Q?UpMMZBc6dVLN4lccsCxtO4Ni0DZ9F1vzJ7uQdhQ/WsxY1gj5fQqg6ZpjupFp?=
 =?us-ascii?Q?Y2zxc1BTuysGo6o1RNXZwg2ucMdAUocoEJ2ytlFWQIvChoeJ9JYE9r+z+3HQ?=
 =?us-ascii?Q?ovNOKZT4nZy7vbNJem3YN67KZu5TIn2AI6d8rB9Ap9itsGHHDjQbHLyfB+J0?=
 =?us-ascii?Q?l4Su8ekx3zEDDgByV+ZtlMGzWSRrXZ+jExTncsfiEzBomR5AoCGs57SNKAm+?=
 =?us-ascii?Q?fMelXeABmruzzowMBHCRe5fd5f7z3ecRAVaJfKUe2vcH0IJb+hz0L0+kSBlT?=
 =?us-ascii?Q?i2AVPzZRb+BamAwLpRu87ohpSzte4oqgKZT3w+zSHrOPkhJ37BJUW/19uDjh?=
 =?us-ascii?Q?ji6IKFwY/YGIaVpgScMQyMPk+GlsrSv2GTiNNDn5CDeZg2jLLAaPfRepWSt8?=
 =?us-ascii?Q?bBAzHt3m81nfVIXa9+XvTWX2BudiBZHR50eGVAKeKAQyPP5XXqnEz9A2kGh4?=
 =?us-ascii?Q?o8UohffsXkMCCxECFFpxba0b44lyOQU8pORfdvXwjOHVPdK04rcEpxXCzskD?=
 =?us-ascii?Q?+putF3wzxeuP1grbO6lgxmM3xuvXrON2xVhCX0WOXzYOEDtKbXqSY/ucB0Xt?=
 =?us-ascii?Q?UvSWtEpRkhqTa+7k0zzu7QC2U30ARdxgQjwmAyszn0AHyU4BgjohNE2RWafv?=
 =?us-ascii?Q?IOll2NIA1QfdW9KvNXjNth8vxZk+H6VNOyBvxD5e92o7fuLO3jZJPDjm7X31?=
 =?us-ascii?Q?QtiOMpcJKSPNn7T4RVz1W+nh13ABerAJgqjGtd2BWCpjTMntcvQuCbMmmoTs?=
 =?us-ascii?Q?Cw8Oiomu7zfcxBs+QukFa1bnK2+9pEwK6bsYO0il30wA/1B1WHvlWJeP/svx?=
 =?us-ascii?Q?F21dog8ZaKnXvASiudmGUoWG5YhwKqWfcnyINynJhOZQ2mr7sGP/emKD+cXe?=
 =?us-ascii?Q?jRhp0SWKuQccPaLeYunzMnEEv2S0g/gGiMIyKWbiwAFvUi7dKaKkDrbLHguL?=
 =?us-ascii?Q?L3vQ0hi8mxUTuGMI7UBSDUMR+8j2+v//xidcRGlrewJwkFnHeIibz5APnWmC?=
 =?us-ascii?Q?dXMkOHHCZeS1nHxSDunZ2A/NulGNR1UZQoF6EjXZAxo2meYhRl8QcKLxLXke?=
 =?us-ascii?Q?axqpRaU4lt56XHI58C3fBRoaGYChpLT2VxpBSFFxqRloJ8+gSUwbfwBSAIvv?=
 =?us-ascii?Q?ubeHagu5jBfIYrgcqM620lGb3GGCjqAbD4Y3N/AWStZhErDhZOdxDBAOnRm2?=
 =?us-ascii?Q?vCfPJAhRaf1N/BhXscGzMPplNAFFKtYrXOaad8K/iZ6dgWww+BFhIrDlE1R4?=
 =?us-ascii?Q?SLE7mpUzqRavzSmSmbBImi2jQHYa0ChpTfo2w9OIFu2Dc4aPHfUnOHF4HoBK?=
 =?us-ascii?Q?t2cMh7yNcw+lQ5WmaVqDcrEkedpgIio=3D?=
X-Exchange-RoutingPolicyChecked:
	fubzV9+XMlu0+5GS8s/3ztSs4+0v/S/tdf0hTRZ2ThO8cTTRm9/4KGM/rQLZ4pTaF984UZzcjOvkWTBRCNSAg4RRZK2/3nFwthPEn8eZLlFzMOzYGP5xEwlUCZ4ypxet8oaFuAnrGbO4fD9LyABTvzEq+pPXRbzCuctfB4W17yja14/snmYjNvbqzCDAWGdYW8jnZcrM/7d2+t65ji972p7Sbnfvoo2kkYkxw1OjDABQA3JVkbEYQto9/1poPxljUX3cqrCCQnDhr8tcGVErlNdQtA/v3+GoA53G9/pv6NwlDBa5++ScNe2dqcOEIneORQ+51+p71hXWkjOQMSRWxw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	c91GPnyhu7NJTIwaA9AymV35hYGVEXB4Sz5d3JjMco/QLXd02ORJhpJOF0LBy+RokMGa83xCb80NWrzkCV/TO0+bbXC8jORDB2HdCDkGx5+1tio337ZgWVv/GsXjk2MN4R52ZZ4Lmv642/ZQi+yTfP/pJkRWGp5EdOIfkxtzHIYVzPZKd7X/y/MUyPqKVJTxCKrwjMNFDMU15pDjcTtCsI6Ib7RZFandapXvZwKQiVVCn7vs5VrqKH3zGzwnMGAtEwKdVJE382Z9+WgtWte6ZIHoy8M8TdGrXMRFq/paYx8JuhcuMx9gSRbAwMY5lEooY+LMjLy69gDNlmh5aPQUeGw2D6hENb/TmGtmELZUituGl+F+9wSBXBMvG22pK58u+oFLRuMq78xdqV4KSICFtyeVNZB/sRi+J06aGOV0pfL2eUjIl42luRluTg2SjMGcF/2/w/ePq1ta2sZcNR5DrZicnhKVU3x7NmiDAzpcww4B5EZTyOF5a0ykAHZtzYrKLCSf/YkaUbDsiTcvo8e/IfDWRXdmlZc0pXjY7BpndfjRIkbvzRmQAePAC4pozRpqQkmcCf23k/4mE27rTQczPULYr/IZZKAHEqa7TWTESiz5zpM6ut2MRO5e/kInnv11
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed6a72be-26de-4b97-c2a9-08df50d39ea3
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:23:14.0723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5SJuGI5FyO1rsOIm4Pr75w1qT94lBbp1xKazlhqFP6GeWbtTHHFVNsDhbWMU55XajEjzAof6FqAOywrz+VO+QgjFzzjyK9AGT6gmKzwJtaY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9680

On Nov 29, 2026 / 15:52, Bart Van Assche wrote:
> Hi Shin'ichiro,
> 
> This patch series adds an NBD performance test. Please consider it for
> inclusion in blktests.
> 
> Thanks,
> 
> Bart.
> 
> Changes compared to v2:
>  - Detect Unix domain socket support also if "nbd-client --help" only
>    mentions the -u option.
>  - Removed the _init_null_blk call since _configure_null_blk loads the
>    null_blk driver if necessary.
>  - Enable io_uring while fio runs since some test environments disable
>    io_uring by default.
>  - Use long grep options instead of short options.
>  - See also
>    https://lore.kernel.org/linux-block/20261120213434.2945873-1-bvanassche@acm.org/

Thanks, I applied the series. Of note is that I renumbered the new test case
from nbd/006 to nbd/005.

BTW, I found that this test case causes a lockdep WARN below. In that sense,
this test case is good not only for performance testing, but also exercising
block layer. The WARN was observed with v7.4-rc5 and v7.3 kernels. I'm not sure
who to ask, but help to avoid the WARN will be appreciated.


[   91.130638] [   T1076] run blktests nbd/005 at 2026-12-03 09:12:45.185630199
[   91.257005] [   T1076] null_blk: disk nullb1 created
[   91.751364] [   T1145] nbd0: detected capacity change from 0 to 2097152

[   93.662037] [   T1160] ======================================================
[   93.663326] [   T1160] WARNING: possible circular locking dependency detected
[   93.664473] [   T1160] 7.4.0-rc5 #506 Not tainted
[   93.665284] [   T1160] ------------------------------------------------------
[   93.666446] [   T1160] fio/1160 is trying to acquire lock:
[   93.667351] [   T1160] ffff88812f7762a8 (&q->elevator_lock){+.+.}-{4:4}, at: elevator_change+0x197/0x500
[   93.668870] [   T1160] 
                          but task is already holding lock:
[   93.670060] [   T1160] ffff88812f775d80 (&q->q_usage_counter(io)#23){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x12/0x20
[   93.671863] [   T1160] 
                          which lock already depends on the new lock.

[   93.673544] [   T1160] 
                          the existing dependency chain (in reverse order) is:
[   93.675267] [   T1160] 
                          -> #5 (&q->q_usage_counter(io)#23){++++}-{0:0}:
[   93.676989] [   T1160]        blk_alloc_queue+0x605/0x7a0
[   93.678052] [   T1160]        blk_mq_alloc_queue+0x168/0x270
[   93.679154] [   T1160]        __blk_mq_alloc_disk+0x14/0xd0
[   93.680251] [   T1160]        nbd_dev_add+0x3fa/0xa70 [nbd]
[   93.681352] [   T1160]        0xffffffffc0dfe169
[   93.682253] [   T1160]        do_one_initcall+0x11a/0x540
[   93.683291] [   T1160]        do_init_module+0x2b3/0x8a0
[   93.684319] [   T1160]        load_module+0x5e05/0x73d0
[   93.685346] [   T1160]        init_module_from_file+0x11f/0x1a0
[   93.686502] [   T1160]        idempotent_init_module+0x37f/0x7c0
[   93.687531] [   T1160]        __x64_sys_finit_module+0xdb/0x190
[   93.688497] [   T1160]        do_syscall_64+0xf4/0x6b0
[   93.689339] [   T1160]        entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   93.690418] [   T1160] 
                          -> #4 (fs_reclaim){+.+.}-{0:0}:
[   93.691611] [   T1160]        fs_reclaim_acquire+0xd5/0x120
[   93.692524] [   T1160]        kmem_cache_alloc_noprof+0x70/0x6a0
[   93.693459] [   T1160]        alloc_empty_file+0x56/0x180
[   93.694655] [   T1160]        dentry_open+0x38/0x90
[   93.695759] [   T1160]        pidfs_alloc_file+0x102/0x1c0
[   93.696959] [   T1160]        pidfd_prepare+0xb9/0x160
[   93.698067] [   T1160]        scm_pidfd_recv+0x12c/0x260
[   93.699102] [   T1160]        scm_recv_unix+0x202/0x310
[   93.700120] [   T1160]        __unix_dgram_recvmsg+0x655/0xb80
[   93.701232] [   T1160]        sock_recvmsg+0x167/0x1c0
[   93.702253] [   T1160]        ____sys_recvmsg+0x192/0x570
[   93.703282] [   T1160]        ___sys_recvmsg+0x160/0x1f0
[   93.704243] [   T1160]        __sys_recvmsg+0x125/0x1d0
[   93.705192] [   T1160]        do_syscall_64+0xf4/0x6b0
[   93.706109] [   T1160]        entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   93.707209] [   T1160] 
                          -> #3 (&u->iolock){+.+.}-{4:4}:
[   93.708686] [   T1160]        __mutex_lock+0x1a9/0x2550
[   93.709619] [   T1160]        unix_stream_read_generic+0x34d/0x2b30
[   93.710668] [   T1160]        unix_stream_recvmsg+0x162/0x210
[   93.711655] [   T1160]        sock_recvmsg+0x167/0x1c0
[   93.712573] [   T1160]        __sock_xmit+0x3ea/0x5b0 [nbd]
[   93.713546] [   T1160]        nbd_handle_reply+0x6fd/0xe80 [nbd]
[   93.714568] [   T1160]        recv_work+0x214/0x770 [nbd]
[   93.715511] [   T1160]        process_one_work+0x96a/0x1790
[   93.716466] [   T1160]        worker_thread+0x5fd/0xfe0
[   93.717378] [   T1160]        kthread+0x36d/0x470
[   93.718217] [   T1160]        ret_from_fork+0x653/0x9d0
[   93.719114] [   T1160]        ret_from_fork_asm+0x1a/0x30
[   93.720030] [   T1160] 
                          -> #2 (&cmd->lock){+.+.}-{4:4}:
[   93.721415] [   T1160]        __mutex_lock+0x1a9/0x2550
[   93.722307] [   T1160]        nbd_queue_rq+0xc7/0xe00 [nbd]
[   93.723241] [   T1160]        blk_mq_dispatch_rq_list+0x3e0/0x2400
[   93.724243] [   T1160]        __blk_mq_sched_dispatch_requests+0xb0e/0x15d0
[   93.725338] [   T1160]        blk_mq_sched_dispatch_requests+0xab/0x150
[   93.726395] [   T1160]        blk_mq_run_work_fn+0x130/0x2e0
[   93.727370] [   T1160]        process_one_work+0x96a/0x1790
[   93.728314] [   T1160]        worker_thread+0x5fd/0xfe0
[   93.729203] [   T1160]        kthread+0x36d/0x470
[   93.730016] [   T1160]        ret_from_fork+0x653/0x9d0
[   93.730887] [   T1160]        ret_from_fork_asm+0x1a/0x30
[   93.731774] [   T1160] 
                          -> #1 (set->srcu){.+.+}-{0:0}:
[   93.733138] [   T1160]        __synchronize_srcu+0xe1/0x340
[   93.734051] [   T1160]        elevator_switch+0x13b/0x670
[   93.734942] [   T1160]        elevator_change+0x2e7/0x500
[   93.735829] [   T1160]        elevator_set_default+0x293/0x350
[   93.736761] [   T1160]        blk_register_queue+0x436/0x5e0
[   93.737696] [   T1160]        __add_disk+0x6a3/0xe30
[   93.738555] [   T1160]        add_disk_fwnode+0x11e/0x480
[   93.739461] [   T1160]        nbd_dev_add+0x6a5/0xa70 [nbd]
[   93.740391] [   T1160]        0xffffffffc0dfe169
[   93.741207] [   T1160]        do_one_initcall+0x11a/0x540
[   93.742125] [   T1160]        do_init_module+0x2b3/0x8a0
[   93.743046] [   T1160]        load_module+0x5e05/0x73d0
[   93.743925] [   T1160]        init_module_from_file+0x11f/0x1a0
[   93.744877] [   T1160]        idempotent_init_module+0x37f/0x7c0
[   93.745833] [   T1160]        __x64_sys_finit_module+0xdb/0x190
[   93.746777] [   T1160]        do_syscall_64+0xf4/0x6b0
[   93.747651] [   T1160]        entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   93.748689] [   T1160] 
                          -> #0 (&q->elevator_lock){+.+.}-{4:4}:
[   93.750168] [   T1160]        __lock_acquire+0xe68/0x2490
[   93.751072] [   T1160]        lock_acquire+0x1b1/0x340
[   93.751959] [   T1160]        __mutex_lock+0x1a9/0x2550
[   93.752956] [   T1160]        elevator_change+0x197/0x500
[   93.753860] [   T1160]        elv_iosched_store+0x364/0x410
[   93.754775] [   T1160]        queue_attr_store+0x25f/0x3e0
[   93.755707] [   T1160]        kernfs_fop_write_iter+0x3d6/0x5e0
[   93.756710] [   T1160]        vfs_write+0x4b3/0xf30
[   93.757584] [   T1160]        ksys_write+0x112/0x250
[   93.758457] [   T1160]        do_syscall_64+0xf4/0x6b0
[   93.759338] [   T1160]        entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   93.760371] [   T1160] 
                          other info that might help us debug this:

[   93.762329] [   T1160] Chain exists of:
                            &q->elevator_lock --> fs_reclaim --> &q->q_usage_counter(io)#23

[   93.764766] [   T1160]  Possible unsafe locking scenario:

[   93.766282] [   T1160]        CPU0                    CPU1
[   93.767221] [   T1160]        ----                    ----
[   93.768156] [   T1160]   lock(&q->q_usage_counter(io)#23);
[   93.769075] [   T1160]                                lock(fs_reclaim);
[   93.770156] [   T1160]                                lock(&q->q_usage_counter(io)#23);
[   93.771410] [   T1160]   lock(&q->elevator_lock);
[   93.772249] [   T1160] 
                           *** DEADLOCK ***

[   93.773979] [   T1160] locks held by fio/1160: 6, on CPU#1:
[   93.774895] [   T1160]  #0: ffff888103714478 (sb_writers#4){.+.+}-{0:0}, at: ksys_write+0x112/0x250
[   93.776257] [   T1160]  #1: ffff88813617dc80 (&of->mutex#2){+.+.}-{4:4}, at: kernfs_fop_write_iter+0x257/0x5e0
[   93.777744] [   T1160]  #2: ffff88811cc1d2d8 (kn->active#79){.+.+}-{0:0}, at: kernfs_fop_write_iter+0x2ad/0x5e0
[   93.779244] [   T1160]  #3: ffff8881263b49c0 (&set->update_nr_hwq_lock){++++}-{4:4}, at: elv_iosched_store+0x283/0x410
[   93.780854] [   T1160]  #4: ffff88812f775d80 (&q->q_usage_counter(io)#23){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x12/0x20
[   93.782558] [   T1160]  #5: ffff88812f775db8 (&q->q_usage_counter(queue)#15){+.+.}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x12/0x20
[   93.784319] [   T1160] 
                          stack backtrace:
[   93.785619] [   T1160] CPU: 1 UID: 0 PID: 1160 Comm: fio Not tainted 7.4.0-rc5 #506 PREEMPT(full) 
[   93.786694] [   T1160] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-10.fc44 06/10/2025
[   93.787908] [   T1160] Call Trace:
[   93.788314] [   T1160]  <TASK>
[   93.788673] [   T1160]  dump_stack_lvl+0x6a/0x90
[   93.789253] [   T1160]  print_circular_bug.cold+0x189/0x1eb
[   93.789942] [   T1160]  check_noncircular+0x173/0x1a0
[   93.790543] [   T1160]  __lock_acquire+0xe68/0x2490
[   93.791140] [   T1160]  lock_acquire+0x1b1/0x340
[   93.791690] [   T1160]  ? elevator_change+0x197/0x500
[   93.792348] [   T1160]  ? __pfx___might_resched+0x10/0x10
[   93.793013] [   T1160]  ? __pfx___flush_work+0x10/0x10
[   93.793626] [   T1160]  __mutex_lock+0x1a9/0x2550
[   93.794213] [   T1160]  ? elevator_change+0x197/0x500
[   93.794813] [   T1160]  ? elevator_change+0x197/0x500
[   93.795440] [   T1160]  ? __pfx___mutex_lock+0x10/0x10
[   93.796072] [   T1160]  ? enable_work+0x156/0x200
[   93.796630] [   T1160]  ? enable_work+0x156/0x200
[   93.797205] [   T1160]  ? __pfx_enable_work+0x10/0x10
[   93.797806] [   T1160]  ? __pfx___might_resched+0x10/0x10
[   93.798479] [   T1160]  ? cancel_delayed_work_sync+0x85/0xa0
[   93.799167] [   T1160]  ? blk_mq_cancel_work_sync+0x102/0x2c0
[   93.799864] [   T1160]  ? elevator_change+0x197/0x500
[   93.800475] [   T1160]  elevator_change+0x197/0x500
[   93.801083] [   T1160]  elv_iosched_store+0x364/0x410
[   93.801684] [   T1160]  ? __pfx_elv_iosched_store+0x10/0x10
[   93.802358] [   T1160]  ? lock_acquire+0x1b1/0x340
[   93.802941] [   T1160]  ? kernfs_fop_write_iter+0x257/0x5e0
[   93.803600] [   T1160]  ? __pfx___might_resched+0x10/0x10
[   93.804265] [   T1160]  ? __pfx_sysfs_kf_write+0x10/0x10
[   93.804921] [   T1160]  queue_attr_store+0x25f/0x3e0
[   93.805512] [   T1160]  ? __pfx_queue_attr_store+0x10/0x10
[   93.806189] [   T1160]  ? lock_acquire+0x1b1/0x340
[   93.806757] [   T1160]  ? lock_acquire+0x1c1/0x340
[   93.807355] [   T1160]  ? find_held_lock+0x2b/0x80
[   93.807950] [   T1160]  ? sysfs_file_kobj+0xaf/0x1b0
[   93.808539] [   T1160]  ? lock_release+0x1b5/0x340
[   93.809133] [   T1160]  ? sysfs_file_kobj+0xb9/0x1b0
[   93.809740] [   T1160]  ? sysfs_kf_write+0x61/0x160
[   93.810344] [   T1160]  ? __pfx_queue_attr_store+0x10/0x10
[   93.811019] [   T1160]  kernfs_fop_write_iter+0x3d6/0x5e0
[   93.811658] [   T1160]  ? __pfx_kernfs_fop_write_iter+0x10/0x10
[   93.812387] [   T1160]  vfs_write+0x4b3/0xf30
[   93.812937] [   T1160]  ? __pfx_vfs_write+0x10/0x10
[   93.813516] [   T1160]  ? lock_acquire+0x1b1/0x340
[   93.814117] [   T1160]  ? __pfx_folio_remove_rmap_ptes+0x10/0x10
[   93.814963] [   T1160]  ? lock_release+0x1b5/0x340
[   93.815656] [   T1160]  ? find_held_lock+0x2b/0x80
[   93.816247] [   T1160]  ksys_write+0x112/0x250
[   93.816772] [   T1160]  ? __pfx_ksys_write+0x10/0x10
[   93.817390] [   T1160]  ? do_wp_page+0xe4e/0x36d0
[   93.817979] [   T1160]  ? rcu_is_watching+0x12/0xb0
[   93.818559] [   T1160]  do_syscall_64+0xf4/0x6b0
[   93.819120] [   T1160]  ? __pfx_do_wp_page+0x10/0x10
[   93.819709] [   T1160]  ? lock_acquire+0x1b1/0x340
[   93.820294] [   T1160]  ? __pfx_do_raw_spin_lock+0x10/0x10
[   93.820963] [   T1160]  ? __pfx_pte_write+0x10/0x10
[   93.821541] [   T1160]  ? __handle_mm_fault+0x14b3/0x20c0
[   93.822201] [   T1160]  ? __lock_acquire+0x54a/0x2490
[   93.822798] [   T1160]  ? __pfx___css_rstat_updated+0x10/0x10
[   93.823509] [   T1160]  ? lock_acquire+0x1b1/0x340
[   93.824101] [   T1160]  ? rcu_is_watching+0x12/0xb0
[   93.824681] [   T1160]  ? count_memcg_events+0x10f/0x4c0
[   93.825337] [   T1160]  ? find_held_lock+0x2b/0x80
[   93.825922] [   T1160]  ? rcu_read_unlock+0x17/0x60
[   93.826502] [   T1160]  ? lock_release+0x1b5/0x340
[   93.827092] [   T1160]  ? find_held_lock+0x2b/0x80
[   93.827662] [   T1160]  ? exc_page_fault+0x94/0x140
[   93.828265] [   T1160]  ? lock_release+0x1b5/0x340
[   93.828841] [   T1160]  ? rcu_is_watching+0x12/0xb0
[   93.829422] [   T1160]  ? do_syscall_64+0x2d/0x6b0
[   93.830023] [   T1160]  ? trace_hardirqs_off_finish+0x139/0x180
[   93.830747] [   T1160]  ? lockdep_hardirqs_off+0xaf/0xf0
[   93.831388] [   T1160]  ? do_syscall_64+0x60/0x6b0
[   93.831981] [   T1160]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   93.832692] [   T1160] RIP: 0033:0x7fc8a2d75e32
[   93.833244] [   T1160] Code: 08 0f 85 91 41 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 f3 0f 1e fa 55 bf 01 00
[   93.835614] [   T1160] RSP: 002b:00007ffde4e5cdb8 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
[   93.836648] [   T1160] RAX: ffffffffffffffda RBX: 0000000030c56430 RCX: 00007fc8a2d75e32
[   93.837630] [   T1160] RDX: 0000000000000004 RSI: 0000000030cb1a90 RDI: 0000000000000007
[   93.838602] [   T1160] RBP: 00007ffde4e5cde0 R08: 0000000000000000 R09: 0000000000000000
[   93.839598] [   T1160] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
[   93.840574] [   T1160] R13: 0000000000000004 R14: 0000000030cb1a90 R15: 0000000000000000
[   93.841557] [   T1160]  </TASK>
[  155.641594] [   T1388] block nbd0: NBD_DISCONNECT
[  155.642118] [   T1388] block nbd0: Disconnected due to user request.
[  155.644143] [   T1388] block nbd0: shutting down sockets
