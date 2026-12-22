Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930053;
	b=swQvKUAZDc1Gw8s/a75IhN0Qv78Ha3Q/MBvuh6o4CttJjdVZcu66dGydtLcgmNaUATR7
	 HhZ/yks+hAJxjEdvVsDbZMACLRkLwEEpdsu2i1WT4syelCcdNL4uS/7TCPMrhDpHKsLjK
	 LGEmFSdeStCbC+Fhm0tC6ygnhCWDCcKrrdVHTL3PHaDVkLCxfYrgKIGa1Nz9AZ/lPmo40
	 GttHsSyET5ra3zsvqQioeKMOz354GCH7UyHUHA8+I7RfNIHhetkI9ZO17kCAIYjwMDy8o
	 38fvLhiUvZHJ3nt2fwjSvmiu7nXNGPYUigCs/OBuXHps1fKUF9gL06DW5GUCrq6WqIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930053;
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
	bh=uyTqAWHxIvmgcsvyQCSV73qCGWBDTa4rL00iuPWQmzw=;
	b=Xs3ik/xOGYffDU7bMq6YV4OxG4ZaytEKecRcYz7+fXvXDIABki+3RpCJ1DxwEqAcyaSw
	 uXmngNIgpbVeZe2WzTOlWGFyVB8vMlxxr0pQUnmW5kVm6goewjfjtXMCQMumg2krV+0uD
	 l1S6NHDcr+hb15Q4VVGKobMdwvYFEFKr9LxzyLc8IQxCQDQWVmKzKpJBEQskgzd/Vt8hB
	 /92SnTxA5REdhKASrqOhbjdClWJKJhONzC36iPRWPJzeVo08Ulu4fLWQ7m9H6N/6H/h4x
	 e64rahrCVGS5VepX10Y8R5x+nqRMT0vuTLx0oG3IVugLRH/q1WKAk4KnGC1x9+kiVww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SmqXyUHR;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=l50q7D0b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C59C606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 09:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C59C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SmqXyUHR;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=l50q7D0b
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797930053; x=1829466053;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=WAdECslVxWRIVtc5sbG5GhXWBXKts1TpB0WypUhV8eA=;
  b=SmqXyUHRTdd2KRZ1TNF+56qmbPbU8O3+YkKvYxyP6eyhqg6j8IDP3cmt
   OEGcsORvPN+0cj8wMkiioLN2EL67ifwnKbsyt3+TC5qpdP4OZp2ckjtg3
   Vw0D6On1e6PVifuz3dlcOGFTl/9y0EBoclG5qpKnfe6l4OgKDfz8hQcql
   +ANolPF46fHwJGAhdzUTvBIZ0vERjHVdMGgr4AfQ+FNxSyitKkWNAcVvr
   OGQ4ooipjFdJgSw1Pd+J9yutuhgTi8B6bWYPywhScywnMKx7Q5hEcaFgD
   uPAnvUN+HkQmG6UzvTllPTzf0dtnCSzAn/JVaGiVKWgg+oavOyErz1fHd
   Q==;
X-CSE-ConnectionGUID: D1QAfrvaQMW4Xt3mh/1Anw==
X-CSE-MsgGUID: 0zCSpCIJQj2Vby/aBiMehQ==
X-IronPort-AV: E=Sophos;i="6.29,119,1794844800"; 
   d="scan'208";a="163969706"
