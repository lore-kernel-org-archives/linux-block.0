Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330806;
	b=aJbob6I6MEizUzHxYfy0EcwQSK2YOjWa9zqPDcsMJzDT7/Cb+y/bYbZStSYXZoIAB7yv
	 dTc78ruk8WnDgaW2oVIDsudDzMgpOmRRGT6HFF5SEwVNmLy3QMcbfd57MDfiOgdh8jgA5
	 7IeZnvSJwxpYpsbVAbQm8dSdMXsJPNCW5IQcE06dqF5/bcZ+E29wl9G24Bzeef/Xoauuv
	 MWQjQcSgsBGFKQQQta/9hW/ZGP9YzTX0GFJMWzphqPUeYQgMtKZ8sF5db4EbcZd1QJpGj
	 DzKm5Rdydo2cvBmWd6mrmuKCaMb2mTHcQO+klVe6wVcAtzlLuygOFPzfmmF0jcGmWLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330806;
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
	bh=Dmd087bZdAOrIoSkD7SXJAxJN7NDbbmYtrtj4zmYTgw=;
	b=irEJdGEtDcJp5AUNmDZaXK4hq4ACiA9SxCe2t4E0G8wGLh1huPPD8LFhLOKVhGs2GEvB
	 5qYm9eyjlpx5qlYIWCkZUaooDZSfMSsNK/oxlbMB4HWffS95Jbw7fFuKCPQy08PGalUgK
	 fjYPiHZ0IS7DIze+4GWMyYTwM4HHXhdCRbc3+uaHuf2pE0qYvh1LEQXEzUR8FubVd8NVW
	 LTkAGP2/a21kHh2UuQNTwW9rzdPHuXWG4oh6xJA+Wi6iwCIHoM9ohoosueX4P5aFvmBt6
	 zT4agEr89bcf1BQqX+sjfr99BCh2tp0rgNt9nltXctZGUonMS4ylKmRQVVWer2ZbZSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=q3zlLWMp;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=M0Ge9li0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D19606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=q3zlLWMp;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=M0Ge9li0
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797330806; x=1828866806;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Dmd087bZdAOrIoSkD7SXJAxJN7NDbbmYtrtj4zmYTgw=;
  b=q3zlLWMpdik81VZmFlMHINeMg/8lSnZEOe6z87X24ajP06nXOXAUs42j
   r41kaSfcrigI/uOMPZIY/SUE2FTWnSblJu0nFIJ6JwJHVI5kJG917OX2C
   fM2ce0SM7LeBci6xTbV5oiPNt6vcf4S3c5VB8iF+PqBOzoxnmcg3hgoDb
   OoB98HfubWS8vEUYGRoG5mZgMhjZkv9WXQw+aHVjSOmS41IxVnXP97Q74
   O2kXgxMCXG5OUHPnbaa69NewMsyMBQaMFCBlbF7YX/zB5bi73W4sIXaFR
   KJoQqt7T9vYIDWsYPRzF8Cwk8oQwk6dL9hpyx15zjUy8MLSNLrTEZTe+c
   A==;
