Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332355;
	b=stJzqBneMhUFyE3F5bTn/c0s11epYiKnGPgCeaFR00OHn+7U6bMA69C1kBbdSxloYGls
	 tSAlVSA8M9LRKWOK30Fri0C+h69vKDQmNp9OBIO+d/qFcMZzlFuWPZ+LRKAwkCzAxG/fM
	 R4xBSBlQbc2vxrMt5WC/fO4WD3wuEa610JcR55nvg8yiJXS0usZ9oxRmUlQZ54pXIGnEV
	 VHY2omTVQ1vdT5zNSAuJnFCvZmpE5+OJCKk7613wp3Tb0SZRWNqiNkdXiVHH2zagRxZm1
	 dx2J6NfGNjVguWcTC+ohNS+SNU0f5YZgkH9UXrtxJ0+0i4jRqshyGo5jcfUwdtKIo4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332355;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=wJdFG6q07AmkSPiYK5AVC1XtuoRjUlKEYlIp6Fgnjjw=;
	b=lGtHUl0vQzh5CpXOYdYmjU9aNSlU2Ze9OU3LMG+7V/iVRaIC9/kPuCmBqb+iCBtYmRsR
	 5ZdkjS4Ns6J3Z/qgObsdYgoB7jCVTeewMBFWU1F7hLWgzJQA6JWpTncD9IuarXFMSZEW2
	 m/oUu61FX7Q5o8uoQADXolnv62wmHTKq7fFqRpEtfFhIDywDc5G3TP0RUeAETlN4jdXSr
	 hfIvxQp4TLw7jR5Bg1Vkp8NXtDWSz7ySdif4MGYtmsGvjn2du7I3o21GagBF6dlnx2ELS
	 Ee/mwTW2fVFlyHuoShpE83z4hr8YmBXJaRfFCYLEWr2m4VgbrAHwXV2kEpUCqmVftEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=L5USqQOZ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IAmUqJcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A377606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 10:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A377606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=L5USqQOZ;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IAmUqJcf
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797332355; x=1828868355;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Zx9Wz1DvndSjz0nGTbxhcaECdu2mZme9Spd25wAeoBE=;
  b=L5USqQOZMYbGKv/lUFnPFT9krJZaVqrQV0AV13Tfo6GNiGBApBbPaOQ9
   0hZ2sdUHDClu0fUF4jbFj8ALjJ4myNcgHBcZx9REMLSYfKH0SHlQcZ6Qm
   95eIe8RQ1zm/lWhGC5FcN/5S0see3eg0SVxj9fVspN8Kezgp8al+RAci2
   s6cs0IrRBVJfKcz/cYmvSNRjQRYHn5w8LVKHyq/ITyMSef5PJ4S7JFpZb
   v5SS7AMUtXyjNxCDrZtvhT10MxQDOQxQ2Sr9YFTp5iF2gxBbP+9uA/TYI
   IqnKaZZE47gr1tCbUwzRUVt7bVA8+HLhzLV7GoMWefzojWKgs9jHkgahd
   g==;
