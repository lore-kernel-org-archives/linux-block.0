Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798537277;
	b=w2+4dOo9rW9uVzWNmC3C9dIe9ZpGy5IbK+LodhzIbQu3Ct9iJoRqYYsNJlVkvSacEGxS
	 oGgX+Oa/8n8+NhplqOJu6i5oXCZwOef7SrZmn6lLo6jXhyX0+OI3mAa/Lotqus8QkBR1T
	 30Xe3hY1zt3H3AeRRAQjvY3zSettQUwJV7bXZLorbbxzn5agkkVzuuWsflFVMY3cva3Az
	 1soHBsUA3pK6SH4zbiItpUTzIrAO6T5uSA0vQtVhmkY8fy/xKxThGb0FZ4wP1YZeDjiHc
	 q7OXRCVxCP8Qmwtwju4F4URFODsRE1LgEbhhtEnZKaZjYO8eqjNAqA/+Wv6nfbtq9RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537277;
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
	bh=jqQ9v1EKuBI7nLLZI7KBsI1GFC+B2/+jWMDu3QYzVlA=;
	b=zzZSxYGM2oWNvnRxG1OzE4qg5ZLfojjn/AGACxegN3UY4VKVHGWrH6+GtUu9meBz0sVL
	 A57BeONog2DqE/GTg5T6SctviatyGeHyjnjZ11d2d4S30r1C98digVSI1Zjq/R//+Chld
	 /2WEcysD1ZN1v2idvRU72CJg1y1lHqvo8unP5khXDguEM6DmrOyJzXLFk/0YF4LBMTUvS
	 0Xg1yK6P26uKr6jbqRuKx7/JYDv9FEd3HDQUJ8r3HRmN6zbVzIF7Lkxpu7PWbRiPgKDJP
	 houOPCBEykwDd5D085XrV77MODK3eHShx80JZugQQ+ITIzBp3PAVjQgoStYawjqiuEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="Gs7+nl/F";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=HZxF7xhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBD0606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 09:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Gs7+nl/F;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=HZxF7xhL
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798537276; x=1830073276;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=+Ox4eFN7UpAAQsL7390Nh3u6uHmywxLUf40ClSb2gQU=;
  b=Gs7+nl/FnHAM5Ocye8kzgszEDKBapLRXTcTSt0iC1P2MhwZ6It1ZGXIc
   jplznN5YSwpLdYPpTu0e4igTX1Oq7LddQ/cFBUO8IwwuVc4DXsckQFIQl
   63juSY0ev9O8RnM3v7Q3THAkKT9iapkKFSLABsQoDb/TmI1BQAMFiyRb3
   x8AzW5xeFu/RZ+D7KEGmOzCO+rONv8mTePOd7DsohGke2nv9m708cUHAS
   U03yg+Md7OMKHnSh3YD7yio8KW+G2IG0hmZa2MerCy+lKKtjRC03TVEOP
   RSRhav/VzfLUpVDrjkMITPzRQpWGlfsBSxNcICe8Yn6eCySDrfk6fyokB
   A==;
X-CSE-ConnectionGUID: 53AoRYeRRt6KGXzUlQfB4Q==
X-CSE-MsgGUID: K7gB3kxMRlyGgcm+luHsCw==
X-IronPort-AV: E=Sophos;i="6.29,133,1794844800"; 
   d="scan'208";a="163486921"
