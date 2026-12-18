Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581396;
	b=uc0+QSc13JHvGxm9mvXvbbjclsbbDF/+CoKSTsZe1yRIlKKoX60HS2zlT1tvN6n8jT1Z
	 Z4uVIn6kOvjA9ydCiXNX97bZe2wRo/QbtBneTtjFwjGjq7dT6CwYkZeWxPMjDRdVi5WZH
	 3g1Lw1ey/oT2jLWIIXJdsyJ/E8EQJXkqrk7yE6oL1ObfjuNpCTmAyXLxUChgn8QGeF/a5
	 WeTf55VKT+LEgJ33yZllECtmPnRNKZo6dm2FY7n26pc7kdtY9uBdDTyU32YSZT2WMPlJP
	 x49CeSRSxkxk+4m+WUSGPqRFYhjJDh4UJum+BOmqfkwbS2gaTykTsFtfIK2le/jrG4A==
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
	bh=PkwjthIDFHROO72o8CZwLVx/JeObOZqF1n6QdXhZoAI=;
	b=EPtQUESpUWH5odG5ElJ+cbg8dMsmG4lT5CFqpPec6c4wWVXZc3XXJkBBOSLIO9MCcV76
	 rtDqZSWuRQKFG4aa70NQgs6zQ6vAEzgataJCwfZzXEgq6KTC1m2E8Bc7jPpRG4e3P/zRy
	 eAEH8EPJOTnPpUPKQE483oMxv1mWvHwWeEtqFsXirhWqwfrZQmJX1biEBUciC4nXIJfdw
	 FoIDkoxRGKwnjcSNZEsot/LFHyB2kTYFHTOK12p/V6UOCvOP35KUBwNpwzbNt4hhRWdZZ
	 RIEU0lSxzlqf24ZRETROWnhMhhBynjKahfvMNnMxu2lCOPPSzlcHPJ9PqnCZnxfth7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jaFdCyNz;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aimYbOYY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04813606A32F
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04813606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jaFdCyNz;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aimYbOYY
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797581396; x=1829117396;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=cyklvtDc3beOZ7Az4VjocGSfCCccaTNpcsZbiK+KwRM=;
  b=jaFdCyNzerUDb1nWr/MbcDcjQIUn1G829xfc0mo/juYeJ2x18tmDw9fw
   oP88RiqEJs99YuGU9Oq2OKVZM/wNCfl8hsj9gN/bfgOnSEJcZwQ0RX/fa
   BgBUeC4YUQf6kWNF8He3vEW4FzDS6Xw0HZ5kG4bMvgc39wawygLLRVMxv
   XnpyoDz5MJiVSiqBFPR5R/PJD1eHt1YTdCU8oOBC2svqWeKOX8Wt4EJhA
   IIlIe7BsOyzet8KNMIEtrpDpJCNX7OCLxZiSvRyPMJzWPV9sSzCER+obH
   Gg+EuVakepqZxvkx8bMiKxdSqRap4J98twcB8+Mlwq2w5P1IjyrbIGYY1
   w==;