Received: from mail-southcentralusazon11013070.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.70])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 22 Dec 2026 17:00:47 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9pRPm5ScPBJ5xmvzAGWhbAV1AriItIDgloPqMKBdrB0wPtEQdTkpIqov/iM59LDS6K2pgbVT0c4eLQdlHy5i2BqPkxgURRavWXXdoLx2Idr2YzgSZOJLviQlKX7J6xpx6ImM3SGl+gkZ6UOOLP5EXnAB/EP4n2k9Tf9kjdTo+ekv9njoLUPaWbuoETSqH1dgpXi4dqrXJyY4WYXoPxddsiy3tOyffEoVhH/+ca+5atYLouXFe2uy+AQOUSyh/D3X5PMQqhAQVGEY67yIuF+fi6ZbnOTHTrGEqpCEmN+qDlgDD2wpe5Z7KTNanyXYjBJR0W0taa+QZUHyMg8CElbcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uyTqAWHxIvmgcsvyQCSV73qCGWBDTa4rL00iuPWQmzw=;
 b=ilhc3TD9qOySEpd+VIhHFRFCGMac7hlUZqy+JeKgGdFrACn3pKqoOmhHDt5ypdJoeiwxzU47i/PKGSmtDKk9/vUwWg1a9IM55XmpS/XDMX5cl54f4jjEfeVLoAvnJMZA99HvhOx8mCp7F1bZuXn5jjxiw2xf7zEewNHRr/RV9SmBbNOgx2NhtRO+/c3vJEsni47+BmMx1Oju4EwkL64bwit2WfoGui6exkFsfWWiF7jJ4F9OaaWkvsRSc2XqiQfzERAy1hm0gNKLuEWDVwYv0BsCsgWzTOSb++XxSr/C4BwolgwrYnPzjgTJjMrRO/SxTVy7DOj5lfreYGr5ow7E4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uyTqAWHxIvmgcsvyQCSV73qCGWBDTa4rL00iuPWQmzw=;
 b=l50q7D0bFEMktB+YYoo35TaNA9RJ5lE7CiRJ+gHQXflOgb7KA7iThwzqLBioBybg7H9qJVwiX6NSjlH2IfMJcaKOkC7kVcfKVuBynjs1Io8K0zTt5ckWWWu0XbEGFZoQNRHK/y4MTORvV6TVDMzRdAB4jvEtJCF6T+dyBnuQreM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH0PR04MB7849.namprd04.prod.outlook.com
 (2603:10b6:510:d6::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 09:00:45 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:00:45 +0000
Date: Tue, 22 Dec 2026 18:00:38 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, 
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH] nvme: test passthrough metadata with mixed memory data
 vectors
