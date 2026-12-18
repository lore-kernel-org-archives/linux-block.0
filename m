Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581397;
	b=LHo/NgaLY1SgLuDa/DinH4byqlfG/iGFtbAdUqRgWJBslBoXzkrcgRKP/CXoB6Ou7FT2
	 y4j6DyH4VUmjNehpJY2k08s1kmzIRg8if6iv4CCC/zjwlCHxw+uNe48mQ/Q4njN1OybyU
	 hiZGHTYhe5iZomnf8HxNRSDFuRAH1aXsdher/kIK4AVQq3gmhPCLRtFDrhIwHDXlNlAHv
	 wko645CNiWcdrNXVBRN9q/CX4MfuzgN7E8ghZfNU9ncgZX/795X1afRoysTKbVuKY4yau
	 1Sa4skwlQ0Mbc5SUjS2W8HE5shkVjkddpE4tMGOWjVoGgK9xFmg1uYLZrpKIDwh7b/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581397;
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
	bh=ii/nLlepSM4y9rvSsROBEyngjBXgo4AnpXzYk4XAVps=;
	b=BeohN13dAZEzOJ1sdpCW5N2N1k6CnpzFLBnlMHd36kQQsC0RY87Pg/d/yoX/H0oUj5X3
	 Me94sz+JDMJxEzmkOJPZpPsJOZAII/7WA5qHnUDgU487ooU1vl8MHJtwFr/T53V4O/hAx
	 vAvpXkOEkTuQ0V77PihNvBp2N6ElwCvDcErfN+YRRO7Az9Snlzs0nt3Cg2adxzLOT0OzJ
	 bhZ1oa+CMZPi9v5W9Sg/cyA+D9M2G7cqmOgtJZNUdeOZdlvMR6jOVpXXrrl2cpEWQGrYy
	 tIcGzgIHahuOV8DU94dlspn6TMRiS2UCGTAvvA97svUiLgyTx0TUQussKnMVMDcrXyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="Z/Ai9j/Y";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OhSPoo4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3BB606A331
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3BB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Z/Ai9j/Y;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OhSPoo4S
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581397; x=1829117397;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=GQW7LlAUEUB5il0QXRLontZQsQQ+frNTacJGuiM3big=;
  b=Z/Ai9j/YVjQWVmtOqcj5/eK16WImLb5F+JDMVZOqJ+y42mrFBXJJFEEH
   RkKcruzrprTHTjDyyW3nQ7lAMpQEP1LcdrWsbG4V1DNsBXU8Ps+Mn/HfL
   r6CUeElDrTY6Ao/9YvL/uJw34F8rctuc0LnPeIEwBGRYFUE17EP1FTujt
   QaUR9OYC/dShgTlLUifQcrlxOun2jAyNJZC/T4j5IDbvT6qeDCiqFdTBj
   7bd0Ki/F/D8OzXlQweKi8n/MfrV/XBf2zJTYyotLElXYh6iPfGYsUP7Nd
   KRctqU+QdQfZXZHC0aCg3glaMDELXot1tyhcA4lOs18s9/xXJB36rrESa
   A==;
