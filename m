Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581396;
	b=wq1+uhUP8vG6cqN61LSMXBH6gWnr2xOZhas05zgOQLpspyVDoQPs+uKlfvmJgWmO1Z1V
	 w183VvhfTliZe5sh87diXCDe9Kh0H1M4qhSVBhhhzalXx86VJqg62tEmHzy57Cd2FfYBT
	 GlQxRvLxLCD3Hr06knemadOO7j05zg7qRhhPgV1jvkWhkr+iEZj7g6bb1XUCeDccHOCFE
	 9RBcFN8GpIUjaFl3SOSD9h+WjoYmFTENt0clg80umMpYQWjQcDhiabPU9LqAyZs+DK8YP
	 UCCcYeYOzkREcdbFP7FBdv5sCecmM5Kes8/x9IxB5NnrganQYXTulvO7jqRtvYJ1bMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581396;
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
	bh=ZBgG9QuNjcRpjeKtbOBx8pH9PXF1uHqaU9WtLptswUs=;
	b=ps3MpYEBnaInckBK19FYgyvynJ2rz7EgRkMHdywcZU7dB7qVyV0QWbPYAN1Ix/z8mZUn
	 Xzv+3QmNUF0oRyKqXnduVNzP1eNYhFZpGzZ1/m7FWyludMJ/WSbQyKejkTwQi6SbhlbQe
	 8eUu92LN1Yj4+ctzVokv8pyLLhNBOlnUnMulBXPVFzKyjrJaM6e0H9n4XwBgAgo/9fIoC
	 dl42I+pwBPwwXLlJo/Xk+1mRwg1Q94+1B3LRfG80cLGiLX7ds2Hbqtecp5rRRNVWqqoIF
	 NXGpiW7J02hMlX3VGRs/XmCg9pUHfwBNdmbrygfp4TD74CidYLvDdM4d0aSM2mLEZEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Z0Y7I6sZ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=TP8X2+go;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634BC606A333
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Z0Y7I6sZ;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=TP8X2+go
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581396; x=1829117396;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=alKk1Bx5NPmWag/OstPMLQ1ZOCoS/wjEy3U4mtWjFJ8=;
  b=Z0Y7I6sZdjhMy/0Ewa+cceOoOO1e4rGvxHFI/OmuSLmTVsLNtxgcevGc
   GVCKj+/ylObyZnm2I1Uiw9OYDGugUa/GqjFyO/fJFa6o3PuQWUaYDQWnr
   wm2AFVTC4l47ipcIu3mgBy5AvK2a8dbIS9Y1r/geyRO7wGFIbc7/IpeAL
   OP10KlBOJBiaXy0KmDPnVqUmGhx6iNK0+J1LUuFI6oeFpnuZJWiiQb7re
   o+yF67OQVtyc5bfmhImajJZz11ZuU0k3f/bqAkv0cD+NT1lxc8Xtxw8er
   DzXApXkDTnfuW9fl1sgrxvA4G4fy38A1u2PCOlWtCFOqlBFIhuyWc3Rvi
   w==;
