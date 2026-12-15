Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331742;
	b=eeNly6GlOL8mTy3IBPphFdYQxU0e45vwIdpShMRbFqnnr/57SnmQ569EEqPHtMtcBTNv
	 Vt3msI1xeEGFy1X9BoiRnyRRDbKIQ4APVJvKU/KIiz8fdPfk5K1SlojNi5k7RsYL6KV+4
	 YcjzF8gNvcp0dMOj9u9NABOLybQ9O6XVo+Y8d3SuLSqPMUFkksr2vPlkSBjt5qGLaOkMO
	 F19CIkXYhFc11X2BcNFMag6aAyfSAwto7lho0sbHbBv+LxI5/7qzfTcGRezyLXa/w6ij+
	 SdcSWPH0eXlCwVi/rm93QXyqpvYNUVsQNxBpS7sbwt+LlW8Mvb3AhLPORxjFyQtH0ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331742;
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
	bh=Lm0SfJBdbUec2zEOQkelw0WYIu4sjDMUhIINzaAJM58=;
	b=tyX2NLwBFrlvFMS26Skwygd+C5gGfsG788BVvhB/txz3/drOIVTJAJe8wWmYKLfyYvPx
	 BhPxWq8hE1Sc29SiUkkDTmjZ/JukICgT3sj8Kqk4lf3a22Xbgpf4bIRXgJi9iIzN4lmAY
	 tvYtTdX2txu2xZaSXbg/ottz/Xu4OV5v3Eu43WTK5tAkDf07UapRga1ym23cl4M2dKMH/
	 X7Djnk62LzqiQbWOK3JiPoNFazMrNdFTWBrs3vKCsdH0Be+n+gAbytkvcQFzLKFgJPVH4
	 yHx1jvXAOB/bp2MRX35xmgEGPw4msF4sA0onqZKxZZQAAYZiaEBCZeh3WnZvj1wpNkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kWeqC1hy;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zRqSvahd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B106606A327
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B106606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kWeqC1hy;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zRqSvahd
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797331741; x=1828867741;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=3gSZjde4Ts+S0BnCdxmQ2nIBE+tBhg9rq1OQkO3DU74=;
  b=kWeqC1hy7so1Bzv2gBj/24C5jOSa+1RjqFAtEad/sNV+ZGiNlgZ34rA0
   NTpWTqEhXTNEsuPxlL/YZOLW9Kzmfjad/HC0ocjcH6xdYpajmARvdBPjp
   02MEvzYsLmMTfZ1TNfNWnwBNZN/sLPG/4O1SKFV5rAWqbiwkiR9a28ivg
   snBxdg6M2So5AsKdDqJQSeXHncG+SKoUm8No3JMdZyZP+bi92GZ1O+K36
   FRLBomaTk8zd9yclQk8MFmReBCoOgMZTtHkClbCVYCZt6M2++JOe7rpf0
   UNF/ztmiNJ1fVZSHekX9ITYHax53QtRUr2gPwlJ8Z0YTHF4M8y2DCSx03
   Q==;