Message-ID: <ayo3OnRMVCiSXcvJ@shinmob>
References: <20261215171524.2631442-1-kbusch@meta.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215171524.2631442-1-kbusch@meta.com>
X-ClientProxiedBy: TY4P301CA0018.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::16) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PH0PR04MB7849:EE_
X-MS-Office365-Filtering-Correlation-Id: f444b88d-45d5-4829-9056-08df600a1088
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|376014|23010399003|56012099006|11063799006|18002099003|22082099003|3023799007|10067099003|261009221227099003|261028144727099003|261009223027099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	MLplERrJ+n5YTGuzGi9uU2bqck3dhjQezqCa5xG/vC6bgi5YRr5ngpAKi+ba5WjyNaFCoR7XDYem1yMWD4Sx4kkQQRkA+uYjeSde4yckJXfApbRFMH6ITGhyMZoh/pg1F6+T3ayNUTfohfEh40359ECDEvbqvaGeq8Ip8Bg42iqdxh74/OsU5uB1Z6VqmCOKoVuuGDk59WRUvFgXZyJglqiXQ9GooHs8vFt5bNqMt5xJYmvplNyZ/UlCwHF3n/gpug89X1rvloWDIXQWpYaqenWqn04ldqKwG3U86u3NW1YcY11OM/MrbWGZbtnMmZstTpSarcAB0rzaooYGvMuPKtvG4Q9T4Aoq059AQRsztSoq01cbTOfbQoUEROc1DLHLCUouqbQCEyfndC31rPhDFplCMAxbDThvlxeg0qi1JiDZtZX6hh0HpGeYEmb0wvEp6zV5fiZzncwVAnghMH1BlN+5ApcCaka+cwpZyrqMBLsVspreKgtf2OuKeibNj4qytuNsEyy6BM1IcFF+0foCKjrfCTE6uBx0dowUvPnrKU6F+6xqMzfA0CYZmAh48i8g5gdtd5d/kUmsC7DgLdwGZ0ZcPl8uAhKLylL7iKX3Dlc3C/kooHlQKG8FpBrY+XyV
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(23010399003)(56012099006)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(261009221227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zEq+taW7TGop4NT/8GEvLZEwjz7O88OWIZoPiotypVh+2DgKQDD2WBG67IHV?=
 =?us-ascii?Q?RzTMZmMUM8Iz3UpKpK4FaVI2vfWbJFQt0JW+bWy+oF/dWM2XJTQK3l/daBFc?=
 =?us-ascii?Q?geiVL4bqCX32l9qmGd84HG2VIq55kOIqwUBmuXJOrTNGJA159mrIpjZD85KK?=
 =?us-ascii?Q?gFfDc2VyMttG9mfW/y46acpBsZtw+fL7Bwd7vPdK111FwjxUPIftG6cDXMJs?=
 =?us-ascii?Q?eR7vxWlMjBNTmkBhqxViuLoyIJpMQP+3wQcpxASxkzLfFVRo0dWxpJ/07y+r?=
 =?us-ascii?Q?2Utavi5B6YveibgAjaiygleah6bQMsriAggW28++2Dfy2WnxTcn+rLEfk1JT?=
 =?us-ascii?Q?KDDM98Fi32h0klZwlqrnyeV3n6TH1XeOotZVi8Zaog62NbLrOCRjuP4xa6q7?=
 =?us-ascii?Q?Sq0GeKAATQfBCWdTeLG5lhX5kbFKrTA2XRQgh0rk8xMNwoqMAAoxan1wM86u?=
 =?us-ascii?Q?NzXgSvF23QwUYE19K9hDrnoiM70aZWpKT8DDFdb0pk6Etjqv9K9RNSIFRc8S?=
 =?us-ascii?Q?C1gWGDwd+qvx5rE91WtD9SgKSsLB+/x8KhLOQRZLD/dBfR6EOebZeGVDPxa0?=
 =?us-ascii?Q?Vw3Phqt1tw7D/upOssy9XwrP0WrPaO7ir91xxeFs6thU290l3RlA85CWl6iF?=
 =?us-ascii?Q?0z8/w3JHCXwmpjiw+hXjs4UA3hVZfbEQImnxbCJ4sl8KbWBMQbXpwKwwcCAM?=
 =?us-ascii?Q?Qxr7n1XJgGtvnenQHlHwmZpAu7PxxSbw550SRWe63UZwxmK11Uk43Gx6woOM?=
 =?us-ascii?Q?UvGV25/8TJtTWOLzV66xCSu16khRdcYRzsl/eGQtl9IlA0VZoAniSqAYj5P5?=
 =?us-ascii?Q?7yDbkUonSpbY+lvxioER495K8t6q4XeUwlBm20ymhmtOMrKs/t5I8Y9st00W?=
 =?us-ascii?Q?YlRXoSx5dK4s/rZFcGI+e57YNpwdQ7msk06uJguVnYYO+zsiDl/qh+dtjIYj?=
 =?us-ascii?Q?f825SpvcN2baHQAY6HwG5SUhT3d4zPcs9gQKqpwxGjsx4EtSee39oNiY9Sfj?=
 =?us-ascii?Q?17l21UxE1Ab0ZXif2ESja9ols2N8cUgrAL4oWq1fKS38mz1zxmeUE44lNHBS?=
 =?us-ascii?Q?Tt5nZHS0RTUSXeksXRZVYRuq0sxUqbIPcl/Vv/h+ocZG0GfJrpgYoIdOZqYE?=
 =?us-ascii?Q?61VSC7RdP8GhawD+N5IrZTVwAI1WvMoarZMFCcSygpoc21r/FwLYNDTPV3P7?=
 =?us-ascii?Q?fU+P0AALCboWS8tCz2EDABPnL2nTEcO9Oc33i5tSfEHuXZeKUYxIDqa/MNOA?=
 =?us-ascii?Q?Xfrljz9wzbmObbvoNOv9BXRpYg81AbDaEfMTljKPiDec171yBaOB01A7LoU0?=
 =?us-ascii?Q?Jui1M4bSZTSZV/sLAPH4nXqkojrgG50NuofV0SU9wWJs2JZ/ZwuAfMoLPF5X?=
 =?us-ascii?Q?GXvIQVe267fLYxWQX5CvXAxUU0aUB0Q2l++h8If0W7p3/ktShwOg5EhlavAA?=
 =?us-ascii?Q?8O8vGEsn+kT4di0mlC1gfO2v+BOymiKbE7PF6EP6L3/CP3xFvElbVlxGW2Xt?=
 =?us-ascii?Q?1tWaxRYg69pM/6lJr/SG65qiA96uCkohwDYTBeetM22EL/Kfmj54gajkT8Ln?=
 =?us-ascii?Q?phw9gOm9XUnHZ5PQvqzrHE34ut8I0C65lWQsChRBt9n4wURk8+SJxqHC94Q6?=
 =?us-ascii?Q?D04RqyQXJm72kzHWipYh0eYhdutMummgtZZUUnyfYI5vhp1hnvVdbtXLQRex?=
 =?us-ascii?Q?bs/Njp9fgxvEL60c0GEDQhS/d/A2RaV5dbN52FGsA4Ixld3ld1ruGov53u9p?=
 =?us-ascii?Q?TBqehBmniX4GlffSX8AheAvhVJibMCw=3D?=
X-Exchange-RoutingPolicyChecked:
	aD2cvpa4eRIsVcxO2/EnOBPMPMcr4IMQZFHY/pazI4DivGygZHQmeE07T04sukFEwIGHcYl3TxLnzvPgtmcGU5b8AuU3og4XntA1HNVnCNlXqSKthm/eZMki0l35x4tJhb1zjrkdB+GusvGrYZd25ItbW/TbrjVkuv/2cEZgI7lG9n9arwjiv4/xbUyWxUU5bwKepx1O4gh3+2bgUl90M3/fF/CEoFXFtt2lG4P6JEVZL5x11uAIZMv46c0Ae82VEMuvkjbmBRDsEHhaBqyuO9s21o4Pa8R5OsSAOG+vzv8k8CowWJZOcvMgMq8tEhqkq/ubKlIrCsObG1JVNNU9mQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oy5UVHo81mrYSgCSbH402doIlDxLZmrjZDZvHq9ZqLW3vXqd10eLwgGFfx0ar23/nbwf3CRReWathOTvnKlvT4J+eq0+MEoCSRM/KS9UGFzZGeI2PEBye919qhpnHSjrBW4h7+1UWyUXkr+P6w+G9bRCf//equxsjhXTOxF3v8fJg91QiA6+dsKEgZxuIfxpKxxKE+LvWOeaLkxW/tYwo5Y1tq2HHftH3lnzL3ebgH0du5FBuWCDHDBdIDTEFWiZHWgu7i2krEsWL7kChTVj/k2L3/BPAs7vE/Y/Tagi+XUjZdVsG1jps2FJh4NWDr6U1S8VSlJ5f6ow/BUZqdqFKKmHIH+5uk3KpBXuqO3W4h7FVWXdI3dNRhqJt7KG5+gDSc+oBwELdmYeQU+wJmGm/tNZvF5bXzrsztUtjPIr+K1FeDUbXKBcFu2sN3hlk65snR0kb+Za3yjJbY2luFJ8d/Yf+X8iq0JO4uvqbLmQmCHLNFjNUPEfAA3W0/PlhgUYOoviCegZl0G7/EYrnBub+1s8wxpXr+KBWDErEZtn9IzfMNYsVhYjg0cUeQe4HRagTXbWVlWZxWcqfDOw7rq1aHZpk/5rdcindnZsHVNRRiZ7R+tjkkopu8hAMpULEFm/
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f444b88d-45d5-4829-9056-08df600a1088
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:00:45.5390
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kqn8bCw7fAzEsTLJ/7iB+UPSVP+8ispye5U7HMX4zfODqkNIiY6Pq0JIOqXJ0QkuPipbI+fedPqx4ja8bn1IaZtpmUwYFd49Q0Kcz2vP3BU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR04MB7849

On Dec 15, 2026 / 09:15, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> Passthrough attaches the integrity payload to the first bio of a request
> only. The data can still need more than one bio: bio extraction stops at
> a change of page map, so a vectored command with system memory followed
> by the controller's p2pmem gets a second bio without a payload. Kernels
> that walk the integrity of every bio in the request dereference NULL:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:blk_rq_count_integrity_sg+0x5c/0x240
>   Call Trace:
>    <TASK>
>    blk_rq_integrity_map_user+0x72/0xb0
>    nvme_map_user_request+0xcd/0x140
>    nvme_submit_user_cmd+0x6e/0x110
>    nvme_user_cmd64+0x1c3/0x250
>    blkdev_ioctl+0x2e1/0x13e0
>    __x64_sys_ioctl+0x49f/0xb60
>    do_syscall_64+0xc2/0x640
>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> Add a test that sends such a command with a separate metadata buffer.
> It needs a PCI namespace formatted with separate metadata on a
> controller with a CMB. QEMU NVMe emulation can do this with
> "cmb_size_mb=16" on the controller and "ms=64" on the namespace. The
> command status is not checked since a controller may not accept its own
> CMB as a data buffer; the test passes if the kernel doesn't crash.
> 
> Signed-off-by: Keith Busch <kbusch@kernel.org>
> ---
> I posted a fix for this issue here:
> 
>   https://lore.kernel.org/linux-block/20261214175152.2978421-2-kbusch@meta.com/
> 
> But I thought it was only theoretical and not actually possible to hit
> it. Turns out it fixes a real crash, so I'll be updating the commit
> message for stable in the next version after addressing all the other
> sashiko feedback from the series.

Thanks for the patch. I ran the new test case on v7.4 kernel, and confirmed the
null-ptr-deref was recreated. I also applied the kernel fix patch above, and
confirmed the null-ptr-deref goes away. Good.

I made two comments in line below. Other than that, the patch looks good to me.

[...]

> diff --git a/src/nvme-passthrough-p2pmem.c b/src/nvme-passthrough-p2pmem.c
> new file mode 100644
> index 0000000..dc6da44
> --- /dev/null
> +++ b/src/nvme-passthrough-p2pmem.c
> @@ -0,0 +1,116 @@
> +// SPDX-License-Identifier: GPL-3.0+
> +// Copyright (C) 2026 Keith Busch
> +
> +/*
> + * Vectored nvme passthrough write and read with a separate metadata buffer,
> + * where the data is one page of system memory followed by one page of the
> + * controller's p2pmem. The pgmap change splits the data into two bios.
> + *
> + * usage: nvme-passthrough-p2pmem <nvmeXnY> <p2pmem/allocate> <metadata size>
> + */
> +#define _GNU_SOURCE
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <sys/ioctl.h>
> +#include <sys/mman.h>
> +#include <sys/stat.h>
> +#include <sys/uio.h>
> +#include <linux/nvme_ioctl.h>
> +
> +int main(int argc, char **argv)
> +{
> +	unsigned long page = sysconf(_SC_PAGESIZE), lbs, ms, nlb;
> +	struct nvme_passthru_cmd64 cmd;
> +	struct iovec iov[2];
> +	struct statx stx;
> +	void *meta;
> +	int fd, pfd, nsid, ret;
> +
> +	if (argc < 4) {
> +		fprintf(stderr, "usage: %s <dev> <p2pmem allocate> <ms>\n",
> +			argv[0]);
> +		return EINVAL;
> +	}
> +
> +	/* a block device reports its logical block size as the dio offset */
> +	if (statx(AT_FDCWD, argv[1], 0, STATX_DIOALIGN, &stx) < 0) {

The symbol STATX_DIOALIGN is not available with old kernels. I suggest to
check it in src/Makefile [1].

[...]

> diff --git a/tests/nvme/084 b/tests/nvme/084
> new file mode 100755
> index 0000000..569562a
> --- /dev/null
> +++ b/tests/nvme/084
> @@ -0,0 +1,42 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-3.0+
> +# Copyright (C) 2026 Keith Busch <kbusch@kernel.org>
> +#
> +# Vectored passthrough with metadata, where the data vectors come from system
> +# memory and the controller's p2pmem. The pgmap change splits the data into
> +# two bios, but only the first carries the metadata. This is a regression test
> +# for the kernel commit "block: stop integrity walks at the end of the
> +# payload". Requires TEST_DEV as a PCI namespace formatted with separate
> +# metadata on a controller with a CMB, such as QEMU NVMe emulation with
> +# "cmb_size_mb=16" on the controller and "ms=64" on the namespace.
> +
> +. tests/nvme/rc
> +
> +DESCRIPTION="vectored passthrough metadata with system memory and p2pmem"
> +QUICK=1
> +
> +requires() {
> +	_nvme_requires

I suggest to check here that the C program was built:

        _have_src_program nvme-passthrough-p2pmem

> +}
> +
> +device_requires() {
> +	_require_test_dev_is_nvme_pci
> +	_require_test_dev_is_not_nvme_multipath
> +	_test_dev_has_metadata
> +	_test_dev_disables_extended_lba

...


[1] the src/Makefile change to check STATX_DIOALIGN

diff --git a/src/Makefile b/src/Makefile
index d710bc3..5f14d92 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -24,7 +24,6 @@ C_TARGETS := \
 	mount_clear_sock \
 	nvme-delay-ioctl \
 	nvme-passthrough-meta \
-	nvme-passthrough-p2pmem \
 	nvme-ana-log \
 	nvme-sentinel-read \
 	nvme-zone-report \
@@ -39,6 +38,7 @@ C_URING_TARGETS := metadata \
 	nvme-passthru-admin-uring
 C_UBLK_TARGETS := miniublk
 C_ATOMIC_WRITE_TARGETS := atomic-write-untorn
+C_STATX_DIOALIGN_TARGETS := nvme-passthrough-p2pmem
 C_THREAD_TARGETS := dio-fallback-race \
 	splice-race
 
@@ -46,6 +46,7 @@ HAVE_LIBURING := $(call HAVE_C_MACRO,liburing.h,IORING_OP_URING_CMD)
 HAVE_UBLK_HEADER := $(call HAVE_C_HEADER,linux/ublk_cmd.h,1)
 HAVE_NEW_UBLK_INTF := $(call HAVE_C_DEF,linux/ublk_cmd.h,UBLK_U_CMD_START_DEV)
 HAVE_STATX_WRITE_ATOMIC := $(call HAVE_C_DEF,linux/stat.h,STATX_ATTR_WRITE_ATOMIC)
+HAVE_STATX_DIOALIGN := $(call HAVE_C_DEF,linux/stat.h,STATX_DIOALIGN)
 
 CXX_TARGETS := \
 	discontiguous-io
@@ -59,6 +60,12 @@ else
 $(info Skip $(C_ATOMIC_WRITE_TARGETS) build due to missing kernel header(v6.11+))
 endif
 
+ifeq ($(HAVE_STATX_DIOALIGN), 1)
+C_TARGETS += $(C_STATX_DIOALIGN_TARGETS)
+else
+$(info Skip $(C_STATX_DIOALIGN_TARGETS) build due to missing kernel header(v6.1+))
+endif
+
 TARGETS := $(C_TARGETS) $(C_THREAD_TARGETS) $(CXX_TARGETS) $(SYZKALLER_TARGETS)
 
 ifeq ($(HAVE_UBLK_HEADER), 1)