X-CSE-ConnectionGUID: 2cKfHYpOQO6iqqXVdR98aA==
X-CSE-MsgGUID: cglWPYTiTGm2PIV9WCRRsw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427261"
Received: from mail-eastusazon11011039.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.39])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:51 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cB/vN5lJoNgE/YRIpkpkAJLJwzdZEjkggm0ccM5GCi38hRuIAyCYMmnofwNjT/Jhvv8retF4Z3ZTpFMe70VIyF4xi+DpRNqyUIbxBvLp1varZ1Hg52fbsSgFeVUlxJ/F7eJQVXjvO+JDY5+y7ZnQgdXaQee5x9KwMnpRTyJf1hIHbZAMZuu/L44kalw3h1tdwafznt9r9UWveagGknS4r9xzzoYdSm490M5/Y6Cb15TVZr7kHIYaBPKPSBED8AjS3TsjorHaMGabeRZ3dd6gNYls8kJsk5mUF3hbm9ty1UwG3zVHYWlR1kkZMBtcioF7VDP2iSr0YRwgv5/T6c1vWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZBgG9QuNjcRpjeKtbOBx8pH9PXF1uHqaU9WtLptswUs=;
 b=yEA0HNvPnBlt87bguuG+2HVmIIXLdCwQvqm65VkD6Ti5fRB+XLeOIskdqcE6UiH5ujUqjLgqAWNUjIJxnyYScxyI2BGnfTxlaPYRmhhp7MpQliSt7j/X24QZ/qwLgquylNVusUXIuDlr7wSTH2/fgLbkpQ7fNFmT1Yu049Vc9JRXM9604f2vUGH3iBDQvi/3oLly5dsWC2z0vCkZE3gIjOLvYonyAq4e5qebPG2/BaAdMoU9xoVd8J/fT7lHrX7nEgL3xy4Hrxd5egmLmpK4h/rjRSOJ4ImWMfQnFg+aHe7Z6xOVhp2LCcHjuSerLw2P2D4egbMGjLIx+5jl7NxgYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZBgG9QuNjcRpjeKtbOBx8pH9PXF1uHqaU9WtLptswUs=;
 b=TP8X2+goBKVy9a5xYqH1d4Kd5/J2gqDxO1+JO/3RiYWgW1XJtFQl+FnQ9l4xfAwVP6tbZIj/DU/X6M9z7D1Z98dghQOQKuQWUUip4YqnAYZl9ItFuHUoE1/RXqYsZHrro7sfvWDGGFpQcL4j4bD15VS9HdHG47/Ja80uEjLWR8c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:49 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:49 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: [PATCH blktests v2 2/5] blktrace: add ioprio recording test