X-CSE-ConnectionGUID: PfhX40dfSmOcoiAyin/VcQ==
X-CSE-MsgGUID: 40CzBS90TR6vfxN4r1UNDg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427269"
Received: from mail-eastusazon11011063.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.63])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ya20zA99dRsZ1wXrOr1Pe5BIvQZsPvJNd0eRy282BsR/d/XhVuZmfVPBnn7cJ1fqJDX7mca4jXNb0BrnY8u91mRfRI8wcHsBE8HxplSsYzq6eOHO8aAbu2WVrqYljoHJt+vl3cx4OjYeax5n/nwMGJFMi5Wdy647Pz7nAkz70fJNiJ07NdLbCCxni+4flIwJBxGEOvdwmkn7mUcuGIde5mRo8N7PsWJsQqOUM60E2j9LmiLpkpz5YAJyFXUhy0bAeg7V/J7I2kD3rwuNsQcgI0+lUsqvjl4u6TmaYt6tKhi+eljfykts/rmKf4J48RWMyL8ml8d8v0Q24/8GzQwN4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ii/nLlepSM4y9rvSsROBEyngjBXgo4AnpXzYk4XAVps=;
 b=gGftaQ5uml79+AaaOQioVy6CMMmD+4WEXWD2JN9Yi40hHDqdfEo45+ZI4agCYOmtNiL2jwnAyc9/4rLPINGbiWPo1dzRFGAYqKy2c2dEUv9c1/qpbVUrbRSNbk8Rlzclv7JYY4XpUTWDUKVbqUUgEl3o6hqXlGNZDwIVir6WEPIG7mOgwdgB1XYtyfQl7rnANEK178MN98wYgYL/Fphi8CifAtDs4IT/X+3p+Y/euldY/tKnwToqaD772bKFqR1sHSS5GtRP/xHl8o6EIsWWaCGKoM8Pe6ZucKAF3USL8vJ9Te3eQudEKzyPwZcmkNV0YA12qPXsvK7bxfbVnhrh0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ii/nLlepSM4y9rvSsROBEyngjBXgo4AnpXzYk4XAVps=;
 b=OhSPoo4S5fSGqOEKaQqa+nh6f2nW6IL8aFcAyMSJSxNuD0B6uD9HMpiucrbGE72UOhsvzts5T0aTUAmwUduGOFOy+WCL7JXHh7lYgCfZTbylBplwY6VUUbq8XFFvR6WYP5LiIJbkiDY76c3MmwT4WJHdQUyu32kO3mHZh+AkfMQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:52 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:52 +0000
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
Subject: [PATCH blktests v2 4/5] blktrace: check ioprio output of ftrace blk tracer
Date: Fri, 18 Dec 2026 09:09:25 +0100
Message-ID: <20261218080932.582125-5-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6ea64b73-d849-4dfe-795e-08df5cde4b1c
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	klE3OWlW2Y5JHgPjfslyuw/B2hCv3PLbssVz/zhqOcllGrNKxgm+fuPESK5toXoJZH5LsDZPKdhLjNrNyecrXkbrTf7OQeLAYT/pBEN+/LDE9NwTYMOh/4kjIy79QDNgiyP618DQQsW8Mss1WlYjaJjJiYjFdXgWX4heR0hf5VKlkIIEoFjf4VksesvG9mrKSOB6IsCh4LPQl03X2FhpPM4IYjiH8ue461gSlwfkkGLTQQEYj323n8txlJPfl/VFdGP5i1jJVEDUZzaP/fhINpEhcwbyUKDH5L1CZWXNozDQsGDQuBVswlzi2K04wNNurxtxmssABWWes+o8dp5MUFdnP+Z7XOOA66mRahmbZgrc4VUEe6t5SZrFQxnF8AeFY36mUR6MY/Ms/T4oNlcb5oJmquQY2KkxgMjJDHybv3GyLileRNtd8L3FHqzpPhJWrQT6VZ3baUOSuLnzXBaRkvtYIqJ73/KMwTlEUyASQKz1hC94MSoaxQ0Ej0/Iqs45lrMpFbwXCvG5F0bYGcriDqqTJ3LL4PqHnCg/XNeKMKpFt/vBQDw8vW7FFqgUYUDtyWNFkf8iWuUBOkxlHWdpxzLsLXOQqj3llWeEChSESEiWER3HMdNCJkTcTIg02qLb+sXeFkvgNOtT0XoKsW9RI7vLKriPVvFi/pm9saJT/ko=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Xd4354HPWFbaoxg7T4Gj808DqOeUnibq75Hngrs5SgzmREpJZgfRgfQHogTA?=
 =?us-ascii?Q?77QMocXjBuNe8dNdl23SQlUTiiJBmutTvP6LMDc/yrFaUjB/OKJQmGHm1Dqp?=
 =?us-ascii?Q?PfggA28SvjgvCUUw1Orujgi7YpHBP0ccvjuglORIIZdlYlJqxe0kYUrDLikD?=
 =?us-ascii?Q?pdGT2GOU02GO3LL86jaIa+gu1OfZcDGaveoQvtgVgZ6OiNyOFkCA4y90a77E?=
 =?us-ascii?Q?l0MU24eUlnCGemzD/gcEPlz793MXOEsDgVAi6gHbNvhefMZQRlEIsE+quOhd?=
 =?us-ascii?Q?0XWqDIpydVAVUBkgeEPo/Zyan6gENgKJ6FINyCeJy6QqzcDggAHxmP1JNDUP?=
 =?us-ascii?Q?2LLSVR6+endIrm/tGofoR7l80JFtX1/4OcPmIYyfcdo2/rHlXOlPdw1yQeNH?=
 =?us-ascii?Q?VZfPVbK6/CmylVC5yl15qHFRQQxrosM9mSEgWGdpQOhInwuvDT1DftVxtK45?=
 =?us-ascii?Q?88jZGg9ezWSmDP8Vy16i4VyG5BxjfnxyMDsr2NpOFgzcMFmPWKg4CbHmz4DY?=
 =?us-ascii?Q?4HlKn94crIN2oItEvcN9AUq0trsONkBtW3XMvJk0vjTbzkF9NnvS9SJP3haY?=
 =?us-ascii?Q?VNq5wOt8j1nk8IlFOGHSPMR0nOarPwIbuMqVFxqu1RX8iJhlRYBvC9xIhq5L?=
 =?us-ascii?Q?Y3yOG3FDftEhVh1BshR0NEjzc0THptWWS811rB+KWUc1adOqWIOPZZhiRTt/?=
 =?us-ascii?Q?k9SJh0Xe/Bpzd4GTOJzWQCKJ9iL9LA+cGLlTARcKcIuRJ1yMPBFcLcI8XTtm?=
 =?us-ascii?Q?bXZbMYl27V5K8BNfrphVo1MtaxX/Arc8YisrZ8Fp2KVqKEoxTduiqrZh6aO0?=
 =?us-ascii?Q?BHCX+grzBrUDiUrefBAvFABouq5t2FdZD15wn7TL9q50Pc+LN+Gnqi/x/ISv?=
 =?us-ascii?Q?3CZiLi2suJnESyW7XlcmpdS15AU3QeUV6ZnrbONBu5J0hVd2qMVOF4CauAit?=
 =?us-ascii?Q?HEUpFyq3jPEeWT5VcTfA1yObPA16OR8gNDTtKSTvRp7TMUqKAXPnDzK3Ag2K?=
 =?us-ascii?Q?0BNoW4zooSvW5UL/AiWa3IwuRkcQyW7r45pUYPg3J1DXWeHWktAqTjOJ49QY?=
 =?us-ascii?Q?TIEqSsb9sFLH/gnecySPkdRN/skX/w3tE5dqmh6wjCafw+giJsJ1fmbgOo4R?=
 =?us-ascii?Q?cUpIzXX/xN6YEvqN0noGjZrjbNw/OP/R57QouVD3SZCSfOmV4BCU4OQ5ILuR?=
 =?us-ascii?Q?sYjAr+Xt9D22psdpDrAz1s+KotNHc4/bmn16yc9l1klG149wg3pBQP01ZEji?=
 =?us-ascii?Q?sZkfu9tQApJN/U1iGB+nPOBwmzP3x/YzWoMl0HD9YNsveyV8VSXen9BASbYu?=
 =?us-ascii?Q?8zaQC31OfzGlMd3T3SfV6aCy4xtCTvfS+Gie3s/iKW1/Nah4X2UfXDiQS65Y?=
 =?us-ascii?Q?P62fXONAmz6Iwjj407KSwAPdI7xGe19H5TwwY90qL/vtNSNl8v4agpQetE63?=
 =?us-ascii?Q?laLtBRI1nYP5EOyx1ZEb2SrJi21NA8rsOO1jtIveeS9uz5twGBSqLtL34p8f?=
 =?us-ascii?Q?x+ilonAjtkpfVIQz/ToG3MrDWMqFOqsD73yi9Exv0ApGsTxMWYRuItO7ZFi3?=
 =?us-ascii?Q?eJ+95YVsRwdzYYmdjgbjr7dGW1PF2HCY/42/e+7jQ2d6LEWgd86JMKno0GZq?=
 =?us-ascii?Q?iNkGZMDWSonhQi9Adu1TnUi4ZO3iqoqtluSD0fjIJlZq0Egd8076HfUPcLON?=
 =?us-ascii?Q?JPyQ3fbRwBjnj4Kucm6xhrklXo6BjgT6MPxbtQaquOYaAnrRQNc33vKsQOKR?=
 =?us-ascii?Q?gL34+Y2nzuz6EjYWGSJIXQLm+D+9R/onTQfpqqqRkTBAzCx1PsEIV83xNUjq?=