X-CSE-ConnectionGUID: asZ6LmmDSoumVOBcRsSIiw==
X-CSE-MsgGUID: 7qgkV6/2RX2XbA3T/VYhAw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="164375206"
Received: from mail-westcentralusazon11013024.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.24])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:48:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YmBOOzjdoi5fOvXR5P4wi1zbm0JkrZhxrIJWLuse+pVkzEkYu5l9y1aIE3Qe0c+ogtCg8BKTlS/kptqWnp7b2DLgtd48ezc3xCa2FaIY3czWc128TZFznzE3/Oqjjd54YpHR00ImHdaxTaFOuWRmyi9hneXRU9wbghCGxozWVAXjiJpiXFicM8fDoox0pYqF2Xa4ghKc+jGCkDvCzgnw8M653+phKdLyoC+VI3V1iuZhqIf5N5jLzdHa2vlcx9PBB2Rmvs/IRLETQfyIyspJPAHNWBEilqeg3rEqP5V4B4Wp6GIvNs4nqy21lWrwuoJdFo1xbCASlNdTMFdmWq5+Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lm0SfJBdbUec2zEOQkelw0WYIu4sjDMUhIINzaAJM58=;
 b=vrC1cNksrMtnABg3hGeJ/L2e55Z6ofYYQZtRWN42wPyRMP1gF9Q4c3TZKfJkjmyhzCnjZu6PUD4spb/dNfL+cCidJbOeAh+C6ikRFI+VE+NBiprmPYw7YNowqUPUvLRxGUvjiZjgNId4HKkcXEngVmKv1/gjYasb88SMv6soYJpYxnXIHTUumZgRiSI3HxmjovtRZuXdUo6COFXLWfdsmOqWpV75tKC5Zi7PI2X3v5E83FEP+e7P+nr/+sSwmBwClW314+teYXAoA2SlnFYKThHlx8kd+FvZ6enG2DR+4SaAATQM7XUHPl9r7weY0eVdVmP0GxP2OOYTx5/iZeBUeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lm0SfJBdbUec2zEOQkelw0WYIu4sjDMUhIINzaAJM58=;
 b=zRqSvahd/0HS/6KOigyjELOw6lWHmXBx4DfvQ1GDTifxsSZmGH8F6Mmv2XqbtBGtOzFboWSdMA88VDiD+FYb1PejQhSjWrE6Qphq0PuaZe2xAxWp29LCUv0oLgmRkFIHwoP8b7zVj4WtkwHFbUEjVatlU1zRRDaTZLjzAi2ha78=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by DS0PR04MB8599.namprd04.prod.outlook.com
 (2603:10b6:8:128::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:48:53 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:48:52 +0000
Date: Tue, 15 Dec 2026 19:48:46 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Damien Le Moal <dlemoal@kernel.org>, Chaitanya Kulkarni <chaitanyak@nvidia.com>, 
	Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH blktests 0/5] blktrace: Add tests for blktrace's ioprio
 tracing
Message-ID: <ayEXdSTGCxrsXogO@shinmob>
References: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TYZPR06CA0022.apcprd06.prod.outlook.com
 (2603:1096:405:19d::28) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|DS0PR04MB8599:EE_
