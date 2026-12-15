Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330667;
	b=tN63RizLaOiTtu3VS8D1D/wEPsGRlrh09OfblqceOXBsIusHNQ8uGIDzfuIhmgE2+lLR
	 iIu5AbJzdwG9nkTh9PFSXO4XjhMT/zBgblfTi4qI6492AccFJlQBiKxhZNlsodAr8AkTi
	 BMK1+GZ9DEbva4zIhQq9iMPfYtLVyErd1hJZO8Q6DtPrWdZ8ji9RVb5srIlQcklbfU+BA
	 11mkxtT1LLjc8Vn5xKt60G/68zYeInXmCbxQql7Yzn4xKtN1pJSZv3Hd09efY2i6Wy33Y
	 91tIavDmIJT4i8lUsH5N/fLw7XANIZLSTGphkd1iHFD6dQ1c5UzcNF2zu/nsau5vOkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330667;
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
	bh=Iv3yEjp0/Y5HrXH0E+P/gPHXjnqXKBbhdRB0tbh+WGE=;
	b=oWotUCfmCcTZTVq8QC7n0BwN+7mWAqBH+MfOh/tVLJD6DD+yiG9rQJNiGKJK/qkpQP+w
	 +6C/WQX7CCb7DJ3Rbfq4A9p+nk3faVgnxyGwxTV6EPVs3x1ld0Rsni+lE0waJ52NmVZOH
	 PhNUjU5JfvTQxrDjaD5OvAZWbiaa4sjn2YmbbgBc6eRq4mjQg1gyhkNdY3KOlu0I9qXK2
	 hK5NwEZ9/a0cqspl+4hgHMDmu7SiA5x6ioUsIFCgmY9xsvwoSZcwPuKu16+umxSebTxH/
	 pDWq4lwOyskPCv1dpPbzNbriUWloXhgu+bup8PuBVmx49E1/mz/QA14FM1Fcrdka4MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RrbtGWgc;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Tji0AXdG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DD1606A322
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RrbtGWgc;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Tji0AXdG
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797330666; x=1828866666;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=mHpTyT30K/vMApkhuUSmK5yvXrGrSX4V0gm7WnzluYA=;
  b=RrbtGWgcWxh1198HfgqWZ0Evxa5f6QLB6iUK+9heZ1BCiZ06S0c2+UH5
   0upGT4lNbOIa92Z4EK/I2OwmIgodYxc2L7u8mDGateZQBybzzkGSfHVPg
   /3RS/if7zhLpn/Y4IwOUy7X9YF7L5oFSM4r9YZ74pE2XPsw5RDU4xgne5
   8hW/rW0LdIfJccF1OyODDe+nDn9d3bR+wVt3z1ICSZHK1xINQMIbLYXsi
   ssAnYxHaqhQ/bCQMjOMTQae0UDy2qP3M1AMPTWQTZOI3UwKDx5FI76LRI
   H3cvJUTf4OS6/2wpv2D5th0UyZr4ZeG8vxXX8+EKRxlVRtznrk9sK/UEH
   Q==;
X-CSE-ConnectionGUID: gRpf0Vu6RH+CIS35bZSK4w==
X-CSE-MsgGUID: wTNussloSsOX42CWaGhOgw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="159132861"
Received: from mail-southcentralusazon11013022.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.22])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:30:58 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xo0JkeXlioIm6zls6qU7tfBm++2NZ1x9i1pPpzYdXZQ/5IRfJnB9nOqiLASNVEvWdz7pcPviorK1GrZB9iACoS9UYlS1/fMwFvilQ4qDjcJOHjn93mdLpG/xB6ZdlUH3Bt7W90FdAmQ/f/yoMOdFLneRAKwRT+b1bdACsbsltXNi6fWlauLwsLfZu7HTzjI2UJDR+sIphsL862yD62axjdSkmzVbxCDb/hJtlfjVymju9lxHW3AIx4LGdDFAYAC3WhgxYLza0Tz186ZOdTxN5jjIwx0HT4x+6N0JCqFrmhhvbpAF9T8oJmZ+df/fsZybB47ZzJBzJQbsK2tCNE6XZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iv3yEjp0/Y5HrXH0E+P/gPHXjnqXKBbhdRB0tbh+WGE=;
 b=N79K/BQI8bXUx/zSiI3WMJ0cYhRk5Rkv/ya1T184XB7S48ajxAX3pxCFZryhagNqs4pV/i/48wo8WpFrCs+YWaBLI9P3dExqRzO/2Zwn4q8y1bYv28mde7l9Fv1Lnq7tVFXWvo8zwwkQczTwb6lBOfgUMgOnSopR2kE13xBoQPYaFAWpeXy0vZWIStPiQ4fUifA9+h4FLIXrlEgG9SfJu1Q4OE81AHFa8KfIBL7Q4uE7ZUdSKTtwZToSb4y/Lj5P2h3bkV3fuyg4NEDxTdomSC4TFa0Odixcfl3UbC14uBTuJHxsxBYA3hjjS4+irzjuOvoB/SNnelYWcv5jJSu2mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iv3yEjp0/Y5HrXH0E+P/gPHXjnqXKBbhdRB0tbh+WGE=;
 b=Tji0AXdGritfoU4G92ZwNZ/gRldz/tLTHkV7+56SgjDPWz/6dim9zaGQLEshRjzKYtEHZ8yNElM/niEHf4WIH4O9ucfTEaCj8eDLCtha7YLE3wV3CieUqaAaVfrKNN3SZPZ7toWs59vfoGG6wQ0RFNtIrrT9BRve1vFeBe+e7AU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH8PR04MB8711.namprd04.prod.outlook.com
 (2603:10b6:510:255::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 10:30:56 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:30:55 +0000
Date: Tue, 15 Dec 2026 19:30:50 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Damien Le Moal <dlemoal@kernel.org>, Chaitanya Kulkarni <chaitanyak@nvidia.com>, 
	Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH 5/5] blktrace: test bio and request tracepoints record
 ioprio