Received: from mail-westus2azon11010032.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.32])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 29 Dec 2026 17:41:10 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=INeQLxFnxXFLlS/mziC1IDtLQ3CEE9BIbdojq2N12+ea+2/TNxNamkHNIC3Ut7HwReBaFzCJQCZFa6gyJywyTNVOFrxLQHQse86RS7UvAeo6pL/llL/15IQQzsl86PvMTvcu5XcO53aObr0JVrQydaQdxIqOT6UwXXu0nwbT6aXbbrjdE0sAOWBrnGaeSI7NqV/IPuvKTjyj4QA6PbcGs93TXH6JLq3jPlM6ufSlUR3NuFnvGZMaQ5VpPRUgM9JizJcdkuvz86OV3L80rbfJZ0ur13O36ndBQNcNkX03PUAUVePU8Cp0I07cUy1v64Jhdy1b1edXZE37SrGgPQXh9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jqQ9v1EKuBI7nLLZI7KBsI1GFC+B2/+jWMDu3QYzVlA=;
 b=OlWXKhOKhyXst38GiTtKnzzykn5VyUHxEJbEdb1hW7UrTcBUW8AnQ47OSCHeA32/eBUhvmSG1hO8TdqhEIRtxJyx++kAoUul/3my6AIptfNNM8uBygI0ufW45qfSO2MqCrtVGsFbtnLHAfIBhaobYD6HsdPeLQmJyZ8AhxFdbepAA2dP4DR8uwdSI+Rq7D/3TWoq3QzGebOejMCv9FIHVr1+tlcDpLydtmOa//NjSuctX7LsECHm9j1TGFokRPZ/DCwbW2uX0ZYUM5oRHrxDpI+8mMaU4pZswu6zsF0HViJm4eI7VBWwqvFj8uHawyq1jGn1I00snOc2As70fvwQrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jqQ9v1EKuBI7nLLZI7KBsI1GFC+B2/+jWMDu3QYzVlA=;
 b=HZxF7xhL7+J+LOK5Qly2yTAENV27GAEHR0ddqmIeE0bm9EF/v/KkDce3SYai7Cxl8T+m1x5OH8VQHEWIAUcIBYAOzdVRZT1Z4fO6nvFkPE2lHtAvoqEpqclNfcSeHw7Scr6kpNyvDZU3/vOk/6zphmc37UQnNndoE7HbpWPHoEc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by DM6PR04MB6811.namprd04.prod.outlook.com
 (2603:10b6:5:248::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 09:41:05 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:41:04 +0000
Date: Tue, 29 Dec 2026 18:40:59 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Yang Xiuwei <yangxiuwei@kylinos.cn>
Cc: Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org
Subject: Re: [PATCH blktests] block/049: accept polled PI I/O that fits in
 one bio
Message-ID: <azN9WupmpxkG6Vy6@shinmob>
References: <20261224085914.475579-1-yangxiuwei@kylinos.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224085914.475579-1-yangxiuwei@kylinos.cn>
X-ClientProxiedBy: TY0PR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:400:97::11) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|DM6PR04MB6811:EE_
X-MS-Office365-Filtering-Correlation-Id: b654a524-67ea-4f73-2183-08df658fdb78
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|19092799006|366016|23010399003|1800799024|11063799006|56012099006|261009221227099003|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Xk+C9y4fFfoP5T2mJidr561OxRTgwwxc6HsZ2Y+ZGvirkofdcgJxLazJe5S53TSL5bY7U8YAwlWLtR3+FR23GR8wMYvCgdDVyNBpt9HMeutWpfjbGxVeG4cZpnKXOAG3vFm0GMPfqX36sqNdvndIbdVilPIgRnDujnU6J40g9754gKyMJB/6adWaoVf5Tbg27n81N/sfc2zCI6ir1GAu830pDf8dS8coTJC2l3/G/MRu9W5H6w0xaw5phLRujyz7qOyn9sWu9+jclnoqWrrxzMZ6Bry8IIeOVBz1INyLwWeHRgEFF/Nr7MiGTt+k/+z7Fa+rqcGSK96XjsoGRGRXcOPn7lmyHovxEjE9xyZR1/9n87PvgCzhC8yDD4qc9fd+hEdmR3mnv4N2K6zp0pQdxCrjs52dOWiWFiEKuv7UkiyKzoiOvVQ3kVuLPlAtnqG0TZTR8WUzON4t+/eeW2Qo0abb+M2vskAsT+TvLDusvXZvf0Cq9MSNxw22JvHKdaPmRICFAlpnKu2aRNOnWa2dckRhEaYtkvaheP9eC+hZ1ddDsAVoriboImAAp/CnfZFujFh0QGjpskcuUkjaEvoGuxASc1ZcgS+fnI48vTAY1IT0pXo5ZRszIFN7pKVBEQUp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K3Jnax2QU0wUPXaLy/MaED9wsPKxIVJpVKxUHh+6Fg+mbfVMiSuiTVGqlO6r?=
 =?us-ascii?Q?HbOE2fQAWplKzyClxmIGbjfMW2CaKMLDdEIBYGhXrvHG3CsravPZs6hG8Dca?=
 =?us-ascii?Q?O+SS95kyLlOjmHsQNGKtwJGyM8nUbnWlHOeS8RKqUMGx6tX6qpDpIvr9kK58?=
 =?us-ascii?Q?NeLo3zjscj73B4rRA28KtnQ1ygfA2vtDHZ+eWzC2F133EPIKf+JFGorj0GwY?=
 =?us-ascii?Q?tCiBXkSS9UtMfLPuptueZqbRZve0TbpxPfDe0LAEOj1BbJkph+BrJSRoUx7I?=
 =?us-ascii?Q?2yKbUgf1laT0sSa7BPjTgpi7TPaL93pmp1sMIO3nJc+ei+aMIgZnLZR3abNB?=
 =?us-ascii?Q?w+12bXuUqzN17bwHQsbhOHYa7wChtQ0efKyam93o2bP5fTSLIRKnFMgIds+l?=
 =?us-ascii?Q?/C8TCngB/Dt/w6DI+BrekGD06ayzN7w23mIefzCxs8RVge9LKNzZHQ1TG3Bw?=
 =?us-ascii?Q?GNXK7I/wpL33vHpVLSLXekEjk0OCWzyvykBNFwrAOEr80D1Q27+i7ORtdB7T?=
 =?us-ascii?Q?K5OpsN3MtcidkWKo01VBLS/I3Cdpfa9NnEAmbSpT02jBCeyzc4pNRU+Tubxj?=
 =?us-ascii?Q?P4CBp0XkSAqNUDVoQ39DOzyqtFSy4fXC+WwHPEeOuoIfmRGGq7pfaMol6ZBY?=
 =?us-ascii?Q?NUZgQWMkd0Lp9Yjze5ElujUQmkmrqZAzgBQnggpT+XV9Xg/JzRfq5/KQEIuE?=
 =?us-ascii?Q?wN76k8Vlz8wFTlqz/0IqlhprRvTigs5dUwF7eON4XsFll2vdn4BfhQ4XlYeY?=
 =?us-ascii?Q?sn/p2j3wa2HTcDoQLWBtfk2yCHrvrqXnhkMngJMdj+ZR0rpc/AmTmfGPB2/3?=
 =?us-ascii?Q?LU3M0HRKI9b3NJlOhrVk35P9MxjM4w6Iv1I5iewG4DQ37lR1Hf/vYDO97FpM?=
 =?us-ascii?Q?Cno1RE/wr18u94TxnDWUEHLW4V9UZRLsnb9u5/r2y4CgW7/9deieBTT67akc?=
 =?us-ascii?Q?4uFaxScIVPWDZezFTLCbgsOF2TSO3588PpHCeMNuenTVgna4jF23P7H13t1L?=
 =?us-ascii?Q?TVhQqnCnxS6VaZqH5Ki86tfQi19v5+kt6Spxkxc2VMjHwkaMJQ0IXIT7InWY?=
 =?us-ascii?Q?L796wsRZ2jETrikagk058wPToONWiWFATlkvGSGQtaTYQMk7lhhugkJOudEI?=
 =?us-ascii?Q?TSJnPzLRhGYH//7/lExTPhzNuO+DCZC7VJuiu553MheYEgQeU+06cGTsd7qV?=
 =?us-ascii?Q?6NqRoKyQGcBw4WrQHojrGqJGngr+ggr6rVbIWvCJBHiXFPstErCvfuQ6MA6F?=
 =?us-ascii?Q?PBqlKxnTQJRlu/BwKF+jAzhQaer/n8BbIJLhyY2Q/TyD8FwvMVRaGTV+ji7+?=
 =?us-ascii?Q?tSo5zn+ylgAPgKnOJeTkK0bYS22vpOXpWcqLiuqpe2KkjkRRKefJHNVFnnko?=
 =?us-ascii?Q?OWtd2MVoFH+Qtk/Y9Ob+ER1RyXyllC8LO/K0xeFyaiiRwhQ3pOtF59E88yff?=
 =?us-ascii?Q?sdYOYhBusGqM+JmydTXHeLpeROq1TNXy1TcVftkF1lNCxy0rM0XEdb4tXPIh?=
 =?us-ascii?Q?csH14tUQgzMiGcJYO5/k4DguiV8ijqgwExTG2HAlPZuSUPrT7Og1CSLhekoF?=
 =?us-ascii?Q?m4tiI6p3MRyLz9FKPOb+1RVhATidhylZR2R8/rU8+TF2wWVdwEk3Tdxp4yFD?=
 =?us-ascii?Q?BnJO8y/sx5ijHOuyPnkYPqW8NvNPyGW3ieDQeYlNV2j6Mn51T1Sfs/Z6SnSa?=
 =?us-ascii?Q?AIKHfIHrfoAJ81YP5RB7HK/KAP6vEawQkcbOhfGAFJD2biKKEYpU56idgMoN?=
 =?us-ascii?Q?VRaXbgijtHjGPadk+Sy6rb/eJmTNF54=3D?=