X-CSE-ConnectionGUID: cJ1qRLB/Sburq7ArrJt8DA==
X-CSE-MsgGUID: GyHzAkPDQ3iPVkcSF1kDIA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="159134582"
Received: from mail-southcentralusazon11013023.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.23])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:59:13 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oz7lye/5NbUny9hmAnLypo9BC/LZ6wOAbYFfCglUIATxP3IZ3y4tcE28ZDZwifq/JUihPx9ID7WsVyEN0oNh1eVx+Oeupg+/Cp4zFp9Yzxa+7oYFMHMrUWOJbGnwddmm7LR8R7426CuMSb9Iukw+9Y17Mrf9W+zILgbmy0159fP2WoyOdb+AnAFyT6JEWPfYNCGUrC70PYerksLnScpjC8oBrrDDhjH6zcYFL7sDOCbJLmNm8i+U+SVGhonONII9+O1Q6zIgv8FUAeUfQV4koaYk9rkOs6pzRSREnpwlU7Idf2uSniKWxx+8fh+JjTsn5Oc5eGjQ0HikEumi6F2wJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJdFG6q07AmkSPiYK5AVC1XtuoRjUlKEYlIp6Fgnjjw=;
 b=WAWnwAM+ledCQWtzGQaCU0ro2Tw98vs69E3crqLCv3Ca2h7Fdhu+kDr2/zG3aU3LoRNqdL38AWll5ZC5MXahkWGxaV9u6tJVGYk8XTmwEDGjObLQmXaR7hQKm8kcwnOagaWdXdYrC/Pkx47qq0srPByiRNVcUtxMAPwE+Qg0JCIl2I3yLBwhm4OH02bOhSyfdInDnI2BvuMVZ3wxEgv4SEyyG4ijXyvJcS3u9p8E2j8E6Z5YjwMbzPKlrpYh3x5atRjtMwImVijqIJCvuRIqgizUVbTClmWceXSAcAPUzG7YfKouHnXEGLbmz5cnQ2aIyH2R5ZkUtBU1CSWUBJSZFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wJdFG6q07AmkSPiYK5AVC1XtuoRjUlKEYlIp6Fgnjjw=;
 b=IAmUqJcfaKFnkp/O6urJRQ0HBTC5LemH2D0pjWmrCR3SkahUZpp+SV3uu/G6+/zk6UHlmqrHirvOTUjnPGyRHB9lh5xJOh0sn9tnN5OG9lSqGzLCyrnxalJplDUB9SAE46CMbxHXUPQGekmEQLPDTwd5Ycn8Pm8m3sreFGi2szg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by MW4PR04MB7156.namprd04.prod.outlook.com (2603:10b6:303:75::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:59:11 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:59:10 +0000
Message-ID: <b842abee-785b-4264-a11b-9f38bd63a62b@wdc.com>
Date: Tue, 15 Dec 2026 11:57:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH blktests 0/5] blktrace: Add tests for blktrace's ioprio
 tracing
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Damien Le Moal <dlemoal@kernel.org>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Niklas Cassel
 <cassel@kernel.org>, Hannes Reinecke <hare@suse.de>
References: <20261124135016.153657-1-johannes.thumshirn@wdc.com>
 <ayEXdSTGCxrsXogO@shinmob>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <ayEXdSTGCxrsXogO@shinmob>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|MW4PR04MB7156:EE_