Date: Fri, 18 Dec 2026 09:09:23 +0100
Message-ID: <20261218080932.582125-3-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
References: <20261218080932.582125-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0121.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA3PR04MB9229:EE_
X-MS-Office365-Filtering-Correlation-Id: c700a82b-6ad7-4f3d-ac84-08df5cde4926
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	2gu/DB72kfPNHv3n0qtkNlqJVVMJ5pC7V0T+y9fw9fVXq2Sm8lohWpNE4uQVNsVTQmec2m3UsUaWHi2v44m8JeRn/+ZMhkzticWql0LOYRbJD282ZKOwZWd6G6w8sQY+IE7/9U67jIZ9r1F3RSmpcF4XPHidGKdSM6pZV0WVMC6OeHcnalOxfOZFQ/4pcunOHnvNCkEcLL++3TmjFGocX2YigXmtCxPgUyRdZR4YUzeP7LMQby+PaQnnjeP9WQLa8fVbtQ0WBU0cI9WEZYZnfeZ7QgUWbkGscxAXHO1wserPPQDriaMn3fBOIRgAMX7v2B+JDFZvWEIuDltkdnDxVB/ziCnf1zADiNaLbd2+17RZ/Ai/ZGrzY/MvCmog07ttS/RjD1Js6jaTZ6T+qs14UuKhIyjrPhw3W14iG+gXvYbT8BwfdtYNyNesDo8vj1Oit+P7FR8e5Kw8beikuXl2dPisCs6YfYg8OYaQjxqEDa1BISXYQgvNr9S23WvS+NYzbt95xBV0gmb3OkcTMi9Cg6EZWU1p/AKDtdPctY2lSjlw2no6o/IM+89L7PPNkIApVqDivgnPC8Qo+FnDpA+NXC1W3wx9zdP+V5mB4EhFFkga2ph5lxxudSe4ZDVBqUQp/RSo/cA0jgtUFFd+3GN4i46DS/aqKl8E/E0Q2IOWt+s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7onXs9IaZ/OWttPg8g1Zi8m2qdWH4b8RIWdQnW/7wFCFreN5amyplCG3cPBZ?=
 =?us-ascii?Q?8juiXi3jvR4GF+aA3yhuI9Ju51bLGYdpRp1Zv5Wm2RA/7Bh/fSTOLbPXpWzf?=
 =?us-ascii?Q?xa1WV5e0IH5DN0g6hRN8WmRAxfPnk+4ApWzCsayjB/Rb7BA3AOKiEq4/v4/D?=
 =?us-ascii?Q?mo1Bd8C2ae4cjee4gZohdmMwdv3EIz1TbGILnyQhLNxCHP7wV9JowtRdE1a2?=
 =?us-ascii?Q?mDD95147tOnhrMySNQ5lZp9BSKRkLUARWhi7jlJQ9Kq/kbJ4c5qeB8SOb89B?=
 =?us-ascii?Q?RFeh/vUSQMOQcPPQW2FuISkLk1HMpcu1htyxt65nphXxh5r/QHLC1TV2zETt?=
 =?us-ascii?Q?Mpnhm8rltwzin8VeDTAcUXwiuaWE6uEtmwi8LPwHDuvVhDsPEC1ow8FFmEq2?=
 =?us-ascii?Q?M37X+uiOYVfG0WNwwI57772kIK43qSlkXlekkUH5DjF+IAH/P8wpF9eSCFjK?=
 =?us-ascii?Q?8ybQWfIct7R2KQ808iN6fNw6LGHerz5qnlF9bN/xuIzLB+Zvmae6PT+1bFqe?=
 =?us-ascii?Q?Ra02WzDAsC1po8LDW1FFdHIadHTujQnDq/ZST3wGw7nycrw6oDkyL/3TYJQF?=
 =?us-ascii?Q?ZN5CrLRQWlTQBQoAcXJa+Xi09z14HKAN8wtU+B6zk4paV8hkz69qXPkg/zT9?=
 =?us-ascii?Q?SaVD3xZbcJzvL1VuX90Ij0qvUTGfWFEl46qqfMNq5K3mdwprFZCRnNHzrdPs?=
 =?us-ascii?Q?Cf+HFdWtqq2jCdtoocMviGqqGfL7xNgrCdg+sfom7vcleGEJvzlYe8zmmuHT?=
 =?us-ascii?Q?ABBMeEkhkCmnkwDA6EIBpE8Gs9XiYVvhO3OKttnLUcTTQ5E5xKQKjDQOF9x9?=
 =?us-ascii?Q?/wpDvNVF5+nAAoflVL1isMvu9ZZ03cg+EP6UrWvHXlvrxCxSnceBHdnk3Vrj?=
 =?us-ascii?Q?bgQsFim+lE6WcKuyI8Ku6A35eiLwYs5uEg0D6mTx1xlfimRHUDKQR7soiX40?=
 =?us-ascii?Q?X3Xi89JLTrijF6wRZr/javEljA1asZ+Uydnl1ykgwtKarzu5jL+RxZe0fsiS?=
 =?us-ascii?Q?6PNpd4EriNxUYmd23Qzsu3HRBf77aVRdUzwDEGseiY+SS4wQ5+f2v8nx3JTU?=
 =?us-ascii?Q?JiiK+6C24d8Co2Z3BnlUNLtqjE56jKzsWc6qV3fCW984QQt5y7y2fT3vD7bx?=
 =?us-ascii?Q?V8+p+wq+6MeZRkq0+5Oczm1S5YsxLjy4uozpr1MeMQHMy89dkHpGqcwwI1d7?=
 =?us-ascii?Q?YdPXJHZ/YX97NPtFo+hFUhYRTS7F3UpYtr4xNk6618RB3C8IS7CLkJtBiiuL?=
 =?us-ascii?Q?M7ngzvZhwXe8ryLUar1hireeeMe06B9zB0mQjdmOk/MoCZr/LJO6iJiaI8dg?=
 =?us-ascii?Q?zQ9GVmAzQquA+UfCMjpTgYTOz6yQNV9d3C/fK7ahgFgRIKAPghTe0EmCh6HN?=
 =?us-ascii?Q?ZnpOhPp9VSuAQt27qsJ2I/IpmKEnFHQs2z4UygWHjaECJxwyOQIJNUtlAzPy?=
 =?us-ascii?Q?O/ZvlRqj5wzKT2i2QtJ7szN/9X/dqETXDItyQTdMb2iCucyNK+Nf8ob5ePtS?=
 =?us-ascii?Q?hH97KlKyjVS6q4fek+XBisuXIxtV82L6r6iCXwXF6PEUaov6OsXO6Ake9fnq?=
 =?us-ascii?Q?YH9EV3dFU4G3HIVrCSwx3tiZYbtOt6FGDRgwWRC41kHmtudI03hJfT4Oraju?=
 =?us-ascii?Q?cz9+L51JCwIXg6dCH7LjXRslUBNNMLzzvVhyjL8NpOXZvv0aNNNWy7qWrD7a?=
 =?us-ascii?Q?YyfCnHxsn+piri32oqVzc+ymsRj0semtzmr0dObd6JD67s5SDnj8/0UnY0IY?=
 =?us-ascii?Q?T8fwkdBPHalc5w5hQ/Ajb36Ha3CxfoGEs/Iqgkc5fDxtAftSR21TB/HUsdYl?=