X-Exchange-RoutingPolicyChecked:
	NMvU5z60hqaBT2CfkDCJGfkzBEChZvB+ML33k5LVqXg4WpWSRHWg6bndUhSqyuht9PnofXt8ne464hKUOwJnVgFQ0inypZzUpXgO39/QSib7IoiwoOyNS7y+Diyxh/MzM97RIM07yEWtAAPngNqrCNF78io9g5MzlCJBvdjC7hxYct/RiJqGIFs/dI6bU7njVH5rxqJLMY7guva5qiB9aLJsaBP41fL/XviXVZYXEXJuslEn0ybryr1A0z859/553xJd4PSn17sTFtdC/+2SElpif7Q0fvQN6Mxiy1OhOXXlU3bxEnqZ4WHCSx2ev6AZ9St9rKzm2iwfgubLPr7BPw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	y3iEcso6UbMeUhzRZYBZFrZM4iXHE851AQOYJxQiTvwe3Wcvf2Ag4zSWWo3mGfXE6X/SBYI8zJj79yfb+hf0EvbwAUuh0c77AtsHc811wd6pUC1o6jgW7+X1/M+xcULpNq35OzKlYfvFCoqJrenbST9bVweTwnArv7cbvua9gmOS1+7QYevT8cBmxL5/oXvNZ9KHAJ0NMnbX9+eBWDJY5TYsNPLdhDPnXLRfJlcqkwSysnb+KQpmN9FBSxBe1UD4vsYuHuzAoo96hHqzCzXAEBzYk01IwT9C+4LPYGHqPApkux9CiQmCg8HWQ9+OFh2XGHopbfP5z6/mfJ2okhddX5ChzP9JFP5k3FhyzWuieyE1No6SV06oasMNRosTcvddUIX1YvZbFXbuyLd7jdpGEg81zJBK9Weyd+D/P3MBamehJOGMYgC2h6x8eCEOHdxSScsNZLetFYPEBEvset5mSdttubDmMCmXqroWHfJ7M/e1NIcEywT5SjytEfkDmIguufa0q7I0ysAff3JXxpqb+3EpneYaiIwkVHFF8Vg1Qpxn3rV75/N6MYqcxa7wb15+70XD8nbHoo0Byl7WckfPcLkC2zjDTWwF/CJKvbeIhRgByY6Tu6PQ2WfnBuWKrFnL
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b654a524-67ea-4f73-2183-08df658fdb78
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 09:41:04.9134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tWykvfyDOWRTwdfvpPbxKuzLLsP77GM8KfmXzauf9s1YuYyE/lNjGPGYQ/VhITQO3DPeTodjeAQDAJ7nLrQK+KM5PuvpDwoiFFb5FsotAFc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6811

