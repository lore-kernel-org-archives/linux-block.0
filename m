Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100900;
	b=t6dVAtnej8rat+raWDaomV/pRJt/ipnkKLs1sURqb7JMA2B26CAvpWWIgZaF6EudPX3E
	 1oxmWlYp9lBunMiVszKkH22p7yt6/BeDxK8JurIwRYJDfC8T0gMqxkMRFZrsxjDOK6Cax
	 sLSSwgSMXDcT6bt/PTOgwbphzPviWJAoXNH7QoDbNKFj0NC/lx6AuZ3PdM0/w5iIUN7GN
	 d9gTPi2ZltA1YFSfp5nb1ol9UUYcnlEziWbjkRUmLCzNADDvyRbEh/dHSlR91WC7abJow
	 2Z5rFuIK41RvofAO2/F+j/5HIoADRhgFIxtgV8EOVK9FXoj7/b2aovY++gfoqEvjtvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100900;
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
	bh=UHHFIwDmEo+CpRjuyoQtvDFyixLz3Cb9tdOsm7IGmCU=;
	b=dH4GkolASlOrS8q7DpiSmxUsJc+FnzRKGFZeuRqtYbmGT+J3pVbLFNRN7GLDe9l4v5mC
	 xcBkENlQt/V72c9ydq3p7mFYjPpO6ZK0HKGgGg6wAVWSdoDJwjnIpVINrBIywydpBmkaL
	 tY+WUg81nY104CqxEFZcZlzrP9ILvRH6+wSuzFxMCOTvvv6SEven7l2kBVX/oY0AvbCd8
	 6kYh4wYyLE2yq3i4C06Hz21iw6ZPFbIXy/ir7mvn2eorImQOcKWUJOjaRFro9G0uKFxqR
	 AV6tYB9iD54Mss05D7ngH7djxjpe9eDiHs+Jsq2GyHSOWvnCmxf1BF4JWdnzgVAQjkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Sc20RMKg;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=tZKFkPPF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF50606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 08:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Sc20RMKg;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=tZKFkPPF
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798100899; x=1829636899;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=CzDOc8Dgc3tzrkPyk1bgR5pthOqVOsVnjaFnE3UxgeQ=;
  b=Sc20RMKgV8hWfVvpKRWT0LynN2Vk7TQapKGLKtl9U/nF32N/jNo1kr0s
   9fBL8JcsT+XNQHdOiAaEe2lnXWAhZlyVfzsPFyBArpMQp/3kr23fjh2X2
   v9XRDe2ADm7i1t5ZOlb9kSEYk90cyT4Vre6RYSCtFBAhD/4B+8KhFSk60
   PqppPVUypy4aJa4uMTxAZ8zSZcc5aZ0IVUJm6vqpHnvbrTU3/0VjAFEtQ
   B8+4xi3phwtCRK/iKbrKfTeajLmPtWJGcX2VW2MyzjeFCE7prc5OTufw9
   26zIIKOZwh9sve+f/VxsPmkr+e3ZR7RtGBL+ON7MtFXd3bz+GpErvj/4b
   g==;
X-CSE-ConnectionGUID: 7CMvQ3psTnmYxuXpcpNBlQ==
X-CSE-MsgGUID: y+UWYnsySSKoT3n/eSGXlg==
X-IronPort-AV: E=Sophos;i="6.29,124,1794844800"; 
   d="scan'208";a="165167527"
