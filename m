Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798272173;
	b=gDyESSiRwJq3PWFdzOWytGUtocCNj2wG/tfhN/bLF7WaUFZMViCDEsEyz8bp+x6K8v4v
	 Fh3K01j6frH14RLWCUZXE84mOm4nYkMycgmc6w6LlTztYMz7WyzmyfpGXvHWynJHk27ba
	 3iynwjkW/XfvZW51/UdGMxHQlkJ4Nujo9nv5hqHDJr8dy9hdQsQnyiTLUl6+qb+9R7yio
	 Lv25lxP/UZxF86qpV6b9AbLzBSCRyzjHkO60PqmbwbOrcCkkls5cYrjAzlkhfVK1SwyvQ
	 Jy+QvUH5ST0gTn4B6yyhDPpBHM3ZB1AO3buNkvrNU08uviavs0+JtruxMztQYdr6Esg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272173;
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
	bh=HbGl3SPe6XN0bMqMpeCEjutbjOcLGD3CwiSzq0vtcls=;
	b=Foz9RFuU/bc3yKGnT7jOLSsOgIIe3OmvsTU1BQwI6MVcigwwTYK8Sj4FSLwo7/dREL62
	 olileZm9NvL/fo51gYweXtrrqERRxL0UagzBuCgE6t2okIS4YMwMd0UbOXRGBvIXMclhY
	 js/OmthOEEhrlNdf8EXJxSest0jT75yXdXWMqt77IKocr0e5t47gW7Mx4uciUsOkEwOgN
	 BruiipKmYtIrX+DbKgpG3HFnYgJudcwb2lo6Y/Mbz4bdd+I401W3I4vr4gfWAHS/zkGLt
	 7+2JVI6l6RU4kq5RveFjhL/UUFyCeQ/N8YQ4HAvukheBteioa0VcY7RFQKak9SvVlaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oxa2POqt;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=z6n8voSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB01606A6B3;
	Sat, 26 Dec 2026 08:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB01606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oxa2POqt;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=z6n8voSN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798272172; x=1829808172;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=udrRSBhEJK2x/4qmIXv+M6YMpa0U1KJZHP41t39TNkk=;
  b=oxa2POqt90GtpxrN/aia10+YXfvYAjh3QZ0kCvhuUWtLSaZlhULiPvRG
   NzFLWVMUiok1gBWB0jFukJUPIP4AsKUi7ClAX5qyMXsLsoCDRM/TJ7kf3
   mY0C4T9/sN9ChKKD/rIDs8tkLNZ3eBE572/6aDviDFcdvZS6wRSEq6USp
   td1T9VadHqNS1liIbpGoFQ6oeFRGQzt7Wv3KaPQZAF0S9KSRHySnusWUP
   qcEpPkjjzOhrzh9xp7ccBXJlSGWigUBbYJ2CuspWydHC30w3DkbSmRfuR
   7n3dTO+C0x0JaPzmGSnAEYUKgL8yfmSjLrMATBrsDbX4UUzwfcjZmaqQ3
   g==;
X-CSE-ConnectionGUID: vha1jWxKSEyiYMRsjoeJXA==
X-CSE-MsgGUID: dIGKP5PUS02BGrgKOcrWMQ==
X-IronPort-AV: E=Sophos;i="6.29,128,1794844800"; 
   d="scan'208";a="164299734"