On Dec 24, 2026 / 16:59, Yang Xiuwei wrote:
> block/049 currently expects every IOPOLL request with a PI attribute
> to fail with -EOPNOTSUPP. Kernels that map user PI on the async path
> can complete a request that fits in one bio, so that expectation is
> too strict.
> 
> Allow the single-bio write and read to succeed, and check that the
> returned data and PI match. Keep requiring -EOPNOTSUPP for a PI
> request larger than one bio, and for kernels that still reject the
> combination.
> 
> Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
> ---
> Kernel patch:
> https://lore.kernel.org/linux-block/20261224024238.4123964-1-yangxiuwei@kylinos.cn/


Hello Yang, thanks for the patch. I ran the new test case and confirmed
the result was expected. It passed on v7.4 kernel, with and without the
kernel patch above. It failed on an older kernel v7.0.x. Looks good from
test run point of view.

Now the test case has two test items: 1) test with normal size that fits in one
bio, and 2) test with large size that does not fit in one bio. The test itself
judges to run 2) or not based on the result of 1). But this judgment is not
visible and the blktests users can not tell which test item was executed. I
suggest to make src/metadata-iopoll print to stderr how the 1) and 2) are
handled, so that it is recorded in the FULL file.

I also made a few comments in line. Please find them below.

> 
>  src/metadata-iopoll.c | 281 ++++++++++++++++++++++++++++++++++--------
>  tests/block/049       |  21 ++--
>  2 files changed, 245 insertions(+), 57 deletions(-)
> 
> diff --git a/src/metadata-iopoll.c b/src/metadata-iopoll.c
> index a452b04..be7eb81 100644
> --- a/src/metadata-iopoll.c
> +++ b/src/metadata-iopoll.c
> @@ -1,16 +1,28 @@
>  // SPDX-License-Identifier: GPL-3.0+
>  // Copyright (C) 2026 Yang Xiuwei <yangxiuwei@kylinos.cn>
>  /*
> - * IOPOLL direct read with a PI attribute. The fixed kernel completes it
> - * with -EOPNOTSUPP.
> + * Issue io_uring IOPOLL I/O with user PI metadata on a block device.
> + * The device must have 512-byte sectors and 8-byte T10 PI.
> + *
> + * A PI request that fits in one bio may complete or return -EOPNOTSUPP.
> + * A PI request larger than one bio must return -EOPNOTSUPP.
> + *
> + * usage: metadata-iopoll <blockdev>
> + *
> + * exit:  0 = the requests completed as expected
> + *        1 = unexpected completion, data or PI mismatch, timeout, or a
> + *            setup error
> + *        2 = the kernel has no IORING_FEAT_RW_ATTR
>   */
>  #include <errno.h>
>  #include <fcntl.h>
>  #include <signal.h>
> +#include <stdint.h>
>  #include <stdio.h>
>  #include <stdlib.h>
>  #include <string.h>
>  #include <unistd.h>
> +#include <linux/fs.h>