X-CSE-ConnectionGUID: IxunGumjSxeOX8U2CRSFHg==
X-CSE-MsgGUID: yiw2He/BQJapYcNmVejDCw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="163366727"
Received: from mail-southcentralusazon11013033.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.33])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:33:25 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDwWRkBjsavJEEhOqJbGFTr89e5Vl7d1Bj0lWDQ68PmMAUXczFhfNWb808PSlDK8VeVWC+ctQI2oFDPDS35dNbgtpekggDIdwvXRNMb6W4PXCYjkTAu+6aJrdsONLNAroPH7HKL2TsTJy1jnBQ+nOM17dg83zC94EDMTGKgJvvWuQwTNBV42BQ5zABjdvkkJZpfdDniKlLY6qxpPzmQlm02ykdVms8pzste3ICaqQBPi+cQVBNAY7AkKr99dsSgVkz8KJH5uc6JI5lAeHJ+lwt20HANAKR+4GH1tapqXKWp1Dk8by/Pwfa3GVvFCE/AJi+wLlPlJNaPsBJctK+kizA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dmd087bZdAOrIoSkD7SXJAxJN7NDbbmYtrtj4zmYTgw=;
 b=E14ZdKS8KzHaJhnK2Yg8JKGFvSCHfaf7KIgUKD7gTfU0MUvjReYCuowkLYr/+ANqyU8X96z1iaqEDB/Hxgam2duTc68oEmkSoFbTg5fBkY7VvA031aZ1egPR3aR5yAn7P6OU8U40RrWvIBvWAJ5/C39d78dCq5/xi6CLKzYJyG8WNY7cH71lVZjUyAcXXtFVZ6s7W7y+r4FU6lG1lRax98vRolGzf1ram+1r9HbdBQb9DChLzIECyhC+qYQqmo1Cbwh+18kbuEyLbgpPegzaHAiQxKe0JvVqRIC0EJETI7ptAK2n2NiQvkihFheCKXdPLqTgCwuQSN5nDK4yPvtorw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dmd087bZdAOrIoSkD7SXJAxJN7NDbbmYtrtj4zmYTgw=;
 b=M0Ge9li0oLMXXTUMEWQnMzVwr70xVFaJBdRW5fJ2A7IQj0ZJAn5uEO1dyjPJiQx5iqURR0gi7gJqFR8t5sLhB98K76lxmUI6qVI7F5X33y6KfeM+W0G90O6wtnIPpJShklM138NJXwCYB30XfuqBKMkPKTBmk4DcyeXT7UYwXiI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by DS0PR04MB8599.namprd04.prod.outlook.com
 (2603:10b6:8:128::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:33:21 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:33:20 +0000
Date: Tue, 15 Dec 2026 19:33:14 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Damien Le Moal <dlemoal@kernel.org>, Chaitanya Kulkarni <chaitanyak@nvidia.com>, 
	Niklas Cassel <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH 2/5] blktrace: add iotprio recording test