X-MS-Exchange-AntiSpam-MessageData-1: x+qaviGGG/PgwZqXSujmQYtW3BWkK1TilI8=
X-Exchange-RoutingPolicyChecked:
	lM5ANc2P0L3GeGoy9zpZs0wBuIKnPe7OG3GV4+S2d8L02D+4KkSouXlX1yVu0y5Nbrx+ntswBNpFwd3o1lFjeS+EZUDnhjNx5CpIqrygiRPGFLjhUhjcy7ernkdbOeXRvjKyPNdTao8HNiLA+CNxFNaj4uLMZ8MUblKab/ZaFASTYKAFXR7HTddslf9Hj9uLWeFkJjMDlrOYs0HhiZwffuboTCGMwaCuhbkjXpzH9EbG4/f4W0ueka9chMwCAmAdrC7OMy4h2WmMKp4h/VeI+oeNJRqWdg71ZQ8XyZZDVttXIE9baka84G01aGU1ApKPn2876PYFDbzTQIfThoh6Wg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	lzYzRa+vs7BIZeX9hPXMjjmL//yxTiOAOuJ1JDOfyjptApoxf9Gu8Sac+wHuFwZeFEfcdF2EBxsnlgi9ac0VbGj8DQA7vURDRqoVjEB/LmlPFaRoH4Sl4TqqXnvorC6Zit5asE3+Y4Kah0Lj0lFzjGFsXNilxE8cessCrHRsWF6JqBguZMNS1flfLVmBrJZ4ivflzZ8u+OFnSRXETigiCYr0+qf+snPIRgyDAaMO3CTQoZuifhFZr1bmf0QnAbzVU9PmgXWLEvBR6xqXknb8dabWR02lhq7Sr/qAM/Gxh9NNKrA72+uCzxEb4AhoRleNtX8cJdYRVSgsk+Hu+Ss+FxLyIpuc7q5M3rbzfgTRikReuunDTZamyhZVJ1N3PR6X+iFt1/G2oQAW1ZXwvuQBfigaYUkGAesJ4IidNXIdTO0tHR3m2Kq/vgeSb4CXqRVRGFQdc1oV4XxOk4u1ebzfYadThMefaPg1kd7nZGyP8Q4Q8w61ODF09pdQ0YO4MsFyANghwqRZS2poFaQ/MbGuN4w8Gn8WIQh1FBIdtL+LV24cak5TK1c7FFvZZYtFt+4KKPWEg+VaNYLhN6mNJROyjtv1bjDCUT5Mkjui/E+QlH8IrNNQSSf3sRNZf1868LCi
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c700a82b-6ad7-4f3d-ac84-08df5cde4926
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:49.0627
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HR8GVNe1QFBokeyCItGIqYGrIUDtW1UQn6lJ9327Mri7uavlRJ5v6PoALie5zqPAUmG4ggsEReYWL4iCpzgOctBN63Ez8vyi3R78pEG1z/U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