X-MS-Office365-Filtering-Correlation-Id: 61ad0862-efaa-4316-5e29-08df5a9a7291
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|10070799003|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|261009221227099003|261009223027099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wNBFUIm9Lq23IKJxH8AxKL9Y3MoXmQOPXsscT4kgaxXRP+NMlY3aXrIjrHyIAEP/iMDDJL4BuSatDijBuNfKqtXg7YbxoPk3iBF+2m2r2CyN4NVmyJkS+SihydrhncDeLPFJlxBlgwrRfhWHgxTWKizqtI6mSUKgig10MKKMEjpJGdJHT7g0MHAZ2c/4lf0Qld8hq7q/UUSNw1rWj4QZEF0FHZEeKn1iaYZiU0p94m8w7OcpQ9zaq7z9yDjXC2c78BCmZf5yDrVBxEmbhwA/qyF2ccVFzNqAT7S2KCB9L0bgO/31DkElMK7ZlMMMjx3PqRna6bJbvrYRUrq6EHYxSD+OzI1g481wMFUWu7OcoG1poqhCeUQcVQKqWKlVOtFgoap4WKRgpFHBKNX+rUPlg9NKhq2AurjicEOak5Nqk41lj1TIPU5w+0keMb+xP5QJBg1StEaSj4jCSnQ60j9+OG4EbwRkYOV9w60PCQyJhbnyvnbaKHmV79p1k777gam84A0/7P1ddboVealqTSqTLuanaRFUbrrMu9+GdhaNp5rLZXGwjOp7dy6J/DdJEIYTVXmwAWW3aw3OrVHmKQQMeMYl8YeaG03WJWtuVt6gxWRCVRNEpiQSReoMu5HrsG1o
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WnBCRGRGb2luY3hVUy84aXFSRGhnYzhBQkFhWjF2Uk9ZQnlrZTJZUitGNFVT?=
 =?utf-8?B?bDZWTTdrZzFoWHdKSm03eHVYNXY4alFldjNacHAwazNUbHhQS1AxV0t6Wm5o?=
 =?utf-8?B?NzhPcXdrcEQrWS9WcU1ONXZTK1QxTVF2QmUybkNtdFpwVzhCcnBocHdrUjMx?=
 =?utf-8?B?SXdhK0ZJa1FqRVdhZENVR1VHV2Q0NDVPd3lRR3lUYzZHWCsxdHNGZUxvRUJL?=
 =?utf-8?B?SXc5TXVuWXZ3eSsyVGNRNTNqdkR4NlkvYWpIMENrQ1ZkR0doS3BNS1J3a0hS?=
 =?utf-8?B?blVMcURCS3VzMkRCTWlyN2lhZkFVb0FUa3V0UlZldTNwdVAwRVJUVUlXam00?=
 =?utf-8?B?VXpIaXRTZWNmN1B3aHg3WEN2cUtqcm9wdjQ1WTNJczJMdlY2ck05Z1Rzak5D?=
 =?utf-8?B?dEY3QkovbjBtM041YVdnS2phclZianRyb1hVTndTc2lxclA3M0FUblpVay92?=
 =?utf-8?B?cWZoK0ptOXZ1T3E2Z0tuczNDNFUrcW42SUlhZmtlRzI2RXBINWpxR1M5aU9S?=
 =?utf-8?B?QmlTQ0tMM3B1RXo1aGM0VzJzaDNMTnNaNVNkT2JqaTJuUzBOZkJac1dhc2No?=
 =?utf-8?B?WjUyNU1KbVRjUjVubitXcjRhTllsbjNGTzZaREF5S3ZMY24yanhyUmtKTjFB?=
 =?utf-8?B?NFFCMEtvSmFxd09jYW5va044NnNGNUtRY1NVWXZYS2tHckJON0Rsb2UwY3ZN?=
 =?utf-8?B?NGQxdjB3Ymt4bUhUTDBad2U5azZHZnFUM2JxZkg1NERIc1EycE03S0RpT1lY?=
 =?utf-8?B?ZlJtRWRndms3RDM5ekRydEs5MEh6TnlYZG02M0N3MXZoUGZINUwrdmNkVEJZ?=
 =?utf-8?B?NU9ZN0cvMC9BZ1dYNDJuK0twUUZRbGRGclIxRzlKY0E2bVFUeEtmUHhrREla?=
 =?utf-8?B?dDg1YXdUMzhuSytWbjdrdVBIWldXUzU1TERpK2hBV3U0U01EZnFlTEhhUkdi?=
 =?utf-8?B?ZDRIc1FzUTVLSUtBVVdlV21obG1SRE1MM1g2YmJuMUM0Ky91TS9QRHNVMThm?=
 =?utf-8?B?ellEcDNIUkNPQjVHL2E1UHdqZ1A3NnhZazFqRm9RbUR5ZHprang3SVJhV0x2?=
 =?utf-8?B?Z0ZFblo5dUk5N3ZVVXFiOHVtd0FNRVFZNG5GRkJhejRJUXNDaXRXTXd3OXNh?=
 =?utf-8?B?eFZxRlZCK2ZOQmZxVEdVMzVTc2Vhd2dzNURJcDNLZ0Y4VlVPZXBvQkNLM3RR?=
 =?utf-8?B?Z3FRR0R2L3I3Yk1uOUJCM2h4R04wTXFIY21kZjZadzYxKzFJZEQ2bklFRmpq?=
 =?utf-8?B?ZGFOdlRJZHJJMVVpWmlISm1zc05yeE9GVDA0cWxCQVcxSTFJcThnSDk5YzV5?=
 =?utf-8?B?OVNRc09vaXdlOFZoRXpnamJPaFlhcXZOSnlteUJrekptT0VjV3M4MlV2NHkr?=
 =?utf-8?B?U09DNEpqbi8wdjhCOEhlSkhRMS9kRVpobkp1TFVzaDVHT2lOeXZrZlVKUHVj?=
 =?utf-8?B?TU0yYlRKMkphdm00aDJVWEpuNlhYUld5eW13aURXbGRnZ0FrcTgyazNjSnQz?=
 =?utf-8?B?a0NYS1gwSW0rSUIrWVIwOVZZSTdSV3VNQmFrQktTYWhpUmJHZElMZXZVakQy?=
 =?utf-8?B?SExxOEVlTTVlbzNPZ3FQMGJweUUxeUVBOXNhMFRVcjgvZzd4eEc0S1FVZGQ1?=
 =?utf-8?B?dFZZeStZRks0cG8vVE1xTmx2dTl1NWRkdFFOOEpHM2MvZU9rOFhVQ1A5bFJY?=
 =?utf-8?B?ektaUzdsM09nMkQ1VlBuUC9wY0l3elVPSDM0eFFNUlNLaUxzUUdRSDlZR1h1?=
 =?utf-8?B?My92ODZTcVdMS3NGcC92QVlOTWh6NTBFa1Q0MUk2V0VMZmJTNUl4VFJjY01K?=
 =?utf-8?B?eWdId2c5UFN5azM3bllnTFMvRmdyemc3Z1RCVDZJR3lEblJGQkxjUkhiNjBL?=
 =?utf-8?B?WkEvYW1aY1ZZNzhzRjl6akN3akJPZHNnaHNXdDFraXNkV3hwOVBzOHdDaXVh?=
 =?utf-8?B?Y256Y25RclZYZ25xQkc4UHo2dUJQU05vMC9kcnQ4Vk1scVIxbXNiZ0ZaZjAz?=
 =?utf-8?B?QzQxWG1TRDVEeHFDSWZtdlJlWjlpZWxmQkVTODZrOWpQVCtSV0FjK3J3d01z?=
 =?utf-8?B?eWhJdFJVK0lRbmJFQjlFbVUzc1g3L044dk5CNGxidlk0T3RqcHZrL0daY3hy?=
 =?utf-8?B?Vm83QXlwU1NETnBOT2VQQkJ1SXpLNVpQU3NEazkyVkNLYVkvaTZSRXlpcERv?=
 =?utf-8?B?c1E4blBYRzJMMmJZRWtiVHVNWTJMNk5Bb2VwNWFjaG82aldRZHJzLzJodm4w?=
 =?utf-8?B?NGlnV1FHSzRRb2w3MDVRN1c3NGd4bVBlejhOOUFQSzdDYWJQZGFsd0RHcTNz?=
 =?utf-8?B?VGxzVWlqOWNOa2FXZnozNXI0R2R6Syt5cmZSZzQ2Q295QmtIN0hoaWc3SW9D?=
 =?utf-8?Q?4EhA3mbudRMOh8MfVC/1Cqkjx10I/r3vqS+aqtkualKgC?=