X-MS-Office365-Filtering-Correlation-Id: 512a1bf0-fc18-4a9e-c801-08df5a99026d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|376014|23010399003|1800799024|10067099003|11063799006|56012099006|261009221227099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	aiUZk7AUw5KcWqgMXNPaa7nDg//gNDrw5xGvOBsbPwZkcuEJpYVIkBqyacKqBi2uarlq+Gniyt9Y6cNjE+HnCShkn9tlcI0FnsSE4MbGO9D4LETCOF4JsvsPE9l53nEg7PL+40pbBYpmkI6+Wpvf+AgPLzhAMIZxeEaHxN5dV+NaPbDTqGGOnvtCMathFplE03C0X13xhTrQRTpaKS431+/zj9O3Bldk67vDzSpgBb3txuxXfPG+njHQKA40yUvde+KRpIwAtCB1+V8D19qkeEVGlzb2RsP0CY0tjXyy+Sue0gjN912hRUw8UlCY96nmsKNbWUtwCzclLgZCZTFQOPddwk8dpDVow/DV5+HYfluaSYXJYFUIlSJORrZZalbln2Ko9AJnuRXl6s2dakvKi8ME0lTyV6gSfask2SS7Ohxx3OmhRmsk1JcXRRkiZC/NYShCLCrxjVXrVvKAOIfyEaaqDP5uJ6ZOtw/zXeM2Y/611azhLlXt2pcXRLm1k37z2zRw4bUIC+RFBvniYpyW9wDjHsWqKFF8xNB61pWQX61gmNeOkQTv7Es3Yt7bwx7Km60O0vQ0Z829gegnx13mRVuQXz9SIzVqItO2PfisalQMqv/dv4VyIHI1fAgMBzqg
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(23010399003)(1800799024)(10067099003)(11063799006)(56012099006)(261009221227099003)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xxYRdYrbT7j4QixQA1knzMJliSiSU24+NzFfEAwScg7S0yBAs55u1CRbOKkz?=
 =?us-ascii?Q?xvmRlliHiU+1HOXZDEbEJtMho+Mu8ovEuE1NXp3eYlCo3+iuQZ8fGxox4NpO?=
 =?us-ascii?Q?4efUpPaX22FDCwJmYautryXla4dgmwp5dfBkpQlIFuGL2jYQggrpfCGL2kyf?=
 =?us-ascii?Q?35wNkCDmtP8vSYa5av2Y0+rXHNVrqmPaJcTMrcHxCRR7IVLCvuCy2KimjTqX?=
 =?us-ascii?Q?czQNXKXWQwWwmgRxLqWQkstg+6hXNKrsrNMZCETUQ0O1jKvvdRC9wtmPjjHi?=
 =?us-ascii?Q?0m3qcTyqWuOuPRjiPNc3TLKPI3p5v/kEwBE9etkc6OZ30ZwCIgTp2S37nlsJ?=
 =?us-ascii?Q?uiiX+h6HDG68Hx2oIUN8zqayhhHgY8GJq5QCcAHsbl5meau3J9rlJInRaDvu?=
 =?us-ascii?Q?AFTCkvLYm6aiTs0eLdyscpBewEKUnyPUy94D5u5nH3noNxy1xLUAfqeqU+l7?=
 =?us-ascii?Q?VKGGARFcVx0htSamCwPhPzgIEh0lnIAEnpnjAn6nTpSYSXvfl93G5NWoDWwn?=
 =?us-ascii?Q?eLqHDypLonOUjfu5p7bHLQ3jafymdXCX8X9TsZc5vCtoiQR8H9WiJEF+yD0k?=
 =?us-ascii?Q?mbukYqh0lWAJcn3p+R0U4pAvki2+Dzl3UHEA2l2K6XVKOnWAC2n/vlTVmU0e?=
 =?us-ascii?Q?be4HLI2QNNGNGGtN3XGcRPrMH9TSgJXp7FW7v+v5EMftiMO/lV7d4avZMkK7?=
 =?us-ascii?Q?x1HQ9uyyghgm0Y5DSQqMGyIeqhlat8X+BH7ZWy+/AKT6w7oblVGtqdFEEp+O?=
 =?us-ascii?Q?iyQky7OLyFSgvS+FRSlxTu36OdXuyo9e8GWo9Kjpk+H7T3gX20eg1QTvd2nK?=
 =?us-ascii?Q?BQd26ZqSIV/cOCpb001BLaLhB34qImsX0cVd/gWpSRrpq1jUUscIesGmvsm+?=
 =?us-ascii?Q?JrOFMSKnrXK29aeowD//1bQ5TWKY5q/8a3sXgs7HGcCkJIMYZJWw5a2bt0e2?=
 =?us-ascii?Q?UuXOZDYH52ot6UTncNT2qKvmAPKjpvcDYW8C/tV+SKjuN0Wam9Quj55pBR7M?=
 =?us-ascii?Q?91EhrKQmaD7vSgWU2U4Lf/DncgsCIJcHpI5zjeJLhG5+nD2SOa8/tddRxXND?=
 =?us-ascii?Q?e2x7Si2/jx7nP2csh69iKLsXs1BsYlp04g+wsuNOooloJofHYXBUHzWpyZbc?=
 =?us-ascii?Q?5fsEVxCyjl96nQN/baDr+a+wY12d8/MREgknGaE+A1taDaR7D2T1qkOVCPfS?=
 =?us-ascii?Q?KhCHP+wf/B0+dMRdnwmUoAInsGusgpx1RzsX6CzVAAon4G3mXsAaxc0FOBr/?=
 =?us-ascii?Q?R++SNH8NyDQTdhDfOVhQKB5eFUcDmwJEv2Gq2Ib0BCthCw3UbpHfZhQh1o0T?=
 =?us-ascii?Q?QkC3u2q/D1BjvdpG5mYCuRmnB20enikyPj9sJGHurmMvGjbXjlkhK4C6NsQu?=
 =?us-ascii?Q?362Xxgf5cAlKNKygePBoJi8F3EEuBFVgTcgwV9mAtNJkFp6JkPF78LtdffeW?=
 =?us-ascii?Q?o+K30RaqlVmaNXDzLUN9aDNFKUz6Ua7ECyXRf5FRCN+2RLaqQcJLUIqpteO1?=
 =?us-ascii?Q?z/cOI+WWjgoLvNlHft9Zl+Wzyj54kHd2XrfCWBmpcClXco3q55L2KqbFKr9I?=
 =?us-ascii?Q?psLHUVEr3CqQdCRrKEmWGncMQymmac4FFxwYAcwRb0/fiKLOqcRMdjfHh6nl?=
 =?us-ascii?Q?vdcAWEnx4FnZt0Lu8xhUGmXD1G/byb+kJkN16XKvAuhfb576HCywvhDBPGQd?=
 =?us-ascii?Q?/PuSsev0SPBPKp0iOUIJcWKdO/2RYcQIHcI0Jk3SdBD3lBX4XyLZDtZfyGzy?=
 =?us-ascii?Q?Qx1sMsBKu9LvpABDoRmFy47MzJ6NBLg=3D?=
