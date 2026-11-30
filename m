Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044440;
	b=SJY6b6IGqpq0zT50qST8KWqJoTXSARiX6JADraxhqBSxlgRe/edE6e09KlS6w7uWuOF7
	 /d+wckmaz3r9IuxNo79l7b25/DwjNsv2BtnYI+7LPqbqFKkzQ4WbUPhG1Hb1PGmhR8fJt
	 hkuSFBxx6s8x/697Lealzv51W/CAYGg4CFuNS8fwjjXSE39geih1zFwjQWLk2WsZB7gFT
	 2xzXcEH7PQkQs6iTaOMkxptmIN3LIuJFDux98tLI6yFjcqKKhFJvaIdtk+C3L1Af/+Dd+
	 E2XX31OPTRy/gbzUPE7DwBdDU72vgf8AGwrbgFQ3HHWJBksBvH8+7tPZIleYoBoaRBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044440;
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
	bh=2HXkhRUHlTU+wMii4Q4BwMarj+F+YKWYT9Sc8Yf2MaU=;
	b=Me+mnu8B9zfTXmDBxrkyd1Y20TYkfgbsexnk+mAEuMZDv/hh7F7XzcRKcjhEdZUjfI3l
	 tliqV6RtBp5bsYuqWAzYs+0nlMfK7/e5iDk2UcpPW0jOavnWd9jtRhYlmxZwauWvvakr/
	 r8g2OyvBsFKBzkFZLuuj1gGGqJ0Cm/aJ5aCV1YUrAQyEhG32KWZ8oyQ979Y973NXdCAMN
	 VZ+d6+b/hdW7XRFOk39Mcnz0kd+ktUzbmbgNIC54YkOKllMfo7pE6Q9QIrdVLlXclHs/R
	 uQraCl5oOCuNV3Xl+lWo4cmSgCsF69uEYJkolyTBYPTL98thGSwdrqfeE6mniCtGppw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FXiNi4Il;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vhmJy3Ua;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42189606A331
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 13:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42189606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FXiNi4Il;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vhmJy3Ua
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796044448; x=1827580448;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ChuZtQUylQiXULN1n/H+ZonMhJvQN2UcY1hdhQ9dl78=;
  b=FXiNi4IlKRUKyQkNFJcdhBl1XuIyn1JKaNXf4MIb2nddQ7FtxVGKENhk
   4GzeYio2eULP1hD8yFGbAj3xJpOTYTpXPqNQuKNA3vHbENC4FsC5nZ1z1
   73AHgdG5MAcTu5K9jsi63RZhiorqmW96YBr3/UkDc47rofBkJ01VCWMQ6
   hvG56zw0aU3TIMP2+ca7l3ykkYMADVaQxN8oyeYbT8wlljkiJWF6yCel1
   XT8WJ/TvxrjLfFWqHrvwN8dqdXqRuI1glrA9OXs+nCXmAElXH9QBANegB
   UKRFLYp4B9Yi8EOs1a3HfsRvOz9/tTTWIUAGzsmcdtUpW/wv/f3A2rz+l
   g==;