X-MS-Exchange-AntiSpam-MessageData-1: iaJhDBpzwxKlRoTDf2q7crkPhj+wY0/UPWU=
X-Exchange-RoutingPolicyChecked:
	Mc+SPL3OREBxDs3uZxdJNMA54tARtGvssUyDdX0x9NiR1aRDS7XWCdqA6WZXORZtNbyU46Kfikeg/TL0rkU42SwkFHqL5bViOIPzQNJvb7ez6KPujDS/XuNBfEwXyw15l1Q1ZdsmkFqx7yKxcKbCwbHWpSDd0Gp5VbW2qBIrqtFQ5kfrVLMll7VDiyJHFsrFUmW32pD6Aj3uOcBxHLwncR2ucFj8vt+ledP1Yy1AHXAl4NU+ZC0wwNjik8A4crzPZFZTnTbx4dzUXgO44HRGBcO0HVQKexAdati27wBpiqVfYtbc8ERasCxvjKrQPHPesMdDMU4Tv4TDLPn+C84deQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	GAjK+Jh2Cyf4aj9fttAf4g6Pq0QAWBPr5J5lLPBX7sCDyMuVqMgiAqE7ufzKLSqjSdL+gL8p70bbwhR41Vsr67JP7dnn0TwRQ0lK7eQlcfhtN6VPDNApaybryz7SQiCjZxORSMp6CXPZ+Sr1YDvL2CaLm4dB3vk99ZOAtb/15IuGDmsFj2WUJc0gbWOPljm57+dDe4+rICfyJE7VIhqTt+BcR8a/GxO/OX66ZThAIfeAuhFHliDY8azH89fVJTAKhDB0RuO8hIDxwFSPsyCh518Ja76SseTHNTKU8xaUw/PgIFgxuJXu5SfzfZ/zbJEAt8d5LKTcLAaJb9+Q9JmYnq3ol7pv59rbt4/I3JSd56ZQ1WxkaF4g1bIOrtaUoJmSxCh8NpnStToEMq2BZBd0LQkSQVAgjHpwDcsp13KWHQoiWwlnOtMr2tw2w2WUe/mkN5WnYs5s2+ufJEFgJZCIpNqs1b6QKDYuuFkZi7qkIDtT1wWwPsKYA5vUwvh+a2TIRrrtK7QEWTBFEM0W89PrVs5AFP3aEYBfjT/vzMBX15ZS5jIWHR/0vlBcEP1gTcMHWdhQI+JypaRIVfYESnP+dhuDWhDNrPRrrc/a6XlTu8FtdCnocILIUKyjcNcix48v
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61ad0862-efaa-4316-5e29-08df5a9a7291
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:59:10.5691
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lj3fdD4QaL4uquPFHSy4nKHIc+V8mpOg6MfAkssUVywdM/fhvBHKeB3S9hjvoQ8mQ7mKKK0dK4G0CjK5aC/ZAlT11w0zhYmiMO7nEpybZmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR04MB7156

On 12/15/26 11:48 AM, Shin'ichiro Kawasaki wrote:
> On Nov 24, 2026 / 14:50, Johannes Thumshirn wrote:
>> Add test cases for blktrace's ioprio tracing.
>>
>> The kernel part can be found here:
>> https://lore.kernel.org/linux-block/20261124133553.152463-1-johannes.thumshirn@wdc.com/
>>
>> The user-space part here:
>> https://lore.kernel.org/linux-block/20261124134602.153239-1-johannes.thumshirn@wdc.com/
> Johaness, thank you for this series, and sorry for my slow response. I ran the
> new test cases using the code set above, and the test results were good.
>
> Overall, the blktests patches look good from code review point of view also. I
> made some minor comments on some of the patches.
>
> Another nit comment common for all patches in the series is usage of long
> options. I recommend to use long options over short options for readability and
> stability. For example, I suggest the changes blow:
>
>    grep -v               -> grep --invert-match
>    awk -v                -> awk --assign
>    blkparse -q -D x -i y -> blkparse --quiet --input-directory=x --input=y
>
> These changes will makes lines longer and sometimes makes the script bloat,
> though. Then there is no need to be strict. I think these change make sense
> for some of the options in the patches.

Thanks, I'll send a v2 shortly.