Received: from mail-eastusazon11012030.outbound.protection.outlook.com (HELO BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.30])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 26 Dec 2026 16:02:51 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RpKCJ2RzYyXxa23pCj0UMu1Poe/Kj9og5CziWQUZdDDuws2Bz1LQQ8dyJIwqlWeH14WbVH6RDlEjmNCuTIaeM5/HJfo2sf+09w9kbaZz4NpDI+Bw81JBAH8RMn80uXnUAEF+skATsPUvkT7lvfxpqygMAHK9mAidLv4jwNn++uXB57D68qfurDaS3/vDbHkc7jknT47iO8Gm0lPrHQnyahl89DTh/PTGiztE5feToxhuv4vvQdKuxnotI0S/frXI1gJDzRW4WGMRQWQGvKYBbMIpKQV6fG2hp4Bb9XHejAaW1vzV4mntT+FdvoqyH+4BFL1nzGqQhmh259rP/8M7Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HbGl3SPe6XN0bMqMpeCEjutbjOcLGD3CwiSzq0vtcls=;
 b=TiLzOWUUBcV5xCPizJBBGcVkCe89Joucr0j5J0DQPItnaNMjNWeBR7RWW+2MLvCGvubIktpT1iT50GXjVpmoSMEBrb8wOo7X2GvDRNZQjHzl668XhRT61344J2/O948UGTgUbhodqLTN3JjhI3m80xCi27Nf+4sEQmY7nOTecfTQ4Sp5YIhIaaNE3kEeAGnF1z1U0MiM/s+PptJ7zmiX7V5LpXJMDbR3XSRqfpNKfjctkwDUK25EGdYDYG55RAoaZSPc1rWGvsTsGf6r2t3yJd6/gLbic+pB58+OUZTUXBWCHQsX2fWZh5YLqCQ11cbFRouxxIxYsQfpdq1MBTnCNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HbGl3SPe6XN0bMqMpeCEjutbjOcLGD3CwiSzq0vtcls=;
 b=z6n8voSNLIn9B8qQavLk8cr5PlMH+AygKKidpPbNbVn7N8tYgv/BZuS74zWK3HAcpIFm/XfucICiuO/IUEqm+EyJYSuBhELHkyBHR5eWphTwEENcJAjXPcYyPNUO2r+etf4QDEz6tyjcmt77vYebkB/R5d7OeRo02yee6yomKII=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by SA6PR04MB9142.namprd04.prod.outlook.com
 (2603:10b6:806:410::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sat, 26 Dec
 2026 08:02:49 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%6]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 08:02:49 +0000