X-CSE-ConnectionGUID: pjMsJWkiRPeTEs9EgmfLnA==
X-CSE-MsgGUID: 5iZZ1V//QCiJM9RBlXpMRw==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157856028"
Received: from mail-westus3azon11012046.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.46])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 21:14:08 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/fimRB//dOh9LGPKd5muldMPYSZRl9j8ZEp9IBc6RafhC1eRDTOSCVjKz9EDz1x8O1A/aiKkNJ9VfKkejpVqlvVRhZSAVm8WVAHibqK7iPzLZoqi7SYDCDR6eqmEA1xyJIJMEp4F8kfC5+5fncj4D+eZBY4wU7sSCHrxZ2MmbUO1YAv8VbR7mYQ9q5tLs1W9lL7FdvIMnNWx8aeWA23OXfp9BsF8LRKSXOT+jh2LHtgZ7VPoP0B2SSY9EJPe5nDEumUdfuClDxO2y4A4F7M4Ri4SFMFN2PG7f/l/OzVuB9F+tg15oLsamTN6t348+3qRs/o7RbL78DhOqpNLPrkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2HXkhRUHlTU+wMii4Q4BwMarj+F+YKWYT9Sc8Yf2MaU=;
 b=n9L5TD5yjQZR7C2bcJYGX3rZ24kbTXnv5h8Q1m0nU8ARiuv076XCaDsRZFPSsMcebeOj8fbsw8B4LFZaClET6ds2SOgETSG0aMqSB3eY81EBPU9PxTO0as9n2wvMrLXg80sY/V8WvfNL7NUNrO4MrDiNgqLN4zlzSJiUPmVSiWHEItdZ9020lLM7IGAKcDS4SDkc2hW4mDICRkPzG/UL9ffUuumxOazwjmwfCZslGF1HTCMURgfM/2m1tcwtNw+HuM19NPi9Ko/mhsz7lg8iZrp0Tmm0nNk7OWf2H2SBDe0DPzpaB4e3jMhZOz45sGstJEwb7tENV5DdkpPOxrPeJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2HXkhRUHlTU+wMii4Q4BwMarj+F+YKWYT9Sc8Yf2MaU=;
 b=vhmJy3Ua1d7YrXVvDQuyLOKxUTCXuqmVFoKNswtYoCSxM5swGNuYlPQYXlHgyjJzxX8DnNadv6biu4gTCYjhYEE0KkwpbWd9DzOwjorzEtyHOiu7Vv+8FIbcagyZWPZjtVYZa29/UU2YsfV8NxTswftaZ7RjL+E/hdPSwjyQdtU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH0PR04MB9877.namprd04.prod.outlook.com
 (2603:10b6:510:38e::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:13:57 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:13:57 +0000
Date: Mon, 30 Nov 2026 22:13:51 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Subject: Re: [PATCH blktests] check: avoid double calls of the cleanup
 function
Message-ID: <aw12gv5FV4R9EfMw@shinmob>
References: <20261123074217.1446119-1-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123074217.1446119-1-shinichiro.kawasaki@wdc.com>
X-ClientProxiedBy: TYCP286CA0241.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:456::6) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PH0PR04MB9877:EE_
X-MS-Office365-Filtering-Correlation-Id: 70e76262-5e1d-4c82-9058-08df4ee3cac6
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|19092799006|10067099003|56012099006|11063799006|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	oR1qyDmizaPpAlRe9OE543OG812kpH7Jgjm964WDrGIKSVHD0u40qui03d7c+e+ovbFhaO2kOBNOs+DdLtbTGZCyXsqb1zyGXGRoUQDguMmhlBGs7Occ1z2megPO7VC5qTZYtofnar1unxyr2vN5VTSaVUUAMETVGzgzo76crww0PYa2ySdFm67M2NlU1bAsDmeH08KSEg/jN0n1TQGPrql+hX3Ik8TTJD2UNjAy4HsoU6OIktDotmCXFA9C6Z5cWFsCfbnnz1OjTt/7sglBcuQUoHvTaxGeSME3mF6hDZHLJu/d3gGok4nM2JycWb8TfKxcc6VLFGOBa8TfcGBmLvORamLHdx09P2XmCTvVm/BCc/6wKBuLUJqFD9zSI4eBBXN4j4EdV/FGEK1Kxa+yRJOvz1DAlmJIrK5WdR1VIRilswRN6rNF4JevIEU0ZlinFozCVYox4BxFnaUn3LjZyR9cgvDHGCRKvyMMf6FEU0WIVRmWhFw49GdMHm5Yh2a6BV3qLJkikroP/nnsBQsBpV69TrGYR5h0APm1slsbWmOK2JZJ5muvy5qb4ifwXs3FxprV6UUFtZNaGGXI5e6VvJD1YrV+kiQ9wfSlCxtOh3T3is/Jbc3NAQa6knWdE2u4EMeAb+BTOUguJPSYGwkGG7bWcoYdS/gTtqtunoRp5tU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wNuuu/NRV1wTX4wSG+/LT1Yo4pdjhyN3M57pOuy8Xwb7mPVoVKT2FN+JI8Ed?=
 =?us-ascii?Q?SO6vHP4OOE8H94S8KT98R82Zwc+f04gNhnaZZ50tL3Jslc9AKoKZ7LyTb+xY?=
 =?us-ascii?Q?7r9Q4FuGC1Vh9yzTtDoksS5XnIdsaO6DwSo8lRfmvA++FfFQQO0zhp0QBewX?=
 =?us-ascii?Q?yAHQPag+rn8iCg8js2t8YhZz8UJkF1U3TXBtbHco7rRrrw1kfvyJ4MtKbJvT?=
 =?us-ascii?Q?frLFyxsQ5gaMJmeRmQG5RDZaYPS7iQljPAshVQKNitfekXFzeKRMY8HCUnhn?=
 =?us-ascii?Q?gO9FVeykCrFZ1JJaf2qW0y6xPwTLL7H9YGYrtE94exONYetdwC80rpjsnM54?=
 =?us-ascii?Q?QDAnfaAgfdOL9iCCbEbbqtimFntbpmxyN5G5jVgaTcmvh9BMO+UlyG59/LF5?=
 =?us-ascii?Q?M2e+PDeQCtwgK3nquy3NLH5xrsa8HZcs7WQ7wLueFDYKmf0XAU8yz4armRgr?=
 =?us-ascii?Q?wNrHYZ9vQbLkQWccGLcTnsF5JbA/os8Z1n6+JLKDILlitQlRfjjZtS7GdRQS?=
 =?us-ascii?Q?WfvTxePrapHIc/w0p5gxe8Sl5T6IFG8jwWMvuCBu95uDEWWPPLYziB5ru1p2?=
 =?us-ascii?Q?Ln81BmWOi5cwhk1Q+bkMEu5s01ykVMAI/ACPHRXnb6lcDJpDV0PRydanEBGm?=
 =?us-ascii?Q?gsHAvnv+ilr82EG+AwHfquHUxigNTn+4MMe23EbGPi38tkYOvIG1fZF+PoQI?=
 =?us-ascii?Q?1wcogTb+xMaKZR7NF2CplaFk+QA0Dqu0xslNdEl3FlgdGWzU4EK/cMTttCWS?=
 =?us-ascii?Q?ldw2CCCq/tGUIQXnHm7+VP8Ikn0Tx5J0jw0a2/xKf2/ezgpcJlRBkiTBlU43?=
 =?us-ascii?Q?DMDFZEfmMGAnKWEukAi1ZoCdby7KqQf9MagOQucWkWatcmu/7VSmNy9kDA0n?=
 =?us-ascii?Q?7ycub9azjSQPdCkqmbokg0LsAem1v6cFoHgTIT5/RpHFnL4o0ycvMsnUaOQG?=
 =?us-ascii?Q?yDoH0O/S8dObeKwFRvDAShY7XO0BtiH79Q9jUu/xRf0+/cw/hF+NfCf/3c/m?=
 =?us-ascii?Q?B6034zg01b1F/7KKW1XBqGEUe5d0qjDIXsP8AjCnqe7lht+alLEoEsJ6huOm?=
 =?us-ascii?Q?4XJQFWbTAIFQUjVBEWd/9ZZqYocWZ/gQTIfEFbtX2g4sq9rxhfbepGqcaVc/?=
 =?us-ascii?Q?yHUX9w8//wov7QjWARTcNTtYXjU1IFS/w+thnjXdg+x7rZgsWvP1F0iFhHuN?=
 =?us-ascii?Q?B1vvm+kJl6Qf6XL/HDHvcwrcs+WTJn6QnGx8ERF/HYjtwZncih/YxgbfW201?=
 =?us-ascii?Q?ruvfxogohgQdq3wOoQC0nWBEF6XCxZ5TmLLlKD3ikVXyy6us1aEwiHXGNG7+?=
 =?us-ascii?Q?VqfhhEJEP0D7uNvnQbjAx/99jGQVhulujoTk6EsOyks+o9I40DuTOQvmQDBt?=
 =?us-ascii?Q?lzBDyBb4I4ow5UGunQNiV0K6EMmlaU+UORZGGkGhL7kGizb1OAlpgcgzfefM?=
 =?us-ascii?Q?rH4J7pSyhcXMqGudX364wmFIbYmjYG/9bhVY7af9fWDiUQ8MLkUlC+8C6FoH?=
 =?us-ascii?Q?ukD0S3EsDy/dWo79ICoXya1F7sup0W2tjj1pm7Wr5DGDG21z7ypGsTQrEn94?=
 =?us-ascii?Q?1TTc9RSszLyA5IM0q5WxhoUaBHdRwVM/RbqCf1whaQl6to751lpLxgaFy+TQ?=
 =?us-ascii?Q?Ieo2ZQbFHcDzp1kX3vK380VP6J2vGca643ZsNU8/bMME95M51a24hR9/ZQ/y?=
 =?us-ascii?Q?wZJbGmwpACWhKMG3bZJ1Q7w1VWg24VJ/jf/pTU4jhoCVoqbgfkWvfVb2UU0+?=
 =?us-ascii?Q?bohMl4OtSZI0H0CnL6TwWWcYtMuy2BE=3D?=