Check that blktrace --ioprio records the I/O priority of bio and request
based events in the v2 trace format. Every SCSI command duration limit
(CDL) hint (IOPRIO_HINT_DEV_DURATION_LIMIT_1..7), no hint, and the RT
and IDLE classes are covered. The hint is passed through the block layer
as is, so no CDL capable device is needed for this.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
---
 tests/blktrace/004     | 107 +++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/004.out |  13 +++++
 tests/blktrace/rc      |  72 +++++++++++++++++++++++++++
 3 files changed, 192 insertions(+)
 create mode 100755 tests/blktrace/004
 create mode 100644 tests/blktrace/004.out

diff --git a/tests/blktrace/004 b/tests/blktrace/004
new file mode 100755
index 0000000..6ee4118
--- /dev/null
+++ b/tests/blktrace/004
@@ -0,0 +1,107 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# Check that blktrace --ioprio records the I/O priority of bio and request
+# based events in the v2 trace format. Every SCSI command duration limit (CDL)
+# hint (IOPRIO_HINT_DEV_DURATION_LIMIT_1..7), no hint, and the RT and IDLE
+# classes are covered. The hint is passed through the block layer as is, so no
+# CDL capable device is needed for this.
+
+. tests/blktrace/rc
+. common/null_blk
+. common/fio
+
+DESCRIPTION="blktrace records I/O priorities and CDL hints"
+QUICK=1
+
+requires() {
+	_have_null_blk
+	_have_src_program blktrace-setup
+	_have_blktrace_ioprio_userspace
+	_have_fio_ver 3 36
+}
+
+# "class level hint" per job, job i reads 64k at offset i MiB
+JOBS=(
+	"be 4 0"
+	"be 4 1"
+	"be 4 2"
+	"be 4 3"
+	"be 4 4"
+	"be 4 5"
+	"be 4 6"
+	"be 4 7"
+	"rt 1 3"
+	"idle 0 2"
+)
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	local dev=/dev/nullb1 i class level hint
+
+	if ! _configure_null_blk nullb1 size=1024 power=1; then
+		return 1
+	fi
+	echo none > /sys/block/nullb1/queue/scheduler
+
+	if ! _require_blktrace_ioprio_kernel "$dev"; then
+		_exit_null_blk
+		return 0
+	fi
+
+	if ! _blktrace_start "$dev" ioprio --ioprio; then
+		_exit_null_blk
+		return 1
+	fi
+
+	for i in "${!JOBS[@]}"; do
+		read -r class level hint <<< "${JOBS[$i]}"
+		if ! _ioprio_read_job "$dev" "$class" "$level" "$hint" "$i"; then
+			echo "fio ${JOBS[$i]} failed"
+		fi
+	done
+
+	_blktrace_stop
+
+	_blkparse ioprio --format="%a %S %i\n" > "$TMPDIR/fmt"
+	_blkparse ioprio > "$TMPDIR/default"
+	cat "$TMPDIR/default" >> "$FULL"
+
+	for i in "${!JOBS[@]}"; do
+		read -r class level hint <<< "${JOBS[$i]}"
+		awk -v idx="$i" -v want="${class},${hint},${level}" '
+		FNR == NR {
+			# "%a %S %i" output, 2048 sectors per MiB
+			if ($1 ~ /^[QGIDC]$/ && int($2 / 2048) == idx) {
+				if ($3 == want)
+					ok[$1]++
+				else
+					bad++
+			}
+			next
+		}
+		# Default output: the ioprio token follows the RWBS column.
+		$6 == "D" && int($9 / 2048) == idx {
+			if ($8 == want)
+				dflt++
+			else
+				bad++
+		}
+		END {
+			printf "%s: queue=%d issue=%d complete=%d default=%d mismatch=%d\n",
+			       want, (ok["Q"] > 0), (ok["D"] > 0),
+			       (ok["C"] > 0), (dflt > 0), bad
+		}' "$TMPDIR/fmt" "$TMPDIR/default"
+	done
+
+	# Plug and unplug events have no bio, so they must not carry an ioprio.
+	awk '$1 ~ /^(P|U|UT)$/ && $3 != "-" { n++ }
+	     END { printf "plug/unplug events with ioprio: %d\n", n }' \
+		"$TMPDIR/fmt"
+
+	_exit_null_blk
+
+	echo "Test complete"
+}
diff --git a/tests/blktrace/004.out b/tests/blktrace/004.out
new file mode 100644
index 0000000..1b36040
--- /dev/null
+++ b/tests/blktrace/004.out
@@ -0,0 +1,13 @@
+Running blktrace/004
+be,0,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,1,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,2,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,3,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,4,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,5,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,6,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+be,7,4: queue=1 issue=1 complete=1 default=1 mismatch=0
+rt,3,1: queue=1 issue=1 complete=1 default=1 mismatch=0
+idle,2,0: queue=1 issue=1 complete=1 default=1 mismatch=0
+plug/unplug events with ioprio: 0
+Test complete
diff --git a/tests/blktrace/rc b/tests/blktrace/rc
index c640642..34c7b14 100644
--- a/tests/blktrace/rc
+++ b/tests/blktrace/rc
@@ -37,3 +37,75 @@ _require_blktrace_ioprio_kernel() {
 	fi
 	return 0
 }