X-MS-Exchange-AntiSpam-MessageData-1: C3UsX5Hdajx9jInyhURimHW5h4+2zDTj5E4=
X-Exchange-RoutingPolicyChecked:
	E/XY+iOBbFe1hymEICAZeW+L+uADe0NwRZAUVG1l3bTF7tWsXLbNTYe0xyUkC3RA+xUOC7ygkSTtVcmHGZc1EGIGaSDsBUWL50j0WrqiOBmR7jiNYlT1sTMmRZrY300Ifc5SgMRV0TtRh7Ut+bP7mH5EDatzcotqBGFc6a3R7wwB9EKfBuVNirxBDXJg4Zv2OmW1oXB3kS6CiM4VTGWVsLyzUVfR716qgXBaL7rB6VfGFxpsha3UVEP0Zs89t+FSDOvBTA4FxKEBk5lxU3Aa6+CalmD319j0eI/saN0VAuiTvSiDWZlxIfsWGAww+RpPaFIXh2vZD43Ydw23+Wn64g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	64WcbSQUCF0vwbYJW/2d4dnD8l0smfzZlw1obfn0xgnq+iUSwuq+h+hegfXgTI6DC6UQFCrxDyfqHVEAHt6KPp2B+zdc3wgwsqRY44WtNyvyXG5j82YOqlazOTjXUkoLR04LwWcD0ldtIHnI2Q/u4RlpBiV4X8jmmrjlbzObSr1kykhVZ1OihKOsmE5JqDiN0Ijz3+7XMt5mPM3CEI0z34lTLRtyVUgX9XCym47zYL+7611POCS7Yl7vxT1o4jm7pfsygetUtCmOQdUPcLIeSXuOsPsrYK0qdp591k5BN9W5mkPGOlmn/U5hbVp2eLK2PJzbV9XKufoY+GQx6rJjDEz/Xhg7DEi+iML+8UuARxYOeZnQOYYBhirSfBT6dsh9VmIiqSQz48I9grAiZR5FJu+CwtWZquHbhY+XnsFaUH9x/gFiqxZrlwtB3k1WU5+t2BEgsi17vNMFabioswk/cVgFPtpFUWqVVWqd0z1wcW+IAxj5vhgZ/kqIbDBhaPuX0HUY35DHex8dNbBKYsk3xovxI/K3CLTfcUP819CbV2AR+74GexuOe4nLykKyvW+Qk0r+w/d/RRy+BO+MNfOFDyHf259OqbozPKDIb5RJgsGPJqnD3mWDXP0lFDkvpe28
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ea64b73-d849-4dfe-795e-08df5cde4b1c
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:52.3486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LL03OGjUxJoXlWn1I4upUno5saD38rqMY6xox7CMEPpxQjDGqHhh0DmT7bAeJ29dphwDYNyuZnoDGkrtXiYWEjd8I5LneuwQHzzNT87vI+k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