Message-ID: <ayEXKYvUpHcAuYWm@shinmob>
References: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
 <20261124135016.153657-3-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124135016.153657-3-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY4PR01CA0106.jpnprd01.prod.outlook.com
 (2603:1096:405:378::13) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b31385b1-dbf2-44c8-9c1a-08df5a96d6b9
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|376014|23010399003|1800799024|10067099003|11063799006|56012099006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	riX4Fza4J527q9p9MXqKOiLe4yq+8GRLrqo11dp5pfDWuFkfoIEVSX5mVHigpM5lrTJZha0BqdFiRC/lah/gB8nYQ+cVEmBva9uZ+mq8ZsMDhqmE+pkRiedm1yYPdI7Ux9JvKlx/2rpctIWAUP0YfhQNktLIS/BQbVRpTsXqVSRoluQgU8BBelyB6rVFnt+gS54UsTBlibCa+kE/teb8Hxfzdl8KxsIt3TbUtdMssNcZ5k/rFHPsQ8dDVK7/Ud2JQeepGO0DhH0xBpe6gj7dlHO7g7yfX/FRWs8uXkOBVmDGW9nGTH8IHTQacF86jU0Wump35dQ8LYsYBWcnO44R2LfoAXI0ELOup4OGJcHJPySXskxip/C6qf1MybfKpZnHhY2Tu/gz9nC7BeFqnvoNddfQzanQQfvhPadbwAFLVkpnTsQchF7Lg4Ow6kOUOkYssJsTyqNw+M39R53fyGbnlptpch7CzTGs3PdofZU+s9F93veQwOsg+7IPCHp3ItsCbacnjdyTzfOEba9vbHSkf5qQkO5aoZTJkYBKVeAW8UzwTFIapI/IDb7idEvKCJok3v+T6EIqblEW8HdssCFWgRfzI36rUmwyehNGZ6yrHZ0kRGruPxoFM2GniR+qN4OcTzHb0lJdTeZxl9io1TS4wNk6FG/UlVSumg1+ETnRcU0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(23010399003)(1800799024)(10067099003)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uOPQcSk8JApEbzRO4/JbEHtoaAcQA9mP4LanGLIc97hPl88QvQFzztbjMGqw?=
 =?us-ascii?Q?5oQQR+obJ0oGE93FkZB8nwJYL6Kf0QUYKcNuddu+lUvUl+ygaqe9DqakrQqb?=
 =?us-ascii?Q?J1zlgawprC7bsvW6VQkFJ4ZX6485NU634vQFNl0F4SZZGxsLgwb5O6JF5AXk?=
 =?us-ascii?Q?0DF6MNMmpRvskzhlczpHhHAfhB9UzDvtcmmb+sk1dV5rLvsOh80lzk1a+OLL?=
 =?us-ascii?Q?k7C5GtPU90VLoaGDeb1D2PYODvFvT2c32Ir/8zK/L5zKmzCVxQTjmv47sTeH?=
 =?us-ascii?Q?J0ZDl6Tcruqlw5oL/aoxOblZBnryP5kBNnfV/AJ/kF47wfgGd2EYegWUHkIx?=
 =?us-ascii?Q?7oe4es8+a0BE3FHJ8BZo0soYyyxom20c2HaJfXCwyHzsfv20Op35zD1RMsSR?=
 =?us-ascii?Q?4/wIlQXqk5IBii5z7NCF335kkw9G6qsNczU0+mW3H9hNDFQMNRT83/vW6wMt?=
 =?us-ascii?Q?fuh8Ds+qrunr8ZsO7mCw3iWAY0NwwZU9dZThrqNf4G6VS9sT5xU3Cyb4qBhP?=
 =?us-ascii?Q?hqWbqZ3m88BePvGD7DcQLK5MxUHpfFClHwRVLnEd6d1M/BqO2E25BDOI+InS?=
 =?us-ascii?Q?o/dMzse+ryKJVwHIBCzLT1hbqjSDWP93HEvZWSyJgmUMH66q8ndtrpiJLLzm?=
 =?us-ascii?Q?rjXp4KjwAU+D8o9TZ658rC4BY4rUwISE3jBQWCpnbDCJ3wwXfbw8ElcNBs/Z?=
 =?us-ascii?Q?KXFEnfYfQ/H5NFi7nhs/y+0eC4ljlqyXR/o3KpWY7VN+/OwK2E8dyH2IqHDx?=
 =?us-ascii?Q?BaEbCce01EyXU8V4MS8iclIE+elzGxF+ehoXarr3SoYRjtoXc8JY7BY7sjDT?=
 =?us-ascii?Q?HDsF0yTMy49qkQfGeTYrblGQ0y4JtW37+dCmFDy464+Cc6C0IlZlZgo4EQm8?=
 =?us-ascii?Q?cLueJY0oLO+a4ujGMc2C/h5us3CDhFR0JmqQDvHchsG0ZEB1zAqNeLbcg+/A?=
 =?us-ascii?Q?6QelpdfmbVw1vmmfP37LYCf0w7/KyoGu4U82Y96jIpTYva0b0uaAQOadkkWk?=
 =?us-ascii?Q?pbyhHIJVbl9HJTiIYT/95AGCLCq26NGyfOPNIOgROLXAbSXZuXDT2NUTTLfV?=
 =?us-ascii?Q?zlOnnFevUFMpD/+r9rlLEBkvoa2GMCG2Vgyf3A57z2qpx9fteunJ8jpa3pB6?=
 =?us-ascii?Q?yIomx3ebwKqnmNyo7JKPz1FBLqjB3x93qOFN+ICY6ovDwNMBsEu4fa3IOlwX?=
 =?us-ascii?Q?g7CIczfYxj/S3Ttc/2wkNyCPEcyztAP55KDbl9ZqlW55CdfIYZCZsln8qwHX?=
 =?us-ascii?Q?bmj6mBe+vfJBVRHT7QlozLt0ojXw4R1EkG5UlQqpV8D6jk16KWz9uL/wL/F8?=
 =?us-ascii?Q?pjVrhs5kJlRqo08jkwhb0UYNYjw52ctETIbZqA6yKz2drxmYiMAS9raI8XEZ?=
 =?us-ascii?Q?HWDnn3Xq6yzks1LuzzBZpXGr7zjgjqguJjpSKw51jjTUgzM6W74Ie2Z2fxjO?=
 =?us-ascii?Q?NrBh97v+RoMrwQkP7WxKuTzkxVp4ejIZRDladC+4pIcCOD/vU+Z+Ga/1CW3v?=
 =?us-ascii?Q?zoSAw1gaua2n68iuW9i1cLev58uoP3T5+Z7ye3Cs4bgggf5nY7PInx2m0Ifm?=
 =?us-ascii?Q?wGyKrbAFpOLFk9i2ScCLf2/NMGPjvavjtGjacamMcsf6t+rnt1L8+9+D7FfG?=
 =?us-ascii?Q?fIqJvY6ruITv66skqIDW+Va3qKqRlpXtZ17FrE9/ljlWrlKlvG4ygwQTvgvR?=
 =?us-ascii?Q?JvTxWHOHn4g7cxrTjLoxQl8zr+xdGc/ikU0INndQvA1cj78NnNR3Z2YD7mRI?=
 =?us-ascii?Q?I9Kr8wOt6RcZRXsdqNNsXdyDZj+PxI8=3D?=