Date: Sat, 26 Dec 2026 17:02:42 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: luob87709@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
Message-ID: <ay90HOvdSGNh1adU@shinmob>
References: <20261216052451.482-1-luob87709@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216052451.482-1-luob87709@gmail.com>
X-ClientProxiedBy: TYWP286CA0003.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::22) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|SA6PR04MB9142:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c3f1efb-71ca-4b52-d862-08df6326a289
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|376014|1800799024|261223233116899003|366016|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tjc2Jn/WmlKjfGqZ72Mxdm9hcSan0bNkDuGki1gGxug8evXuM8K/eDJwY12NNwTVgo5ZFrubVNsHJGByiBmIQYOqnG4a0KJ0wwZqbpr1qje/Hh7XIIAMTpt2MWXZUTqmVT9nEPPLdJ43s5UfV71kY5bNd6LaSM4lPQWqGnG3EAZIo19N431yNwD1VjqczxhDzkeCb2W2AYM6pxpLxa68X7NVeaCpl+MPlr1Cfddc6G2MPTB16F6t9TF8kMPqhAXepc2RESjcY4hADrmcNJA3ShHG3Ro3q1ehmUzX9WlzYGXG9p4YfSoQgIGG3MA0LC6PLLR2Gtq+pIfL6Nw/boolf2quSpb6zSZARpcMAi0NbFXn/CC70eSoNlG4m3iQ74QwSIL3G2sefG0kkkeHk6NWkhqEJRV6Y2KHVjH6rJttgPmGWQ/jjkKxjX974lyEDPCCoyhW2l2XPsWfn1gzbuly3CR2d+1x9hjaq3DlFOWMUjS1Chc2OrsjiUUkxyhfGQLFPwlcfg8zxodzFr1UbqyYs7wrnLecHSllFaT4a1UUaHDK9anFrjVgMB0EKK1bdV52unEz5tJ2iS+7wsl8iFFQQHOHijcOEoyPzR5Bbnuv85kp4OY1xv5mZi5k+ZBGr4fhKdvN3FcIn6pw7Dgh9wPDPyFW9a7glryJWOHciEx+Z1Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(376014)(1800799024)(261223233116899003)(366016)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uXXvcal6uCiroUkAcEGdipU4eTCga/izrv/0VEYneKWKrzp9MbP0Csz3iQjA?=
 =?us-ascii?Q?fNSYtje+5o2PTtePOhS8+W4eumhTRCTHsrFRnLpBYFrTYe+wam4ArYS90eZ5?=
 =?us-ascii?Q?tD5VZSgZFXKEQ3UCCYprCRkmAIugOIkIRwvisQXtlqoQ8Immi7kVB8X90cJZ?=
 =?us-ascii?Q?OSaHfFmhJ/AIVivKU6u+ULNz7JX8Gl17/a7ItDihhRvJsLVYVOiXG1tQYYwP?=
 =?us-ascii?Q?NrJF36XmdD1+c+xPKWZD9lQoYQhzIZABt5sQtiloEXb2zzWtMW4X3/jVXhtS?=
 =?us-ascii?Q?7PC0utvxLb+fU9OV+Js1DGwHxqoNAK4Iu8ZBc3IwTJJO/7m3jg4Ns8l8Yj7Q?=
 =?us-ascii?Q?vEzaEFvHV9jszDFR25+6le7yGFcJmBSLQn477sdosPnPT+xaYcmttrxeQ2+b?=
 =?us-ascii?Q?JZau0LEFeM06lhmuHV18JVQzA7qXjO6yBq9hd3YZvX/YpFsuWq6l6naQmcEw?=
 =?us-ascii?Q?mbJJfvtx9Afeyzn5eGA8Ow1JuTbsutDQhwT80DMuxG/3KA2x4BL2IV3GlHYe?=
 =?us-ascii?Q?3xLXoFh2kcoUmTg4ahjOKwn80ZLKBFs5griASijH4A7lFMxHQFAvuciN7mq9?=
 =?us-ascii?Q?8XeatiEY9EknUwwzN1BHFXkCGZYlNPHBjesgXZ7P42jHpkZQTmnl4oidhPVs?=
 =?us-ascii?Q?l2T8JRYImp3VI9Ju6388hdxRMHmGsBn73hYrXyEZXHizxIRxyLaYBBsmWYHb?=
 =?us-ascii?Q?ZzkKskpvuFc49WJz72Nydq3AFIba8rIjlvDPMGqpsnC5n8gJVTn5r9/cU6ak?=
 =?us-ascii?Q?rt8rN/gA2mzYRmLhW4ShtJhgvYbkUQMyk/e3LmbnuDFPnsSRiNrwnEHbE88a?=
 =?us-ascii?Q?g+N1q7CLPj/ETxXyIPjlok59JDYqfGzRs12hWlN9utykMl5Y1G5j64Aaaoi3?=
 =?us-ascii?Q?fBZv1NXjUB8lkJcbmQDURE5umiI2y5hMAPhY/IrvaKcKtej3BOir9vtA7FNc?=
 =?us-ascii?Q?qJK1XOJSPJUJZ5SoncJZrTT5XdddZ1u0vUGatiyKc/JqMP8I8yI1xCsGrAss?=
 =?us-ascii?Q?NXNVQ3hOFC7m6XtOzUMaaqzXw3lHJ9qRiWp5jZxzp9ExpvoKNYCetOswicNU?=
 =?us-ascii?Q?esa2uRzlnncfHDmDpwzphyENDtOPWx8N5JAYLpa3KuwtAV0Dmno7vanLw+en?=
 =?us-ascii?Q?Qb5Q9WV7AClhzxDvjzsUgPBd9M9vSjdyL7oqohe3g3kUbJT7Sms4+hrdjGw7?=
 =?us-ascii?Q?n6qpnqT3s2rs/Umb8T6POj+MczN/dH8CZDl+rPUpkN0hkV+ngq4lArJR95ke?=
 =?us-ascii?Q?FnMDzF+ZjyHfWz2uX8OBEbr/3fkOujOYABGw1ZF+WcCnskWdyiocwTudtqnL?=
 =?us-ascii?Q?ohIjWSoaSHnIrGQ7CHkZwhflM075SILC7dG37w8tFgMTBUS29z+P6cFDqbtu?=
 =?us-ascii?Q?wVLFvkN8SqXSdLeP7PQbesZLXMR/3y2TBDGQ7QyHkXKidg+VSjCLK12WPoeH?=
 =?us-ascii?Q?nYGO9tj8O5MpsI/VOkvELF2veg1joD5JfqK1B95vh6hxNmUy3pMJXSTKiYPF?=
 =?us-ascii?Q?x4aHyVs6V+1sO+xDhqxb/If/60ZG63lNYheZXv0ZfWjDSfZ4rOKLrRU/lbOS?=
 =?us-ascii?Q?hFNfByt8lNS981l8C2RAHGOSrZQbU7zkX31uRW3jk2VI8uoyT63Q3qFiLf0S?=
 =?us-ascii?Q?YTmrc0tP2x3QUw6Is0qo/mWsoK4Yr55gV8I9IdU4/79HjxwEvKidnB5LqQIV?=
 =?us-ascii?Q?URrSR3slHD7syJjfWR7BPfcCJm3SGWM0HboBBUngUf+b2cWywnuHp60K2xj9?=
 =?us-ascii?Q?Mcz1iYKu4CE+tjOPecDSiIhFtzBt0uU=3D?=