X-Exchange-RoutingPolicyChecked:
	ekjHXPaT6uKJ1lHJEM/ojP5Q5Cu2AkAiy70goQ5dFnhDIS4mmy/YDVMqjyotIawiKo2QSJXO1vu+CQRRGclpQhxbqAidvGeEHsRSZoyyvz3EARmTw+0gtKjyy5XyuJDNiwHfV52qgQNtOC9S9qTgabgZUYbBUs8XnOfG+nw1P03BeOUAH0bzKBmiDxTgGQbraIMNMab9ZAzGdwQ1STnXHy+tzmS5htR9CFZpBBULwRIY8o4e+JvZMItPKU8Rg1ydm33D7L3qmUnVs/YyY967waFmZGuObcHrsC9gYp5Txp6gQWMYgX6gSHCGIvLnmx5vRwaQ8TGsPX9NqcO/ILgYMw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VwQQefR3Q8x2XiikApNYoVWcfBQLOPVDSTUo2fUzhu3i6s5dFLgT14lyc53grtaCKqjlghp5jD722HUDYl9Gej03hyUl8zj+2EbqoTR7r5AIKN8WxCO2Xq9nPYGOhc4kgfyVUe/GnEze3tOaNLmm6gz2oQvrp+DO++cXJOb+Cnu7NnX6HnjbROx8clpP6/BPIwP1HAbds2CCeW1+ODOFonsiNuvJmtZaK+HopCowfa4UEMVSyvXbSww2OIyZ+mhwddizsVh/T4Yvq6JTDwU3iQooAvARZEjfK7wYYaRA22A/3gfuOVnraayCA0MMsesaaUvSub/3sqJVEjQfgGGR5vtuufNqPPl9sAHFOQAZuXs34+hwW/er+6iVDP0JFE2ynwv9p4AQRsUkoh4ovyq+igr4mBvBZwSOzbVfKAGJVndOCBNueChJr4TYBqyXKsXWXIbG81bMtZiU0L3t8DJy5+FWNaF1ca2jvnRz59dtWMDITCe69rLddliD84/T5zw1JXPmgG2F2zP0clNmqSy7nX8ZaLoKTQeJaoRBwW9EB6TMYeryyfqMRkEoehguW7tWHgXKtoiOedv/L8RT+dvPqmHiOJS66wJDMOmBafw/qGP9Jn30rLN80QeiB4q0Ecdn
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 512a1bf0-fc18-4a9e-c801-08df5a99026d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:48:52.8271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xAddSagasMRXIRazxrHSf57FqwR6yA09YllPaJmdYgq/Zb/RNmc+9eEa6ByYNVvUs0Z9nRnVa29D7QuI54ritBdR9ti7sNQlsTOhvvQ1C0I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR04MB8599

On Nov 24, 2026 / 14:50, Johannes Thumshirn wrote:
> Add test cases for blktrace's ioprio tracing.
> 
> The kernel part can be found here:
> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
> 
> The user-space part here:
> https://lore.kernel.org/linux-block/20261124134602.153239-1-johannes.thumshirn@wdc.com/

Johaness, thank you for this series, and sorry for my slow response. I ran the
new test cases using the code set above, and the test results were good.

Overall, the blktests patches look good from code review point of view also. I
made some minor comments on some of the patches.

Another nit comment common for all patches in the series is usage of long
options. I recommend to use long options over short options for readability and
stability. For example, I suggest the changes blow:

  grep -v               -> grep --invert-match
  awk -v                -> awk --assign
  blkparse -q -D x -i y -> blkparse --quiet --input-directory=x --input=y

These changes will makes lines longer and sometimes makes the script bloat,
though. Then there is no need to be strict. I think these change make sense
for some of the options in the patches.