X-Exchange-RoutingPolicyChecked:
	fHjv6hEhvdU3Qgcd1JKk1poGyuHndRgGsTYjBwUAiSreT+P6o0dc30/X+GWwn5mQFTx8w+tfLmgpNHtttjfB6BzLJrCenuRth/P9zHaYhw/p0y5UUKBX8st/SFeB/2u8Va6QAnhdcpg3FgqfQVMg/1G9DquI/pJauXE2ucGZ7k3+YCXbU/EHiJTjIVX3nALIH5QH9QkpCaIDCZq/udOfNK9YmldMlnYIQD7brMgguRxX5hJtLrUbnz2Pnim1DOu1nUng8/z/oOy6XmJehKDXU0sz6so8HDTcsfGhxPQrMuhWU81zEsolU6VvuMhcUfbEcCUdIilKAxKgbgfIerar3w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	h2s6TbVrS1Z9FSNp52TFz0bpqVE+KKp7Pd7DqsrS6flFYwZiW8FRjleHwWLGI2sKmiFPDrwbp9n25sevKWqUZODI8d0NzINNi0uKfuaEsObLsMvd3xHeFCjqz81bBOSjfCccy7L61V6rbCRcP36/eT/XyqKqOxzkG9ewZyNEuKp+D1WAce3AQzk6LC8hU8r4KSrjnqMC2Cvg78U/IWf5ZjHZjMjI22s6AMT2s5Yuj0qouhT1nAnP5YX7+ZvvsutUbZNNaE0ZBdSl+PgBZ20SKeVYQbBNwXmWL+a9reg9EowhLunE+QpJ+T1TQlI/DxyeLUmsgjLUtbw4CFq8Ov4mC8OJw4ZsSvtNDsgN/MWdI5S3ZwibkEqfdniFryOybyP98h4H4EwZkFTKexONAfM0kY22cHORfLjhdFZekf3DxFtwpQrFMSTBPSxbnaz0N11eCS1272k/mZmW7h1eGJY9/MIO82vAyUT58bpFb7jJPN3vhg+DUc0UB2Xw8+heXVjx+0+VrEYjilO/R2paQqdhgrPTI7VQKN1MpVE2+IMWtAmJWxD8VM4h+JHcg9fIcvyFpTJuLhXtBkjxF7l39UnUFiZGzZgFsckqkwvjerimYwIxx04xS/kFAtBRwy/Pyh6G
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b31385b1-dbf2-44c8-9c1a-08df5a96d6b9
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:33:20.5245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eoSLnHT9y8sqeST269NKEKdA5HwnaAyF1V1qij3jJ+mvjx37nZ3Z1LYcTLnJxOywlhDkabc/sgM+GXk+m9DkPuuVMOPv5BE1Z3vUWdpgn40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR04MB8599

I think there is a typo in the commit title: s/iotprot/ioprot/