X-Exchange-RoutingPolicyChecked:
	MHHtnxYc0nNePUdZGk2nPYxU121g2cxcMLS02ZksvWGZr/ksLjY7xQICi+V+c8hysft5SXr2qxn7C29hq8K64BfCq5Jhub5zs6nWYARQtdYgFcmLxFFSn0WO5fYdN6+3kWzOBKEVAHlDazhn4ifIMwkLtZYWGKy73lmaRhQ8Dze34Qk12Yir5QsMm1fMwpan0f0M0qTmwWXePUwffakIyMoaI5sU2u3yBuMA+NQAnVDdO28ajQImMrOB1TUz7qY2WmSIQw02wKB7hyuFgFnZRRMxYDKU0AIScpMTWTRbGCuqhoKWuYKcr+koh8KQDViA40us0ddHPhgB4GT2ma9UdQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	pZqQOH4DuglWY0YktaFnRR3DfH1wjYcYEsCj5P4l6KLjCBwobwIx+HTq7tQtj9efLLEbRAJQ/+8SVSlfmZ6h8DP9iuf0I6NjYqYqXKIzsz0fQA08Kqs/uVtX50HQ5pPywuYXRcICb7vgz9mzyEZbUgP7aJiBHAfDHb8FaONiA4IT76g1cjZuaZqedlsKyxpwS1lxlXudAk9n/KRzO86cYzpxMQhdEzPZDnfFsvPbTmgfXaVM5MynxdRgli95j+wLIXa2T4mzvl6ke9ZT45pxIyMCn0EKc498oBuQZ1Z7ynlM7geEp6XqWDjuGHfMT1ZNM8mhCn2nvevwhK8e5lfSF2Xowg+t1h8Jd8S0DpvnseKB44VJ9w/eglvMyrHA6GYJEXCRiBpMfwvDr8hHatkkwKM2A6yk/pvuCAz0eqEYuw9kdlg/7Updx0JucDqTDYvs/IESi4hhEkhiCIOPGHD2GedLkqyDAD0KC5UI1yh8HX16hAoOFm9VrTf726bem449EOCM1/NX61MvQPP+FjpA5+X/Na1nebnrcBPR15Sf6kq4cfZCtTC36abksIFPrhrlJk1PHEa2R5KBMU4+BmveX8ekLvwEeO+DL7riwbt8esLv4LtEKZtx1rhVe7fyZmXK
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70e76262-5e1d-4c82-9058-08df4ee3cac6
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:13:57.7795
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kM61BL4u5rZh1KfrTtbuyVpwnyFWG5CcMpr7MX8sbhKODeTuCkTLEw1kiIm7AbIP7P7EhHY5R6iqaKUDSGL6qns4RgF5b2T2Dh9C8JU7ob8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR04MB9877

On Nov 23, 2026 / 16:42, Shin'ichiro Kawasaki wrote:
> Since the commit e25f27939668, the registered cleanup function is called
> twice: once from the explicit _cleanup() call in _call_test(), and once
> more from the EXIT trap when the test subshell exits. At the second
> call, TMPDIR has already been removed and unset, and the output is no
> longer redirected to the test output file.
> 
> This was unnoticed because existing cleanup functions work fine at the
> second call. However, the cleanup function of the new test case added by
> GitHub PR 260 does not work well. It refers to TMPDIR to stop the nbd
> server, and the second call prints the error messages below:
> 
>      cat: /nbd.pid: No such file or directory
>      tests/nbd/rc: line 87: kill: `': not a pid or valid job spec
> 
> Avoid the second call by unsetting TEST_CLEANUP after calling it.
> 
> Link: https://github.com/linux-blktests/blktests/pull/260
> Fixes: e25f27939668 ("check: Add the ability to call a cleanup function after a test ends")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

FYI, I applied the patch.