+
+# Start blktrace in the background on whole disk $1, writing to
+# "$TMPDIR/$2.blktrace.*". The remaining arguments are passed to blktrace.
+# Returns once the trace is running.
+_blktrace_start() {
+	local dev=$1 name=$2 debugfs_dir i
+	shift 2
+
+	debugfs_dir=/sys/kernel/debug/block/$(basename "$(realpath "$dev")")
+	blktrace --dev="$dev" --output-dir="$TMPDIR" --output="$name" "$@" \
+		>> "$FULL" 2>&1 &
+	BLKTRACE_PID=$!
+
+	for ((i = 0; i < 100; i++)); do
+		if ! kill -0 "$BLKTRACE_PID" 2>/dev/null; then
+			wait "$BLKTRACE_PID"
+			echo "blktrace $* failed to start ($?)"
+			unset BLKTRACE_PID
+			return 1
+		fi
+		if compgen -G "${debugfs_dir}/trace[0-9]*" > /dev/null; then
+			# Give blktrace time to issue BLKTRACESTART.
+			sleep 0.5
+			return 0
+		fi
+		sleep 0.1
+	done
+
+	echo "timed out waiting for blktrace to start"
+	_blktrace_stop
+	return 1
+}
+
+_blktrace_stop() {
+	if [[ -n "$BLKTRACE_PID" ]]; then
+		kill -INT "$BLKTRACE_PID" 2>/dev/null
+		wait "$BLKTRACE_PID" 2>/dev/null
+		unset BLKTRACE_PID
+	fi
+}
+
+# Run blkparse quietly on trace $1 in $TMPDIR. Remaining arguments are passed
+# to blkparse.
+_blkparse() {
+	local name=$1
+	shift
+
+	blkparse --quiet --input-directory="$TMPDIR" --input="$name" "$@" \
+		2>> "$FULL"
+}
+
+# Run a small direct read job with I/O priority $2 (class), $3 (level) and
+# $4 (hint) on $1, starting at MiB offset $5. Remaining arguments are passed to
+# fio. The resulting ioprio is printed by the kernel and blkparse as the token
+# "class,hint,level".
+_ioprio_read_job() {
+	local dev=$1 class=$2 level=$3 hint=$4 offset_mb=$5 prioclass
+	shift 5
+
+	case "$class" in
+	rt) prioclass=1 ;;
+	be) prioclass=2 ;;
+	idle) prioclass=3 ;;
+	*) echo "bad class $class"; return 1 ;;
+	esac
+
+	fio --name="ioprio-${class}-${level}-${hint}" --filename="$dev" \
+		--rw=read --bs=4k --size=64k --offset="${offset_mb}M" \
+		--direct=1 --ioengine=psync --numjobs=1 \
+		--prioclass="$prioclass" --prio="$level" --priohint="$hint" \
+		"$@" >> "$FULL" 2>&1
+}
-- 
2.56.1