X-CSE-ConnectionGUID: BBYyZy/ZSEChfomE0OQqbw==
X-CSE-MsgGUID: wxjjLMcHTRqjqEuJXDI30Q==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159427254"
Received: from mail-westcentralusazon11013044.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.44])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 16:09:48 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kxlR95eVWDBaiT3eA3z2U4OOFcxkvfY8Gf+z0shj21TgVjRI6HTw1gvQFTIkpjp5ndvYNoK9ndAXycZAxg2IbjjHeM1Wm+P35iSiDg5P8fohtoGVpuzlhBV5XEJ3/QrQBnEi6Hu6VhkdbjZ9cM5eLmQ6r/fXYhFmfXUanwSkLaI7iPpYvZfrDhn56nTtmI5dQKQSs4U2er3dRVvqIOONPP0CB9dV+gBWBCLXk69qnDiJgaNCNZRBF4f28CFqJcKwZeM9r9lIX/KZ+0JNKDI7OZ/pJq+HVKHtNBDJe0YV4Fjg912v4gkHpNCMb7YtMWRwwSGjAPsBuApgNHh3kbDURA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PkwjthIDFHROO72o8CZwLVx/JeObOZqF1n6QdXhZoAI=;
 b=heQ0pCvaRl1/jCxHX2ML+MEtpo68H4yjUILocgLcC0sMDaLBfW44aXsGtL6NfWJR3WSAJ8gc23TiB0TM1mlM6dOjM4Ka0T+FkmB8mjFAJ+F9tUPPn60ri2WcaRfadeZaJ8JXnUO9EvtbkDRVaNNbzzfTvBRVleDT5eYkkrq0PEGoMnmc25gT5olNdZUDbpLGfuJ3vO/OSIc06/H/HT08qNYbDZJ39iZLOdfGp0yCq3Z1Z4U8rR523WSpy48sgdvn1iIE22BHYJF0l3U+WSXhB+LjPAuHBmPie53iIkkzRApMMG/zNyNwL7QjufcXeMVH14tyhAwunizyHuiBU9wO+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PkwjthIDFHROO72o8CZwLVx/JeObOZqF1n6QdXhZoAI=;
 b=aimYbOYYmyvRhAF/9PQ541SRpgy3/T2cDdKugEuQxnsXA6YWtMbFOzrRJZ0GvAi2aXG18F10iSuHjm9oZQNOrIGTIrNmDLuSqxtdBlHuL2Hr6tvQrKOzoWcpj/3uT4QX9nkw1fpBvCDxzBbdQBnLvgUHyZ63LGgo9kkPQr7MMag=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9229.namprd04.prod.outlook.com (2603:10b6:208:529::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:09:46 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:09:46 +0000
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
Subject: [PATCH blktests v2 1/5] blktrace: add blktrace ABI compatibility check test
Date: Fri, 18 Dec 2026 09:09:22 +0100
Message-ID: <20261218080932.582125-2-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3db3371c-d9e8-43df-4117-08df5cde47d9
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZnWeyoMf6Mh1v3kw/zmAsER7cvumbbmvAk9rh1sxUVUnc3Wak0U7aPdtwAoVyhD9pOYG88gOMKy+YCZCKHt+kXNpejFJyPlOzUkj80uElPFc9ud2GFJG1ur9Ir/26kwVcn/CNUlS3q9360oXkpp6oDx2S8gQm8NuItqRdu9ZkRu7iGbjd6/CzyX61ia5lUS+bNM36L9FG5QQVXw/hn51DHJP/hk4wBM+onZhWDBNtYTJJ14mY3ESIrXnuxzOM5wMbtyZSprnPuVjnoAQr2a3ya2qrgTLN6suDLesFRZUZcoAMSLAh0DCBPywZspNjmlLtYbCa/ymxkgV1F5x+xxQ86mY6b263Nz9QrMztv1Wr79a/2CBFnOwKRyUwSekt/mNJ69e6UZnvTjq3wF8mVOpHOlGlOKjlaqE9y82WF9ZXK373Z6lF5Z1PNPCC/3kle4Qse8fJ0coSbmzmg59BfFHzXAGP5uTr5dvg1FIfh7ixwgqcUMvSTZOag9M5No3sHtjnq5N+vxxLvZU37cXAsG7JX0iymeTD3+vwWXydrw6ZHDN7ayWRXLxDeCxrX3rwwXHOMuRaFFdBGr/lXTS+SnvB6EZUL99iFOyh5iXsolxVlItKK5ijboWJtMV2We2a827ILd438cBHiw2XDrW99WjpbNToEgKzfV1Eu/VDF1ySuM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LcNMNkt1cyX6Gf1IAbBlvRphM4GicB34G3SWxnUXM2jWc57zRRPb2qR9p7qE?=
 =?us-ascii?Q?Wbv+TYBRaDFF/ybCaFqvpeopVRAQjcfcqyWshcbOxKaWyIvYjcg4jcaJAkEM?=
 =?us-ascii?Q?1Ljr5QymIVUPcaJzy453LNDq5uJRlOrzVlYwn2SSvvaHWQUTWFB8/XCSAqcu?=
 =?us-ascii?Q?jKzEmKpQLHG8vTtA72BFxGUKfW3xRYE86P/0OKvxF33PFbVu5fLSQHurNpd4?=
 =?us-ascii?Q?vaOYYQAAeNymLcsyaX9CZU/4bz+Qv592+wpLHGBcWfCnNcmju5N1svtMWvUP?=
 =?us-ascii?Q?M7Wdgyc+XHjNI+y1U8Odkip244hiiuCGdauK5V9X8KcAUHVT8aGby4M8mSKs?=
 =?us-ascii?Q?0Y4OLEUHvp9dwXu0lrcd8QbYWzMBHKa3zyyCsg7dPBcKT9p/dhUE64tNM8Oa?=
 =?us-ascii?Q?I/1e2FLFaUUqzno2aMZkFGA3WZuzrnIi/HifoynnuS9XBwjcYi680RBkXZqg?=
 =?us-ascii?Q?R4n19CmlRFOtvIfsY598DpQXqcQ0wFqw8ftBO4fBBHIWLyZZYDI5XOL7g0a7?=
 =?us-ascii?Q?Ih51pQuSjkhSEp9o8x0G5zKgCS6EKLRk/UUmdU7qCZOlSnGRLRaip11Jhr5n?=
 =?us-ascii?Q?xtUiGrALyvLVbFKMn4CPDxRlIoIRX1BG+LehsToWu7OZBNwvaoz9miDQ4fk4?=
 =?us-ascii?Q?gpS2hGrNezTPW+ktTsfAAvxJ9a9HFRi1ZsBEkTf+VOGDWg8pU680oQjN2p/m?=
 =?us-ascii?Q?hIZREsEU8HKBrtjZyJeRUVvIafIvT0zT4pTyQMwEOo9jMP1eSxfTOgQbFidd?=
 =?us-ascii?Q?VTDO0OdVhOJlZAa4Ih7cGoVfBLnjLh986lax8WIRJuAnsAh1DFes20bFiJLi?=
 =?us-ascii?Q?Joif88fdoqxWW57kkMUAVDj9K130kOy4bcNZmXyfDbyanv+ZAJr7JRzr8Bpk?=
 =?us-ascii?Q?fO2LsMggGpSrYWwOwYER4m3zX9xklW7HDL60b87ZiS+AEiXVXRnu86RHlLsT?=
 =?us-ascii?Q?fd0EHOQk+cGr+XWyI5+DxZXb/xpt0q8vEG3tNwcxFy2BWsD9tCprg7t8dXnx?=
 =?us-ascii?Q?vaJKE/oI7QjJ7IqOXE9H6miIK0LrtA/4RUYvqeIEx37P8yvWLn/Ebjn+zk6e?=
 =?us-ascii?Q?AdIAbiJy6BTVwV2Rn1G1qHNo7OzAR2lkNVF3wz9gD6lcyHUGfs2GqsMitiR9?=
 =?us-ascii?Q?oFw8rCoq/EHIDOO8RQYWOOGfsFVrbOjJaICXw9uM9v20uXUHXlfX19vTcQr+?=
 =?us-ascii?Q?YevV5ebjCYrnypEp8sHp4eE+tm0eFgASe2WMQST7oOrWCdlbqPehLjER0qfP?=
 =?us-ascii?Q?EBx9ap580lcgqHazmqMQBHa5zx0QE8EtgYXSpeeyIwLzYS9XUJmJ3Aou3jrg?=
 =?us-ascii?Q?RgGfQ5a9fMfFsHwJXy2y1qHwOmIqqe8ZPKIwuFeC8sw2W4+LoyEwa1XemDn9?=
 =?us-ascii?Q?Y04EINCWuv2NuY+wVTx89XkWrUHZc5hQpAB2nDN4Edkm4YV0JUcMlvRpbRPz?=
 =?us-ascii?Q?chNC29UlIC5h4+nWIUV8C8k0XotVmp0JhZ16ptA3Py7rPcm/yWCc3rZZSAVZ?=
 =?us-ascii?Q?1VbTPPtpppNtbfsjZMziSPv6ytL01uSj/cSq5f5Q+yxdfOfV1tL6v3MWRbwe?=
 =?us-ascii?Q?1dls/yRULJxKfAx0EoTkzbTXbe4flu9/R2q6ofkaii7Yv41c6+zrvEUSRCEr?=
 =?us-ascii?Q?sCyBVu9mpiORu1S/04hc42etfKL/60qHYzf508QzCfAndhifICzLpywFF+11?=
 =?us-ascii?Q?SUift8GZ/nHxEeAcDzaM1TVnhB+HFiqUBeWr05US9ddWJuAHsyBS/ByBh5hw?=
 =?us-ascii?Q?/rypMPdbG6PXndEUoDSftBHsUjtasDql0Gg0EdtTj0HDA4kIJc8lXhErnTaH?=
X-MS-Exchange-AntiSpam-MessageData-1: IVUYCJobcNzIz6i6nYopBSaJy1wL33cV8ws=
X-Exchange-RoutingPolicyChecked:
	i0kgCQ4EUKVQrW15TrKHCf4AoNp50fksHknQRr/gsUPLVsmdiO5X4JGm2tSb1/we9c70UA50fFKDG50wWuInSCePhD9CuZHsMtjRKjbnZmUVbHHEGOi0eqtOpKxIFd8PIbPYZHS8WgPNga8c4RsSU4ev8XvMvHiB8QF+MpY+nz4kSFjlj2uhkZ7RjUIPI1/iiv7QhznJ9ll6Dcbwf2SfSWz/CxfEkyTw/YlI0PYwJRH6pnQa4iZmaYMrHkY52d15NQWSmVeNO3e8Yc8X9UTD5mz9eryycWgH8zIzihEVdPC7XOcy58pYJGCXVfkDdIdvXawi/JIGQXnj2R+f+rs9nA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nVQj9Hoi6TWryijbI38ZR3ezAJD39uZruvpG19XKGOvFHMFvzcw4kc+uC1XetamhltF/8f+kJo+H3/85/dSVPSIsjlxcHh9wlMAPcFrW6jaoAhDQNaQgeAG0tLLKDB34InqsTysv15bGycSWjq7ww4iZVkGgUwdZMKNY1WDN7jfVSSYGUtVTKtZC079GGDAmBjNGW/p2xhQBt3cNet4XB5j/ZDk/wZmNNypr4o3TctZ02YR4tXPagTUk83H9AOKvb2TFg7NgE11h4vhi1dUfTP1n3GbZ1UXRoGT6kN15SHfVvCedM5FYEwZ5i+mz6aXVPanxyIJrAF9v7EOos+yzYTGRO0v72CGlOH1NqtBWOObSK5hAFgzrN/GMwX/oOhArl4/2Peb05F3/wxg1E+FzlS5Svz9TzwNilftiIVGcHMjd3E0TAfWpkSxD47W1XlbMqiZz/mi4j5h5WWY+KLD2Llv6EmF4+KpVid3EhGXKJpsCFF9Vvd+IchFfEEB+GYjxeFtVxiuUyPusHP0Z9ptSh04DMwG4stMun+o6P7DQpDWnXEIZOe8Tj2vxxVO5X+I3GVkcaq96EOuLVZjftS0eQHd/uHAG+XL3sZl+V+cFMW1+r9mO0BjZIk4yfhKEbicj
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3db3371c-d9e8-43df-4117-08df5cde47d9
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:09:46.8655
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tJqOk9AV49gtWKIzMgFylYnAeMLQ9R09T4vkXXNFwy2Wc15U3VV3xbwOWqrmTtOSI58d3ca3cCxtlDTbk1MGmQPEk5rPFY+zhxQnF5aM76s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9229

Check the BLKTRACESETUP2 flags ABI: BLKTRACE_FLAG_IOPRIO is accepted,
unknown flag bits are still rejected with -EINVAL and the existing v1
and v2 setups without flags keep working.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
---
 src/.gitignore         |   1 +
 src/Makefile           |   1 +
 src/blktrace-setup.c   | 108 +++++++++++++++++++++++++++++++++++++++++
 tests/blktrace/003     |  51 +++++++++++++++++++
 tests/blktrace/003.out |   8 +++
 tests/blktrace/rc      |  26 ++++++++++
 6 files changed, 195 insertions(+)
 create mode 100644 src/blktrace-setup.c
 create mode 100755 tests/blktrace/003
 create mode 100644 tests/blktrace/003.out

diff --git a/src/.gitignore b/src/.gitignore
index c299ecf..cbe70ec 100644
--- a/src/.gitignore
+++ b/src/.gitignore
@@ -2,6 +2,7 @@
 /bio-bounce-read
 /bio-full-trim
 /bio-trim-pin-leak
+/blktrace-setup
 /dio-fallback-race
 /dio-offsets
 /discontiguous-io
diff --git a/src/Makefile b/src/Makefile
index 5af0c9f..e5888b8 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -17,6 +17,7 @@ C_TARGETS := \
 	bio-bounce-read \
 	bio-full-trim \
 	bio-trim-pin-leak \
+	blktrace-setup \
 	dio-offsets \
 	loblksize \
 	loop_get_status_null \
diff --git a/src/blktrace-setup.c b/src/blktrace-setup.c
new file mode 100644
index 0000000..bb4c57a
--- /dev/null
+++ b/src/blktrace-setup.c
@@ -0,0 +1,108 @@
+// SPDX-License-Identifier: GPL-3.0+
+// Copyright (C) 2026 Western Digital Corporation or its affiliates.
+//
+// Issue BLKTRACESETUP (v1) or BLKTRACESETUP2 (v2) with the given setup flags
+// on a block device, print the result as "0" or "-<errno>" and tear the trace
+// down again.
+
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <unistd.h>
+#include <linux/types.h>
+
+/*
+ * Private copies of the UAPI definitions, so that this builds against kernel
+ * headers which do not have BLKTRACESETUP2 yet and does not clash with headers
+ * which do.
+ */
+struct bt_user_trace_setup {
+	char name[32];
+	__u16 act_mask;
+	__u32 buf_size;
+	__u32 buf_nr;
+	__u64 start_lba;
+	__u64 end_lba;
+	__u32 pid;
+};
+
+struct bt_user_trace_setup2 {
+	char name[64];
+	__u64 act_mask;
+	__u32 buf_size;
+	__u32 buf_nr;
+	__u64 start_lba;
+	__u64 end_lba;
+	__u32 pid;
+	__u32 flags;
+	__u64 reserved[11];
+};
+
+#define BT_SETUP	_IOWR(0x12, 115, struct bt_user_trace_setup)
+#define BT_TEARDOWN	_IO(0x12, 118)
+#define BT_SETUP2	_IOWR(0x12, 142, struct bt_user_trace_setup2)
+
+static void usage(const char *progname)
+{
+	fprintf(stderr, "usage: %s <device> v1|v2 [flags]\n", progname);
+	exit(EXIT_FAILURE);
+}
+
+int main(int argc, char **argv)
+{
+	struct bt_user_trace_setup2 buts2;
+	struct bt_user_trace_setup buts;
+	unsigned long flags = 0;
+	char *end;
+	int fd, ret;
+
+	if (argc < 3 || argc > 4)
+		usage(argv[0]);
+
+	if (argc == 4) {
+		errno = 0;
+		flags = strtoul(argv[3], &end, 0);
+		if (errno || *end || flags > 0xffffffffUL)
+			usage(argv[0]);
+	}
+
+	fd = open(argv[1], O_RDONLY);
+	if (fd < 0) {
+		perror("open");
+		return EXIT_FAILURE;
+	}
+
+	if (strcmp(argv[2], "v1") == 0) {
+		if (flags)
+			usage(argv[0]);
+		memset(&buts, 0, sizeof(buts));
+		buts.buf_size = 4096;
+		buts.buf_nr = 2;
+		ret = ioctl(fd, BT_SETUP, &buts);
+	} else if (strcmp(argv[2], "v2") == 0) {
+		memset(&buts2, 0, sizeof(buts2));
+		buts2.buf_size = 4096;
+		buts2.buf_nr = 2;
+		buts2.flags = flags;
+		ret = ioctl(fd, BT_SETUP2, &buts2);
+	} else {
+		usage(argv[0]);
+	}
+
+	if (ret < 0) {
+		printf("%d\n", -errno);
+	} else {
+		printf("0\n");
+		if (ioctl(fd, BT_TEARDOWN) < 0) {
+			perror("BLKTRACETEARDOWN");
+			close(fd);
+			return EXIT_FAILURE;
+		}
+	}
+
+	close(fd);
+	return EXIT_SUCCESS;
+}
diff --git a/tests/blktrace/003 b/tests/blktrace/003
new file mode 100755
index 0000000..b89b803
--- /dev/null
+++ b/tests/blktrace/003
@@ -0,0 +1,51 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# Check the BLKTRACESETUP2 flags ABI: BLKTRACE_FLAG_IOPRIO is accepted, unknown
+# flag bits are still rejected with -EINVAL and the existing v1 and v2 setups
+# without flags keep working.
+
+. tests/blktrace/rc
+. common/null_blk
+
+DESCRIPTION="blktrace setup flags ABI for I/O priority tracing"
+QUICK=1
+
+requires() {
+	_have_null_blk
+	_have_src_program blktrace-setup
+}
+
+# $1: label, $2: v1 or v2, $3: setup flags (v2 only)
+try_setup() {
+	local label=$1
+	shift
+
+	echo "${label}: $("$SRCDIR/blktrace-setup" "$dev" "$@")"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	local dev=/dev/nullb1
+
+	if ! _configure_null_blk nullb1 power=1; then
+		return 1
+	fi
+
+	if _require_blktrace_ioprio_kernel "$dev"; then
+		try_setup "v1" v1
+		try_setup "v2 no flags" v2 0
+		try_setup "v2 ioprio" v2 "$BLKTRACE_FLAG_IOPRIO"
+		try_setup "v2 unknown flag" v2 $((1 << 31))
+		try_setup "v2 ioprio + unknown flag" v2 \
+			$((BLKTRACE_FLAG_IOPRIO | (1 << 31)))
+		try_setup "v2 all unknown flags" v2 \
+			$((0xffffffff & ~BLKTRACE_FLAG_IOPRIO))
+	fi
+
+	_exit_null_blk
+
+	echo "Test complete"
+}
diff --git a/tests/blktrace/003.out b/tests/blktrace/003.out
new file mode 100644
index 0000000..5fa47cd
--- /dev/null
+++ b/tests/blktrace/003.out
@@ -0,0 +1,8 @@
+Running blktrace/003
+v1: 0
+v2 no flags: 0
+v2 ioprio: 0
+v2 unknown flag: -22
+v2 ioprio + unknown flag: -22
+v2 all unknown flags: -22
+Test complete
diff --git a/tests/blktrace/rc b/tests/blktrace/rc
index 04c599f..c640642 100644
--- a/tests/blktrace/rc
+++ b/tests/blktrace/rc
@@ -11,3 +11,29 @@ group_requires() {
 	_have_blktrace
 	_have_program blkparse
 }
+
+# blk_user_trace_setup2.flags bit requesting I/O priority recording.
+BLKTRACE_FLAG_IOPRIO=$((1 << 0))
+
+# Check that the blktrace user space tools support I/O priority tracing.
+_have_blktrace_ioprio_userspace() {
+	if ! blktrace 2>&1 | grep --quiet -- '--ioprio'; then
+		SKIP_REASONS+=("blktrace does not support --ioprio")
+		return 1
+	fi
+	return 0
+}
+
+# Check that the kernel accepts BLKTRACE_FLAG_IOPRIO for BLKTRACESETUP2 on
+# block device $1. This needs an existing device, so call it from test() or
+# test_device().
+_require_blktrace_ioprio_kernel() {
+	local ret
+
+	ret=$("$SRCDIR/blktrace-setup" "$1" v2 "$BLKTRACE_FLAG_IOPRIO")
+	if [[ "$ret" != 0 ]]; then
+		SKIP_REASONS+=("kernel does not support BLKTRACE_FLAG_IOPRIO (${ret})")
+		return 1
+	fi
+	return 0
+}
-- 
2.56.1