I don't find fs related code in the patch, and was able to build without the
line above. Is it really needed?

>  #include <liburing.h>
>  
>  #ifndef IORING_RW_ATTR_FLAG_PI
> @@ -27,16 +39,20 @@ struct io_uring_attr_pi {
>  #endif
>  
>  #ifndef IO_INTEGRITY_CHK_GUARD
> -#define IO_INTEGRITY_CHK_GUARD  (1U << 0)
> -#define IO_INTEGRITY_CHK_REFTAG (1U << 1)
> +#define IO_INTEGRITY_CHK_GUARD	(1U << 0)
> +#define IO_INTEGRITY_CHK_REFTAG	(1U << 1)
>  #endif
>  
>  #ifndef IORING_FEAT_RW_ATTR
>  #define IORING_FEAT_RW_ATTR	(1U << 16)
>  #endif
>  
> -#define DATA_LEN 4096
> -#define META_LEN 64
> +#define LBA_SIZE	512
> +#define PI_SIZE		8
> +#define DATA_LEN	4096
> +#define META_LEN	((DATA_LEN / LBA_SIZE) * PI_SIZE)
> +#define BIO_MAX_VECS	256
> +#define PI_FLAGS	(IO_INTEGRITY_CHK_GUARD | IO_INTEGRITY_CHK_REFTAG)
>  
>  static void on_alarm(int sig)
>  {
> @@ -45,68 +61,235 @@ static void on_alarm(int sig)
>  	_exit(1);
>  }
>  
> -int main(int argc, char **argv)
> +static unsigned short crc_t10dif(const unsigned char *data, unsigned int len)
>  {
> -	struct io_uring ring;
> -	struct io_uring_sqe *sqe;
> -	struct io_uring_cqe *cqe;
> -	struct io_uring_attr_pi pi = {
> -		.flags = IO_INTEGRITY_CHK_GUARD | IO_INTEGRITY_CHK_REFTAG,
> -		.len = META_LEN,
> -		.seed = 1,
> -	};
> -	void *data, *meta;
> -	int fd, ret;
> +	unsigned short crc = 0;
> +	unsigned int i, j;
>  
> -	if (argc != 2)
> -		return 1;
> +	for (i = 0; i < len; i++) {
> +		crc ^= (unsigned short)data[i] << 8;
> +		for (j = 0; j < 8; j++) {
> +			if (crc & 0x8000)
> +				crc = (crc << 1) ^ 0x8bb7;
> +			else
> +				crc <<= 1;
> +		}
> +	}
> +	return crc;
> +}
>  
> -	signal(SIGALRM, on_alarm);
> -	alarm(10);
> +static void fill_pi(const unsigned char *data, unsigned char *meta,
> +		    unsigned int len, unsigned int seed)
> +{
> +	unsigned int i;
>  
> -	fd = open(argv[1], O_RDONLY | O_DIRECT);
> -	if (fd < 0) {
> -		perror("open");
> -		return 1;
> -	}
> -	if (posix_memalign(&data, 4096, DATA_LEN) ||
> -	    posix_memalign(&meta, 4096, META_LEN)) {
> -		perror("posix_memalign");
> -		return 1;
> -	}
> -	pi.addr = (__u64)(uintptr_t)meta;
> +	for (i = 0; i < len / LBA_SIZE; i++) {
> +		unsigned char *p = meta + i * PI_SIZE;
> +		unsigned short crc = crc_t10dif(data + i * LBA_SIZE, LBA_SIZE);
> +		unsigned int ref = seed + i;
>  
> -	ret = io_uring_queue_init(8, &ring, IORING_SETUP_IOPOLL);
> -	if (ret < 0) {
> -		fprintf(stderr, "queue_init: %s\n", strerror(-ret));
> -		return 1;
> +		p[0] = crc >> 8;
> +		p[1] = crc;
> +		p[2] = 0;
> +		p[3] = 0;
> +		p[4] = ref >> 24;
> +		p[5] = ref >> 16;
> +		p[6] = ref >> 8;
> +		p[7] = ref;
>  	}
> -	if (!(ring.features & IORING_FEAT_RW_ATTR))
> -		return 2;
> -	sqe = io_uring_get_sqe(&ring);
> +}
> +
> +static int submit_pi_rw(struct io_uring *ring, int write, int fd, void *data,
> +			unsigned int len, struct io_uring_attr_pi *pi)
> +{
> +	struct io_uring_sqe *sqe;
> +	struct io_uring_cqe *cqe;
> +	int ret;
> +
> +	sqe = io_uring_get_sqe(ring);
>  	if (!sqe)
> -		return 1;
> -	io_uring_prep_read(sqe, fd, data, DATA_LEN, 0);
> +		return -ENOMEM;
> +
> +	if (write)
> +		io_uring_prep_write(sqe, fd, data, len, 0);
> +	else
> +		io_uring_prep_read(sqe, fd, data, len, 0);
>  #ifdef PI_URING_COMPAT
>  	sqe->__pad2[0] = IORING_RW_ATTR_FLAG_PI;
> -	sqe->addr3 = (__u64)&pi;
> +	sqe->addr3 = (__u64)(uintptr_t)pi;
>  #else
>  	sqe->attr_type_mask = IORING_RW_ATTR_FLAG_PI;
> -	sqe->attr_ptr = (__u64)&pi;
> +	sqe->attr_ptr = (__u64)(uintptr_t)pi;
>  #endif
> -	ret = io_uring_submit(&ring);
> +
> +	ret = io_uring_submit(ring);
>  	if (ret < 1) {
>  		fprintf(stderr, "submit: %d\n", ret);
> -		return 1;
> +		return ret;
>  	}
> -	ret = io_uring_wait_cqe(&ring, &cqe);
> +	ret = io_uring_wait_cqe(ring, &cqe);
>  	if (ret < 0) {
>  		fprintf(stderr, "wait: %s\n", strerror(-ret));
> +		return ret;
> +	}
> +	ret = cqe->res;
> +	io_uring_cqe_seen(ring, cqe);
> +	return ret;
> +}
> +
> +static int init_ring(struct io_uring *ring)
> +{
> +	int ret;
> +
> +	ret = io_uring_queue_init(8, ring, IORING_SETUP_IOPOLL);
> +	if (ret < 0) {
> +		fprintf(stderr, "queue_init: %s\n", strerror(-ret));
> +		return -1;

This return value -1 is passed to main() and returned as the exit code.
However, the source file header comment says that the return values are
0, 1 or 2. Shouldn't it be 1 here?

> +	}
> +	if (!(ring->features & IORING_FEAT_RW_ATTR)) {
> +		io_uring_queue_exit(ring);
> +		return 2;
> +	}
> +	return 0;
> +}
> +
> +static int run_iopoll(int fd)
> +{
> +	struct io_uring ring;
> +	struct io_uring_attr_pi pi = {
> +		.flags = PI_FLAGS,
> +		.len = META_LEN,
> +		.seed = 0,
> +	};
> +	unsigned char *data = NULL, *meta = NULL;
> +	unsigned char *verify = NULL, *meta_rd = NULL;
> +	int ret = 1;
> +
> +	if (posix_memalign((void **)&data, 4096, DATA_LEN) ||
> +	    posix_memalign((void **)&meta, 4096, META_LEN) ||
> +	    posix_memalign((void **)&verify, 4096, DATA_LEN) ||
> +	    posix_memalign((void **)&meta_rd, 4096, META_LEN)) {
> +		perror("posix_memalign");
> +		goto out_free;
> +	}
> +
> +	ret = init_ring(&ring);
> +	if (ret)
> +		goto out_free;
> +
> +	memset(data, 0xaa, DATA_LEN);
> +	fill_pi(data, meta, DATA_LEN, pi.seed);
> +	pi.addr = (__u64)(uintptr_t)meta;
> +
> +	ret = submit_pi_rw(&ring, 1, fd, data, DATA_LEN, &pi);
> +	if (ret == -EOPNOTSUPP) {
> +		ret = 0;
> +		goto out;
> +	}
> +	if (ret != DATA_LEN) {
> +		fprintf(stderr, "write cqe %d\n", ret);
> +		ret = 1;
> +		goto out;
> +	}
> +
> +	memset(verify, 0, DATA_LEN);
> +	memset(meta_rd, 0, META_LEN);
> +	pi.addr = (__u64)(uintptr_t)meta_rd;
> +	ret = submit_pi_rw(&ring, 0, fd, verify, DATA_LEN, &pi);
> +	if (ret != DATA_LEN) {
> +		fprintf(stderr, "read cqe %d\n", ret);
> +		ret = 1;
> +		goto out;
> +	}
> +	if (memcmp(data, verify, DATA_LEN)) {
> +		fprintf(stderr, "data mismatch\n");
> +		ret = 1;
> +		goto out;
> +	}
> +	if (memcmp(meta, meta_rd, META_LEN)) {
> +		fprintf(stderr, "pi mismatch\n");
> +		ret = 1;
> +		goto out;
> +	}
> +	ret = 0;
> +out:
> +	io_uring_queue_exit(&ring);
> +out_free:
> +	free(data);
> +	free(meta);
> +	free(verify);
> +	free(meta_rd);
> +	return ret;
> +}
> +
> +static int run_large_iopoll(int fd)
> +{
> +	struct io_uring ring;
> +	struct io_uring_attr_pi pi = {
> +		.flags = PI_FLAGS,
> +		.seed = 0,
> +	};
> +	unsigned char *data = NULL, *meta = NULL;
> +	unsigned int len, meta_len;
> +	long pagesize;
> +	int ret = 1;
> +
> +	pagesize = sysconf(_SC_PAGESIZE);
> +	if (pagesize <= 0)
>  		return 1;
> +	len = pagesize * (BIO_MAX_VECS + 1);
> +	meta_len = (len / LBA_SIZE) * PI_SIZE;
> +
> +	if (posix_memalign((void **)&data, pagesize, len) ||
> +	    posix_memalign((void **)&meta, pagesize, meta_len)) {
> +		perror("posix_memalign");
> +		goto out_free;
> +	}
> +
> +	ret = init_ring(&ring);
> +	if (ret)
> +		goto out_free;
> +
> +	memset(data, 0xaa, len);
> +	fill_pi(data, meta, len, pi.seed);

The submit_pi_rw() below does read operation, so data preparation in the two
lines above don't look required.

> +	pi.addr = (__u64)(uintptr_t)meta;
> +	pi.len = meta_len;
> +
> +	ret = submit_pi_rw(&ring, 0, fd, data, len, &pi);
> +	if (ret != -EOPNOTSUPP) {
> +		fprintf(stderr, "large read cqe %d\n", ret);
> +		ret = 1;
> +		goto out;
>  	}
> -	if (cqe->res != -EOPNOTSUPP) {
> -		fprintf(stderr, "cqe %d\n", cqe->res);
> +	ret = 0;
> +out:
> +	io_uring_queue_exit(&ring);
> +out_free:
> +	free(data);
> +	free(meta);
> +	return ret;
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	int fd, ret;
> +
> +	if (argc != 2)
> +		return 1;
> +
> +	signal(SIGALRM, on_alarm);
> +	alarm(10);
> +
> +	fd = open(argv[1], O_RDWR | O_DIRECT);
> +	if (fd < 0) {
> +		perror("open");
>  		return 1;
>  	}
> -	return 0;
> +
> +	ret = run_iopoll(fd);
> +	if (!ret)
> +		ret = run_large_iopoll(fd);
> +
> +	close(fd);
> +	return ret;
>  }

...