Received: from mail-westcentralusazon11010041.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.41])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 24 Dec 2026 16:28:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FG5RzwIO3F5b7IBbTkCMfHFDk0VjWn/QNQKYJk+JZrfJmJu4593WezF1LshmN5FInCo/x/8yHhxohV48BtmcPoA5wPQeUP0mWvREHdGBd1OyasluDde695HThBbhL4xTrKfRuGDlstJiHpUoGFPzQ+GaifNEAjQtR24ZxZ8msMARC0nIjj3JT2BwPQKJSJiUr/WE68ZDGDR3lFg4pTTd2XUfXR2z4oV/6hlRamWz9XOdos1kWxEPYYMjvISiQFSOzcGbWK+PtCqDhv8mKpAwK2JIcLl7N3AGGcq0trVj6I3BD9tguEjNNUgofQ295+Zu44YSAxgYcj6Ix+sl/XtXHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UHHFIwDmEo+CpRjuyoQtvDFyixLz3Cb9tdOsm7IGmCU=;
 b=yfpQu5/s4SBCNxQxKo67IEG5LpmLz7h6wBs7rLPUfCYSw82Gp92a8gNa5oAnrpnyH3u7XBZnrdICVosZqnG5av4WN78/F6/Pn4GRczNjpFrGF/H9990fBfwJuv+U+LNfXPnw7swbbZSypwdMPWvRCcy22SEjvlEf/Ru6najVNx9COOkmV/n4FitV5uSXWAE0bijH1oEDbsg2Yp3jhX2Epodyax6CpJp83UHqBAZxqkyCHUUVqt53GWVvcxVXG3vDPoZg92yoxh9ZI7z5YHiSUExGt3CpOiul5vFisoc36LzgFwk6qVTdUMQlqZ5hc3GjrDiJZ+SO6aLSYbJpFiAsfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UHHFIwDmEo+CpRjuyoQtvDFyixLz3Cb9tdOsm7IGmCU=;
 b=tZKFkPPFDUhENw+4V0sKHeGgGtRxEAXxMjWSjKJRp+2/Pvca3pNSUvIt8doETWQ1l6QeyhTcnnVeQQTCUACDBxKTRE05QsueTYcMpqO/CTCsO0eQhpt6+CzYo6XVNwMJZRjQoxj68NZDmuP5pMf45HgB1R3yNhF99VrlWYTbqzI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CH8PR04MB994072.namprd04.prod.outlook.com
 (2603:10b6:610:35c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:28:11 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 08:28:11 +0000
Date: Thu, 24 Dec 2026 17:28:05 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Damien Le Moal <dlemoal@kernel.org>, Chaitanya Kulkarni <chaitanyak@nvidia.com>, 
	Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH blktests v2 0/5] blktrace: Add tests for blktrace's
 ioprio tracing