Check the I/O priority output of the ftrace blk tracer. With the
blk_ioprio tracer option set, events carry the "class,hint,level" token
after the RWBS column. Without it the output must be unchanged. In
neither case may the trace contain "Unknown action" entries, which would
show that the __BLK_TA_IOPRIO action flag is not masked when decoding
actions.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
---
 tests/blktrace/006     | 78 ++++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/006.out |  4 +++
 2 files changed, 82 insertions(+)
 create mode 100755 tests/blktrace/006
 create mode 100644 tests/blktrace/006.out

diff --git a/tests/blktrace/006 b/tests/blktrace/006
new file mode 100755
index 0000000..2ccd882
--- /dev/null
+++ b/tests/blktrace/006
@@ -0,0 +1,78 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# Check the I/O priority output of the ftrace blk tracer. With the blk_ioprio
+# tracer option set, events carry the "class,hint,level" token after the RWBS
+# column. Without it the output must be unchanged. In neither case may the
+# trace contain "Unknown action" entries, which would show that the
+# __BLK_TA_IOPRIO action flag is not masked when decoding actions.
+
+. tests/blktrace/rc
+. common/null_blk
+. common/fio
+
+DESCRIPTION="blk ftrace tracer prints I/O priorities and CDL hints"
+QUICK=1
+
+requires() {
+	_have_null_blk
+	_have_fio_ver 3 36
+	if _have_tracefs &&
+	   [[ ! -e /sys/kernel/debug/tracing/options/blk_ioprio ]]; then
+		SKIP_REASONS+=("blk tracer has no blk_ioprio option")
+	fi
+}
+
+# $1: value of the blk_ioprio option
+trace_ioprio() {
+	local opt=$1 lines
+
+	echo 0 > "$trace_dir/tracing_on"
+	echo > "$trace_dir/trace"
+	echo "$opt" > "$trace_dir/options/blk_ioprio"
+	echo 1 > "$trace_dir/tracing_on"
+	_ioprio_read_job "$dev" be 4 5 1 || echo "fio failed"
+	echo 0 > "$trace_dir/tracing_on"
+
+	lines=$(grep --invert-match '^#' "$trace_dir/trace")
+	echo "$lines" >> "$FULL"
+	echo "blk_ioprio=${opt}:" \
+		"issue=$(grep --count --extended-regexp ' D +[A-Z]+ ' <<< "$lines")" \
+		"without=$(grep --extended-regexp ' D +[A-Z]+ ' <<< "$lines" |
+			   grep --count --invert-match --extended-regexp \
+				' D +[A-Z]+ [a-z]+,[0-9]+,[0-7] ')" \
+		"match=$(grep --count --extended-regexp ' D +[A-Z]+ be,5,4 ' \
+			 <<< "$lines")" \
+		"unknown=$(grep --count 'Unknown action' <<< "$lines")" |
+		sed --regexp-extended 's/(issue|without|match)=[1-9][0-9]*/\1=N/g'
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	local trace_dir=/sys/kernel/debug/tracing
+	local dev=/dev/nullb1
+
+	if ! _configure_null_blk nullb1 size=1024 power=1; then
+		return 1
+	fi
+	echo none > /sys/block/nullb1/queue/scheduler
+
+	echo 0 > "$trace_dir/tracing_on"
+	echo nop > "$trace_dir/current_tracer"
+	echo 1 > /sys/block/nullb1/trace/enable
+	echo blk > "$trace_dir/current_tracer"
+
+	trace_ioprio 1
+	trace_ioprio 0
+
+	echo 0 > "$trace_dir/tracing_on"
+	echo nop > "$trace_dir/current_tracer"
+	echo > "$trace_dir/trace"
+	echo 0 > /sys/block/nullb1/trace/enable
+
+	_exit_null_blk
+
+	echo "Test complete"
+}
diff --git a/tests/blktrace/006.out b/tests/blktrace/006.out
new file mode 100644
index 0000000..3396640
--- /dev/null
+++ b/tests/blktrace/006.out
@@ -0,0 +1,4 @@
+Running blktrace/006
+blk_ioprio=1: issue=N without=0 match=N unknown=0
+blk_ioprio=0: issue=N without=N match=0 unknown=0
+Test complete
-- 
2.56.1