Message-ID: <ayEWiAIz80jdb8YP@shinmob>
References: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
 <20261124135016.153657-6-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124135016.153657-6-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TYCP286CA0334.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38e::12) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 66671479-3234-4fde-f336-08df5a968080
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|23010399003|366016|1800799024|4143699003|11063799006|261022113327099003|261009223027099003|261021121427099003|22082099003|56012099006|261102123227099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nV98lCTf8ox7JtBaUi9EhV6KHCRqOoGaaW+Rz/wkNoDZRj1TkaBVlJJ70qVBlT9gZKMelVcpx8GosHjxHy8z+VlwM8jiJYBCgRWCWwHifDCbj4LEtm7wP2js6lnoPUZK+4XqkiTaAFs5/ljM6/V3uC3RHVm7+mWXheRZiL3oVDZI9LXX+9Hp301OjYVXXoFAuhwZftXJur4waq4RtzHZTFnCIKDoh/YV9RfCpalLCbLdRVa9SPTPftrN7FJl7Va7C5dxg7wbNziajov04HOIr/MxDkLb4S8R8O9fNwdP0lyhh56JKI4qlz19wT2UpuP1aMqdOnveu9thXGDCyg0VSZfuGjOxkV3nMnsVohK04MWtm6O94dPug0P6Oiw5Fco94iAfzBSqyrMjP6BqslIVg6cZprokJopdEePIcdPXI32os8pa18iElbE7yqsM2ixLIQjDzOJ1PAe+GxxkJPDpguK8T0xBhIhnqkzRE/H4f0E+Tn5rfySkDFlaqFfjNG0vyQqT102lAR8d/JSpKhlFzt+9zNqPmOE3rTj+Y3zL86Ec1qvmpGDFT2WZC2MQBQvL5NNGXHG4S+ZvYr6aNHbNrQ6Yjp6P31zv6It4uoZm0y/515qth0PAUv4ZDe8MQZY6AOIiaqfCobeq6Lu96vtHlQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261022113327099003)(261009223027099003)(261021121427099003)(22082099003)(56012099006)(261102123227099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QvZpuz/awyenRc3SDCl/OldRaa/3xKZRjVkdW540NVwftzzPbt6Rr2HnaALN?=
 =?us-ascii?Q?LTI+EZ3+fmONvodZWbZd8cx2u9eTZY7WhEoEwcvEoo0m7FC40OwTSq/irlwo?=
 =?us-ascii?Q?FwExpldinMIauz4z2sLUuLlV3BJ0vRQBuS2IMiYM17fnjQu017E+9uVmqoO0?=
 =?us-ascii?Q?b+V3S9WhGKQVVNN3cUQVGA0xs4Uyz32UE/pUpDSnTGj7y/IDvEcj7E2DV8Fh?=
 =?us-ascii?Q?XqGHVIYb07KFO5joorAK3ccYuT6llXH2H7QXYWvhjEh1SyX7oE7NbOVVfVbq?=
 =?us-ascii?Q?N6Dyz51awq/XDKt519htOS/qFnNI6zZj/Hxx+7VIkjID/y+32eABJLeyaWq+?=
 =?us-ascii?Q?6DBzltppoOGxmcsq/139XYqFJcsnvf3yLkYb24DeelBA18EcXgVJVXYXbdiL?=
 =?us-ascii?Q?ac5G0LWnRQG2t7Ux1OMlE7uUcgsgWUz0+Sr5wn027K54qydAefps+E6mIS1d?=
 =?us-ascii?Q?kAFGr7IPxR7Ul9aMPyJwoC7/HNPB1vKl/XX2Hvqa9/gB0tFUzhXQ+dTvAOQv?=
 =?us-ascii?Q?JH6zaVDkjPEn72D+tGpXUgi7dHKKZY2fVlQ395CcXWocKFNIk7uzmS6JvzGy?=
 =?us-ascii?Q?y3tbBBoAXRqWGGNxYTbtoORgRWghmLIr7niOznDNG3kIA6wqVWMtD+kfXUr1?=
 =?us-ascii?Q?H7VXcPx/Woq0fBSmWQcsjAwlPwCQzsokme4Lv6AWDPCAoPJUim7mGV74IOrb?=
 =?us-ascii?Q?ucUE14HlTALciXAc5l6iH2G1WUMgU53WFzFjzmJ6pnpdDcSydUEZr2NZhd7e?=
 =?us-ascii?Q?e8cwqm8aqqVFTl2yhD0/1HXeJn/woiX6CdhwDT8ntqMOVQUss1G7M+yliO/x?=
 =?us-ascii?Q?pI2KfJbrVoJpW6Q13B3m9aS7p2AaMtVN1u/qGGR0JLa9dNOc7wkmOmkmcmX6?=
 =?us-ascii?Q?JV7Rkmanl4NmZuEFDBhDnO0hJ8KSTx9/e3k9WxW8DmBHhrBjjge67XZcvdBU?=
 =?us-ascii?Q?1TlFf7GtE9GKIEoMvbO7d5fJqlLfs7h74tvKIm68M8pngnVd5nEa13QRROiQ?=
 =?us-ascii?Q?H69vnd4NMAKKfFHhnqqeyczxHSL7PPJtE7+2NrjB9q7FMwOa0R1EVIBL+EbE?=
 =?us-ascii?Q?ZptWTgUOYfhb8PQvpY+TrNxviEHMMfF6IxvdbN8+eZH04scYktr4OPzOj87n?=
 =?us-ascii?Q?Zg+EpCAS2ROmS/TgGAIVJtEpRZaW/6TZCvSUwVMzzpyXOG8ie8V83yaswCgc?=
 =?us-ascii?Q?O0BIF5jPdMVdVum0v+W7KwW6KJDd9bQCWdW5F+RO9+0M+6BAEIUW8J2Uityo?=
 =?us-ascii?Q?DAlNYsGavDgrNR9KLuGtzirAQ+hJaVuCOooedxsYx7eO3kbmKMrbtPrmlLCh?=
 =?us-ascii?Q?dB14JxUYb1PVAoArHM1FfKsyfEDVV1e/Pep6tR0AsjWbd4oDAz+PEtD+YDX+?=
 =?us-ascii?Q?yLpma79IZbm9w9yL06ycPmAItsKfK4vXg2R0t7ZfQXV+hiM2wLKMqNhXkbbX?=
 =?us-ascii?Q?STv3ieRjz8vAeqBhKZJN67YSAbW4FayJM/LV7Aa2BPorpjq3EOo9/v1ijB5c?=
 =?us-ascii?Q?gzcmiyW/MxzToLPpCaywDY2CWhSym+caUyeEUVIlh0iFEDa9412YuFrAU+cq?=
 =?us-ascii?Q?JkMgTKJC79KslVud3n2ER2xQ0Noo5NoDlzOBqdNByTa1IW4hRdE+yQEQqAFF?=
 =?us-ascii?Q?myuQgwlW8am6pGWcGduAVdRDPYVTTeiIKB6FM2GpqxdOQqd+feUrO0vakJCt?=
 =?us-ascii?Q?Lgcs51QGXTS0ovfYl4MRTzrrhVlcm40BeaVeKpz7K/CmwLf0WM5+jZDgyerf?=
 =?us-ascii?Q?+NejKZfrqRAiyK0HXpY7qsfn12ueU6M=3D?=
X-Exchange-RoutingPolicyChecked:
	iffH5fYMCngFoai4M81LyVc19Uda0fyoCbPcQZyN0EwSopNNzOsoQb45unYbx6BLTa7SqJpIxtc/91OG8r2OvJbrmqmdD98kINJLWm4JdnqDkNKsVJAC5XwgRlVP4tM+2CuVm47NRsPvgN9+hn/w6xwVV+QLxflH5WAZfBMZm2vkR3eYZeDPH/9VpOgF8dc1Dq7K9Eg5KAFNWJQ+DpkNf5lOMrDznqSFjI9piEO3zX5WBSb0hfQqUAoY6TYXiq/jipj7dF1ciSj5cnS+2/idD11S21q1zD1Pl9lihTLibwyjvWFR8dnQKb/SdpPUCTcUjdiKdjx1xjXHzh+UOpAciw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kSkqsozs605OoDrfSs1GyqMwEwgg9ShCwLzpTeDQDHgWcRGrdb/uEva+qa2xe/pkURTzW5RWcqYM8oApnk1xFjX6vQAqJz9qV9Mv3MKznQXtGlF4WcpkdzyymDZl3gTAJN5gR0cEI/HNkIVVxaMKtAmds+xCrP7Lx9LXa7OLV3LdW4qGRc+YsqXP5MPGXsnvFKhOEo7aajknCnixp/2Dn3M/8VCa5yzVuqJLnnp8kHEUcT32bLBe+9pmcz15r8CMV/33WfYw9n5rjsTeAT4nZARNOZXijgMWzFO53K2HAZoNwTNFtk5f9iD1w6dCEsE3/Y9mPBvDgjhbQoqrtwcKIWQCVu+cIO0+mhh9BzOPholrEVgSMz3m50IKES2QU9GRomj+eDI0wdeGNu/dyeYvaMDs7NiI8gqap2TVZzvhaJswO3hWef2OrIzeOZQQRN8TXbbM9WZxwF/eGOEpfs8s6keXhrztAlfOY4txsvAciAnI3sWEADPRFleXk+78rGo+cwmTDw82Me1NZyo/40ka/+TayaVipmuDLCOQbtjkqcNuqHPp/shuygKhMjgHHf6E2kQnSCJX6jK5ErAQyZFQfvhCtpulbTvIlv1X11hIVblCbvslTGHO7ypPk+lxe96G
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66671479-3234-4fde-f336-08df5a968080
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:30:55.8414
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kZtbY0Bh61QgND9VKbXIkqOgRkCZG4nzqJgcVS5TuXqVyVi7cHE9yHSfI9OVIuc0cooN288JxnIo5SaUEPUlBlRv7MLBkPkV55NW1JQ18+I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB8711

On Nov 24, 2026 / 14:50, Johannes Thumshirn wrote:
> Check that the bio and request based block tracepoints report the I/O
> priority, including the CDL hint, as "class,hint,level".
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  tests/blktrace/007     | 84 ++++++++++++++++++++++++++++++++++++++++++
>  tests/blktrace/007.out | 14 +++++++
>  2 files changed, 98 insertions(+)
>  create mode 100755 tests/blktrace/007
>  create mode 100644 tests/blktrace/007.out
> 
> diff --git a/tests/blktrace/007 b/tests/blktrace/007
> new file mode 100755
> index 0000000..cc2dd34
> --- /dev/null
> +++ b/tests/blktrace/007
> @@ -0,0 +1,84 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-3.0+
> +# Copyright (C) 2026 Western Digital Corporation or its affiliates.
> +#
> +# Check that the bio and request based block tracepoints report the I/O
> +# priority, including the CDL hint, as "class,hint,level".
> +
> +. tests/blktrace/rc
> +. common/null_blk
> +. common/fio
> +
> +DESCRIPTION="block tracepoints report I/O priorities and CDL hints"
> +QUICK=1
> +
> +requires() {
> +	_have_null_blk
> +	_have_tracefs
> +	_have_fio_ver 3 36
> +	_have_tracepoint block/block_bio_queue
> +	_have_tracepoint block/block_getrq
> +	_have_tracepoint block/block_rq_issue
> +	_have_tracepoint block/block_rq_complete
> +}
> +
> +EVENTS=(block_bio_queue block_getrq block_rq_issue block_rq_complete)
> +
> +test() {
> +	echo "Running ${TEST_NAME}"
> +
> +	local trace_dir=/sys/kernel/debug/tracing
> +	local dev=/dev/nullb1 devt ev lines

Nit: we can add "hint" to the local var declerations above.

> +
> +	if ! grep -q 'ioprio;' "$trace_dir/events/block/block_bio_queue/format"; then
> +		SKIP_REASONS+=("block_bio_queue has no ioprio field")
> +		return 0
> +	fi

I think the check above can be moved to require().