Message-ID: <ayzXacIz0nlhlwJr@shinmob>
References: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY4P286CA0082.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::9) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CH8PR04MB994072:EE_
X-MS-Office365-Filtering-Correlation-Id: 86dc22a0-e703-45bf-5083-08df6197d897
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|1800799024|19092799006|23010399003|366016|18002099003|22082099003|261028144727099003|10067099003|261102123227099003|261021121427099003|261009223027099003|261009221227099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	3QCtvU7PILWOHDSOxmEAoS7qwB3zV2AwthQ/a/aE5Xa4iFyMZ0YqoRkJ1hmDKshys1kXx51dwHXVW0fFvC9wRJ+pCOdFYoSjrlsGK9Zt4uC3Xee3JOGe4ifZw3Wyoaak+QkfgMugPYmZ6rEF8Bln0RVrSzV3MM370e5BFeL9N0ROG6U+5bGyEE2H/x9pzR2Wl3OuAK6+XE0n+3FTf3ikrhs5yVbcObYFHfgM5d4WypjHCAw+0XLiWTy16vS+WeuSd5iXBLWGJugXEOH0YCb/xYU0xp9AF/uXM/FN0shGVD09Gk50cX0pZLLh8vy1/cld4ZMi1gMX12fIpuqWCtkFFPmEeDT2Ff0QZcRMB34W1aZ5SU2NjjqPpBUSSBK3YfwgoftjpW+ZV4bR+26IgwD+1OFBVvj+G+tAgmYy96tOyFTothv8sXcDBFKKbP7cf+h8jyO3RfjdBxU5tAhlBrbcJ2xbjaNLVkNRrTPPtdWvDBGiiqT/NmnhoRrKoB6RV92HzQdKEd6Gky5CoUxDo4VXszZHEDI1V11SXocZ2ezje6vkWvlCov8KKqRstXwv0cfFqY1IsQGBvSFqhZHo6yWHCRPwVbg4l9z0OJ1xAADYWM3jRnPCM5xCeEbGmz5kSe8w
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(1800799024)(19092799006)(23010399003)(366016)(18002099003)(22082099003)(261028144727099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e9H+KTcYAZhMjfpLfmf7ztBie08KBbMVgge4218Mms7pCww3rU0+wHUkuE17?=
 =?us-ascii?Q?RtBkSs0CWO8dioYxrlzvpAZfhNZ+qXR5s2oztLcdr0A4Eq/Y7rI2ctgtbRXo?=
 =?us-ascii?Q?CJPRn/YYsO3c0LBdYndQL9fLgn9r8+02V7vWZhwZ5mWR/+8vzv7JBaTKL+EV?=
 =?us-ascii?Q?jiMGcbK2DmEuLwzIKIwa1BfhA0kqLetS0+PLcmVORTOZCCPaioiJJLB01AFw?=
 =?us-ascii?Q?CSX99dQDLErncHL58zkVu+bzrKE1fLAXDtK+CfZk96yDEFsW/rey2FJk4rFW?=
 =?us-ascii?Q?AV13ioRUFc/ZK1/5MgUkB2BfZQ9ZUJnY2QpjXFZfycUbm1KCtTAJ0Nx9jusz?=
 =?us-ascii?Q?OP1Of0zQtQh4HSokrsJ6iACBrrz0zOI4czMy1Acxp7GkMN5KwScHufa5SQQm?=
 =?us-ascii?Q?PTAZ7nxfgBs3JS3SRjNhdTFkZ9mGSQ5AfH01V1v1WxNqszjpO0gmggSDOK0t?=
 =?us-ascii?Q?vpn2E6jDhbOEfB2u9Zvzx3rnRhJLdjCrWf73gFI0cqRBC21Plkv6d4LX+voW?=
 =?us-ascii?Q?128pJL2/MOpdUoSvgi7lY8iAQP3qHaaHQZGtoBzRhWXA9NLrgROUL5tn2Pqf?=
 =?us-ascii?Q?I2Fn9ZoFazLNiEBbWoMtmP71atMiIqiViWWMhj4O0t7PKWR2uqht1s01hwKu?=
 =?us-ascii?Q?qiiVIezFnIW1AnNJbDbIXntA0HUNiDps85NrwxRB/8HlBwE9hw1q+u4poSc1?=
 =?us-ascii?Q?e1O2kfzMulzt6itm7XogyhxC6jo7GgFQQ/SpVyYSEE/2uU23QrPx3gVsg5st?=
 =?us-ascii?Q?3oNnBhms2dn5cIDCV8qD8hDeFxEXBY3oYI7+xf9yW32pShBTQf7I2hcyLRxL?=
 =?us-ascii?Q?D6VvggwVeCnuvsCUQD+9POjrFVlcYbDD/yNo4dCAwXfT9tNKbc4QLOp4Egwe?=
 =?us-ascii?Q?y0o/eeAmowAuqBw78p5izJv6jDHepvUU9tiI92c767L2h9/4LzG2OZ3ydO/A?=
 =?us-ascii?Q?/ttIdLY0oKjKolGVcWT1CdV6CX5cGBcGf0oxGtiDPOygJZSDo1KHamwZ7pr0?=
 =?us-ascii?Q?f6S0bjP139zZ6szp/D+suunSHpos7IGlzri/CoIbhHcKEX1HwDo3uqK0kBTi?=
 =?us-ascii?Q?GVh4wsUX5Z2W0USvPufsL52XJBGPTIebRSD6FuNDgzWFAMijd4p31/4udlRp?=
 =?us-ascii?Q?kEHhkS7z7GMCfDIGDNbyQVXZ8sKKuFUxreb0gmuX4CBGYs10opLrJETHHJTB?=
 =?us-ascii?Q?vmTUz3Ih34hB95gXAHgROAtq6BkYony5Tnj00h1QhM2mPNu4Ovpa/sYJf3nz?=
 =?us-ascii?Q?U6GPJ2BMtRj7UMRqs348KQ4j3//N6qPa6n4ZmJGG8y87v+y+giW0W9F5Sh7q?=
 =?us-ascii?Q?k+KZ/diYUhrnkzTPQDN5PVrv8dzsasKHI2Wg7pyC4ULf68VKGj8lfccucApT?=
 =?us-ascii?Q?AjeOUWA+0NcWh25mGDeTq9rn8Y8cht0FxyniUgXQqmU5Ciw1Bph9YhZ3FNyw?=
 =?us-ascii?Q?cmS8yATstV7rymjhf9z2bw4T7t/P7bBvkUrqU3vZtuvA+aNlyQCEYuX+5XpP?=
 =?us-ascii?Q?IOtkTmXFm481uSM1SglyLavrgxjPgFd1FYw3jcB0zvQOPtf7vlhc1Qjnx79U?=
 =?us-ascii?Q?ZekROGQIbZ8y2ZZydy6gejsGQrlwFIxdrjPAvpRvmZJyoN2fQuBI+mPrXJiL?=
 =?us-ascii?Q?Dbrnf1Eajc9NSbr79wrtRlOxjuGuQKtDLd2LcMB4hT1PhEqKtYpaKGTqy34r?=
 =?us-ascii?Q?Zicmf2G8e7+ekWBh1PdslBGB//JPuI+8bE13/SwlprEXOAW7RRKcARsYf09h?=
 =?us-ascii?Q?JGTcNIwZONqO8VwLw4JhAahSPGe4lKE=3D?=
X-Exchange-RoutingPolicyChecked:
	EDKd9lub2y0LnjdCilJHI7YfITGMD5HSJBGE2CMK5pz0MInrcRt6AvXx4txay+6AMXgYUTEcup0BQHastehfxZCCh+3VGJs9+Uh8QlF5yJcoNS7LjBEqaW+e20m7saZ5sYdkzRv6JfA8275ZxJi2jtCRlDZQBxlrrid5ovaQy5RqKYs5rqQI90k20PH09dG/nRz2iBbyyKCUAvutvTtWBeMecUgmdAvsAUrYe9TULGpnaVhZy/iHP8dgGyJUMxmXD/0rn6UXGQru3Uz88ZKlaodvLmOuD9EUNGeGr381G3pbksfvDEYbOOpAXVX7foGjBfA0xkK4PifK001S4aUcTg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	PzAwrzI1Mi4pV7kYD15nSiw4txwO/96tsj89EIc9og9S+yKeBpfqEz8g/QPRZ9ZhM6W3AJGA0/unnQWe7UZxFPAjQ7Bx1EzX8Dmz4o1bRmGaASc368nqxBJqojY4ZNugu4bwZXoAl0OMdSQgL6oWf7+kdARSQxStKfxuV41eBsOANcUurBnXmFOkIweQE7hfQYXqGtX4G4w+eZnesQXJXO/MzAIX4m8NupzVQi/aPYxIk9iaG1j7wfPGnaLE/RSYKZTW5zzG7hcwOPpbpR6UC+GFPlRq8LIRLYozBo5yT3ZCCG4JQcctu47oFpwjoJCw0usxaGKKxGJgck7QgJak/faNy6l12FJ2xUUtLqB/lKbH1/qJdSkiZRJMHvW/+dxOIIQXhIwj+owktIyPx4BbWv4Ak7h9/q43FF/btAT52yaEBPNYoUE3HC3i4aZWDp69MC1avdlZDl2yFVIucyzlRf9hfRUA6AKk20x6do4o16GxB/cWVZcxgX19JGm7vPMYCn+VrjxH6+3UJ8wIaIV6JTzcKMV2yWVTybwNCTYm/vrilQRuy/9rlGOroD5OFeOO/2kBuKSBtuHvn5voAj5BC25ngtV2+7YLnScD3JxzOGFpLl260JYyRd1HNn5LJpCE
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86dc22a0-e703-45bf-5083-08df6197d897
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:28:11.2656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9eINTv7gQ4HGp8wMM8bJqXvQBek04/PeDBZcr5jdEwruyq0sx9aIJ+4C9rc1oSAI5PJp7WYsLrJe+jUFCSxBXo5DKqnNyip8ce2u9rH0rBE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR04MB994072

On Dec 18, 2026 / 09:09, Johannes Thumshirn wrote:
> Add test cases for blktrace's ioprio tracing.
> 
> The kernel part can be found here:
> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
> 
> The user-space part here:
> https://lore.kernel.org/linux-block/20261124134602.153239-1-johannes.thumshirn@wdc.com/
> 
> Both are merged upstream now.
> 
> Changes in v2:
> - Fix typo in the subject of patch 2 (iotprio -> ioprio) (Shin'ichiro)
> - blktrace/006: check for the blk_ioprio tracer option in requires()
>   instead of test() (Shin'ichiro)
> - blktrace/007: check for the ioprio field of block_bio_queue in
>   requires() instead of test(), and declare 'hint' as local (Shin'ichiro)
> - Use long options for grep, sed, stat, blktrace and blkparse
>   (Shin'ichiro). 'awk -v' is kept, as mawk, the default awk on Debian
>   and Ubuntu, does not support '--assign'.
> - Add Reviewed-by tags from Chaitanya to patches 1, 2, 4 and 5
> 
> Link to v1:
> https://lore.kernel.org/linux-block/20261124135016.153657-1-johannes.thumshirn@wdc.com/
> 
> Johannes Thumshirn (5):
>   blktrace: add blktrace ABI compatibility check test
>   blktrace: add ioprio recording test
>   blktrace: check that ioprio tracing is opt-in only
>   blktrace: check ioprio output of ftrace blk tracer
>   blktrace: test bio and request tracepoints record ioprio

I applied the series. Thanks!