X-Exchange-RoutingPolicyChecked:
	IyXkpzC5yfaleBySpTaK1zGJqQGhhmsFT6uZA7F40mx8qP2gvbaCB9eZ6EUit52hFx79n27m5hWxmphK1sb4yppL4BrnHAoHyZ63nxtrNvkqEZJupfwMVjnGbW8FvSv9h7MZ1FxzFtl7vvTG9/y9PjNi0TW0Secu2Pv4KOkUjd3Fx1pPvtniiAQZtirS3VELj15NvyyKXtBK56oVs6N0LDkpV6tZCXFVDuKOogvsgxzLtozafWguYzQN0JPvDNoQhB1n02iKtfXHk3QzO+tEdxledIWdXrlHlGed3hhNNQ/1eVRBe1mGDtlRq27mJLw3Yjc8ujl15kijWbGLTuo0tQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7RarAHGQzw/ubskKqDbUiaN1WMpCVq4K2wWh78M4brA4twhVvjVAm/TzVClextynyjPuwIbI8213g3m28hAwzIglEaFWzxCj1nEhW3ZtteGUOAFTNF1vMsWhmvxXAveKu9GBvdy8KUwuKQcZn0Gs08KXdfqVA894/99H1CbIkASAf5mkrzBRsZHfmqKzePdHkYbObed+SzN3B4kHe/UAcIkvMMCabByV1KmX4DGWovtgVr3G5O7RNrJ34WppaHCl6a5MqQC+I0cQtw/TdgeJWLmh7/wNhUraIB6Fa8x0WKkMkk7PXzmtUsWFXMAHJ8KaojPkY9GhtzTKUJ4SW8xrC+faCRlUHF2TAcLMkRopxWE2dDNkSTdGT7zLzsN+c9yQkcgCAx5kNE/fB79BnVECyp1FHsWh/JrxijbCms567GIa35qWX5XzsQn+MsdpBxLcSY8yOsC2jAOm428e3ZX7dRnxykkitIZQuantwR+IW7XBTmOiaZZkCm9xHBJrZK3cqMh9y0FWJ018IWaFkXh6IItITX8c0ALX8KpgKv8nSazhEGIyBz6cffDr0fLaPV1Q71jLx25tj46sh8TlxKhxT0hBm25f+IUwgeI82hTmg95XayfDQmx7LO3NPyr+UoQD
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c3f1efb-71ca-4b52-d862-08df6326a289
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 08:02:49.7789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VtCcpXFw+9x/D4vVEa0tsERoZewDTn6a0AgCgJymfyR24nbgR1ynsvVgHnz7bQaA+yhpjJJiKMVHkjLabtzK4ugnpw33FNA+cnGzDl1W3gI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR04MB9142

On Dec 16, 2026 / 13:24, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> Each page tracked in a memory-backed null_blk device's cache and data
> radix trees is allocated as a single order-0 page (PAGE_SIZE) in
> null_alloc_page().  After commit addc3a68de85 ("null_blk: Don't bother
> validating blocksize") delegated block size validation to
> blk_validate_limits() and commit 47dd67532303 ("block/bdev: lift block
> size restrictions to 64k") raised BLK_MAX_BLOCK_SIZE to SZ_64K when
> CONFIG_TRANSPARENT_HUGEPAGE is enabled, null_blk accepts logical block
> sizes larger than PAGE_SIZE (e.g., 8K..64K on 4K-page systems).
>
...
> 
> Clamp the per-page copy size and loop stride in null_flush_cache_page()
> and the per-iteration discard step in null_handle_discard() to
> min_t(..., dev->blocksize, PAGE_SIZE).
> 
> Fixes: 47dd67532303 ("block/bdev: lift block size restrictions to 64k")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

FYI, this patch conflicts with the current block/for-next branch tip (git hash
b1a2b6b9e475). I suggest to rebase on top of it.
