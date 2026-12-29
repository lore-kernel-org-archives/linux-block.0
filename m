Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529614;
	b=5peLQ88oRWcnKQQNL+gOW4HBDyM+Ebba9q06BNmi8Hx2dHSUQtOlYdNhzQAAXdwY0f3z
	 nwc/Ytmfofne2ePL0yCcAubBFYaBjf8zh3vewbtgOcElFaYfsDJQnBPL4+gxJyHvzg3Fn
	 USb7vRfciR0CHx02/01Qk+mD8hJo7n59Ftm/r1HCkfDJcY/vmVmF+ifb9uVxOnaZmUywC
	 d4YL7I/FfkZaB8q3V6sTzAUbDDjV2zYmwUPTY6kuZwltyUDAKQnTrQ543mR6uKfX6Iele
	 xU0U6IFTl0N5fqU1lpoGX0dZdzFrsRSd1YQg3S9sVLc+RVLK1r9Y1uYkIc8umFVng6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529614;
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
	bh=HpNgh/NnVtRNFFXoOs8MWXUA07DGvukDW+eorMiQ5cU=;
	b=sStoVDx7eiWzu8Yib5FwGBaxX5zzSFuvwuSAOBU3cWEcNcAOfsJegONg98A23wDkvBe8
	 NAlkh6W7ZAubIrWrzuSp9DaWTn3ScBeC8Qbp/WE3jJ0Cyblznf2LN2EeYwpKlVapRVFPE
	 KdWK1u8ppk1+ORkKwJjaHsWvoarWmN/vfmr+cFBIK9a0FxdAExAHf+M1F1CkzVItOSXf6
	 25zgwmdg14dSdW2kX1doL9P1te0N3MsbPm4au/n4cVHRGEN4pW2uzTK6Y5KzsMvYbfH98
	 0ws5GzDD+VzSK3XtQrQYrOr0/rRXfXZb7qwe2xuwu1bnOsckXx0moFzO6PJ4i0pTWvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=eCXwhjuO;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vWNcrajT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29C0606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 07:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=eCXwhjuO;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=vWNcrajT
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798529613; x=1830065613;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=IpjDdwQqyEyGH4V1SJ7tesf/yUoeVHJ659woag1DfRg=;
  b=eCXwhjuOl6E/vGERGSmcp5/7jbzG4rKVgY6oi2C1m29uJ+RTxYpQkmDB
   IRdqAj60Y5Gl/zLsLXanvegtiYr0mjYF28xpmKYPNOYCaGys7P8Xr5/FO
   Y9vtzTWGK00j7ceCCoQxOTP0/co7BFgze5XKpM0MmjIGZHNCgtiTap8o5
   XXjiPDmtQs9ma+9/D1w1IYkcSNTIPeEzTPykV13RXiT02DlaLGbCi0LKM
   JnEM4svGpW0KTuJGYN76vA2fYmCThw9qo7ZAKW33fwEfX2XsqZbJy7KrT
   P1ucMdw8uLzRlHupTX5w2oocSzWt/ydouJl7lq9CskSJQ6H58LJ2y4W8p
   g==;
X-CSE-ConnectionGUID: WRkIvbaPQR6cH2SRmGHpmA==
X-CSE-MsgGUID: vYOCVVm9Rme8Hlexbc5rGQ==
X-IronPort-AV: E=Sophos;i="6.29,133,1794844800"; 
   d="scan'208";a="160231895"
Received: from mail-southcentralusazon11012012.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.12])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 29 Dec 2026 15:33:26 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZoE7D05J7akPwnIJS3+C/ooY2ELeA7oCanOz42WxD+gJ03xIPzc3UeO7cts6kinVgD/DMK2yo7mMznIms3Yz7/Mf1tiWtDRYVOeQ59d/Obi4naHZXHkK1RKVAsrzliQaj6C0jna6hlPIWHMCzmokXbxNYrxwkZjy+Dx/gd/1PBnNX1Saqx1AElJhGbfcJNueO4fE2DSMvFnTswsJOyzu/nnxU5a/j53AEDtU52UDt7f8+pkxUUaJx6nYf7oc9MkADDIRGbFEkZ5onngn9dOV95CkHXSWrlQEXHgmlUmYGjTz65E8R341CpcwX7EHhH/1S1aHCvqhnMBbq4/7t0jetQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HpNgh/NnVtRNFFXoOs8MWXUA07DGvukDW+eorMiQ5cU=;
 b=b3Uj+oUrk2oSdSDC02Ybj2BwTrGUI3BhQO1dPyNPrBHSt6UiSbv8PhQ6f9tkTAj1erQiMI/jxZVzdRoMWdVVAmnONIMov1ZPF4ARJtqwSsgCj6bhxPYvfrVUfGk8gLFBJogVaA85GLXRLC/5jg9eVgbP/G87I4ZjRCJICqcKVqGRJgeRPdK4ZtV/+9WCSxGpPnU4x7ARWbWEEgmkNO2kudrybcq/KcvABckl8zsYr5oNAi7bLwo1i/EmAxhFing4Bzfh53ksf24MxIRt0Slj0ePFenj/jFDMRb66s6Km8oiU1Ny2mcatqkCQfAZMJoxWK2vbFqeRDtFdBA9XlPwqug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpNgh/NnVtRNFFXoOs8MWXUA07DGvukDW+eorMiQ5cU=;
 b=vWNcrajTAN4m7gFIWiBvLXzNI8rPTl8XWm7EQlSJoilyecNGMH7erX0SVDNC2QF8Z8z8A5aynuZ6QGz/wkv+j2NNEFFZFHj+TvDVOD+4sQYKY3+pLEg61YQgMSv/nDuM0RW+lSHNSuTIQp0kyfYI++aoOZp07K5QgSgrfjuR8M4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by LV0PR04MB10160.namprd04.prod.outlook.com
 (2603:10b6:408:395::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 07:33:24 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:33:24 +0000
Date: Tue, 29 Dec 2026 16:33:18 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org, 
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme: test passthrough metadata with mixed memory data
 vectors
Message-ID: <azNgSLZw8pPFT2Nx@shinmob>
References: <20261215171524.2631442-1-kbusch@meta.com>
 <ayo3OnRMVCiSXcvJ@shinmob>
 <ay1QSP_1bkpK3gWt@kbusch-mbp>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay1QSP_1bkpK3gWt@kbusch-mbp>
X-ClientProxiedBy: TY4PR01CA0004.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::16) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|LV0PR04MB10160:EE_
X-MS-Office365-Filtering-Correlation-Id: 7721bc52-5a23-45f8-4368-08df657e0530
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|19092799006|1800799024|23010399003|366016|5023799004|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tBmZ28CODz2nGPAvSfdtrK7667TbFk2fr6I/IgQ3tW2oNOQGGTgNbbi3x12+emc7EKw2OMnS5kaICoAJtWzZF7kdZWSgoy1J62Zs1oTvZdMcim1dpLSM2uk/1o/MHGTAr3C+Ja7gXTXVuHB+KW2e9n3AL8bwj4UvebtCwms0sTzgR+MFWLiWHQtG7H8Vt1svimQW3oavnoHeJUc2VyqyMx9SoymhFM+gBssMQWthxmMFALnBngZsx1DzdQ1fSQ0mZyy+ExUL5ghxbBAtJxxKYQuKSaelURkIIXTNnMVbGYrVStFBAoghSbD9kliTENMmmCyL5E1EatWorrYRAbIBFs+b+K2g8nWG0bdkfGZ0OgXUJ+rcA9IQ0Uxp/E2rH2DH8H39rCsbLxumXhJ/nat7JVs8/qJoTLXkc+shLCcrvVlff2QGTjBTx891lO/jQbaLTYEZIByMPv0s3sG20esU4TwsBHN0aPnvKiERDAeDMPuiQnhmAybDMIR/TgEQ0S6+1LTN95NFuuybNe9Z6SCZx19HkorFPuud0JfcLHMYQL7VA8aB57cdWZqANyDqvhvhWjQwglbnU3gGXGfyRXCerIEfqUquyDQxELuhhQJYyIiLUOS19CO6O97eBypJs7xYpSJJnUDHm0woR0yOhIkZBIJYkzwdiAl/7/Bq/DZeg2Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(19092799006)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IPm+cYIejKdGuNHWbufU7wxWu8ynGaeiSdquMDgk1GROEIh8xPVxXOi0jT9d?=
 =?us-ascii?Q?rgS1/p3leoGEjObaosrPvjyzK3ZZGjKxuH0ND8//AKnAIwSPdW/g/Am+x4tu?=
 =?us-ascii?Q?F4NuoHkDK0H3iYtsyymnJ5NTfJzALP2clcBWR4t11wZjlblz29pJWxqAO9He?=
 =?us-ascii?Q?W4Xk3lHP/yZ9gtAPckXYz0UYcBvzFa9SV7wMgAyiCfw+tgEiNiQ98TL/d2se?=
 =?us-ascii?Q?iksonpHjOk2dtMGra8vsdw2TVJH2hb581lDV5P/sSprYV1QTlr0wedFup6ZU?=
 =?us-ascii?Q?j5WE0q8YVZsxk2Vb5ad93pwGLFCLqb8ilIrDUR7x+xnwhcxl3iH7511vrk/c?=
 =?us-ascii?Q?hPfBvd4hHBBtoMZrQ3fUUCxlaGcSuXZBvd5ZfcIUbAT2J9Ot+rRiVMyDtZM4?=
 =?us-ascii?Q?VT0DSYX9Ljh+D4PFl+2fCOmsWNWn5OtxW04X4CyJFxoNVzp6oJam8HFrMr19?=
 =?us-ascii?Q?ComcLGF7YKXXUjbhYNuIujzTwh2rCoqiU3oH4LAJkC2txqoM6vAQBZ7+CfjZ?=
 =?us-ascii?Q?zdhMPY7IvhpGoy30exzfYdxc3Y6haxMGBxq8dWt+4CS1hiuR1ZDKUnDoAPQH?=
 =?us-ascii?Q?yriAjHgfQ9D3jiux0OF4+5SPhgnMB8NNbA5OFOr972uBC7Hw+v0nDzxCmIQ4?=
 =?us-ascii?Q?lXSZErQKbhbm6EnIUvDucWUNMExB/6wpdXalh1iLb3ydxWoKU3CrK2WVFOoL?=
 =?us-ascii?Q?H67x4jBIx+MOYIz0XfV1/WoD+wLfTWDG7sW2O3QpHWrEZIoTwkwgFi719Zbd?=
 =?us-ascii?Q?4QuB3LU1VKx0qnFUA+k4EguxtcwQGdnzqFfv1Mc1Z/GlLniqv3jWwROQ/2Mt?=
 =?us-ascii?Q?pMJzkA5oCKUSDqNOkiTbEEu+X5uMyWxZ/Lq6OT0j7FHZTpnDPo81jJkiHc5X?=
 =?us-ascii?Q?ISFV+esypj/y+EDsMR8jcYbab4XpT9qDFqyRIg+WyuqVi5rr+sWKu0XTz++F?=
 =?us-ascii?Q?Ebt5YfGUC41edB3KOnPRshCfikyU3qq+nysv/Yc3vvgfkudsYq9NI0NWXTgS?=
 =?us-ascii?Q?NXRNjtEz1gPhnVqAmNOm7fu1E8jnrNZBIGR6V0oauneuPTIFAUgtsX5fnNAF?=
 =?us-ascii?Q?IHhfSQDYA9WNQefibGNCcG5Pt7p2o2TdoVqw1gzsr1xRuWoCLqhsiTpSPA2b?=
 =?us-ascii?Q?RX2GYm/WCsuHbHhkt3d+5UQsh3RYVVsPX1WzvrN4v9OuAII99PJiUZefalL1?=
 =?us-ascii?Q?SZ9WEgYpE4mPqgPL9xNlUTO+Gk6FZJbHOlS246UwG6YW8Vv4gSg1FOBwHGe5?=
 =?us-ascii?Q?V5YL897eRCrh4d3ySBzNWj8nM+P15vwj0j6aBw2uJMUNguF2T52hvKu0JTqc?=
 =?us-ascii?Q?fjJ0pnyItvkM0sZyD7IbuimoJvU1sDcOnT9Eu7RnJdUnwTElOexwU/2FBqKK?=
 =?us-ascii?Q?3rOQTiSm2iYbIZCO/6S/DYKPtUvokwegZL1jhaJyYu93iJsaiRW/DOKH2XqI?=
 =?us-ascii?Q?CP+Y1NTjtJMx24mLKcBdbuE4qFnHZ65o/lEV3wzy6DAxsFjmTkw+RGUeYdS4?=
 =?us-ascii?Q?4qvrhwVha1mABf6CMbF1Q4zDDnE8uvgRN6Iq7xlxOZFYaJbkf/kMXkjmFCcn?=
 =?us-ascii?Q?0SVwsKJb1oNu9fH75XXi5+LWgm1NZr5AhBEyEqdSb4ceZY/dY4kBaH4NSmH/?=
 =?us-ascii?Q?LGPLlYBG1fZhlYBBpDiiSwtLc5/tJ1mqfWVCdGRRHd09H/LeVRhnwB/dbHqu?=
 =?us-ascii?Q?/ZhsCQLLZA/ouEoUK2y5P7lI0apmC3QN1MbsrzD8VvFsxj1SNHTGAjGBpsHp?=
 =?us-ascii?Q?XKmVwFbpyJdD9Rv6/y2oBNHjsLIAAI0=3D?=
X-Exchange-RoutingPolicyChecked:
	MVxxcb14X4vGUAsEYUwFH8tRisTWX7Anuaakt9YataqY8ZQC1W5CZPwr2rLfhdTZTdUyqGNmgU9vD1jNOaWfcd7722duGgfjwadONSsvX7kMiMjYKAUQiB+VGsIB/ynOP3D2dR/o7oSXfF8DPuiiYNdI2uUmHiVQUijmeWyvGPDRMsxpTLfWIB2pZiEzFp6pmD6C8cqUMT0b3lzi/KPeKZEHHni03B+fxBkKDprZ+MpoG067guSWQrsj1I75IFFTY3RJ3gUN7QQXVOV/jC6NcvwPkQzQp0U4fvrwrKVdY61eUSkP80EP2QUSBbV9O07ompgaf1gNfThoo7oLb1RSxA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	RJL8nsxjkBM7SeE9BcTa1Wi5nkxlj7nfDlcoQdnHT1tUbECBZogHmkNXsyFh4d7KaqmaDergogP32JDsoQ9COJRqhtXheokZY36r1vWqebHPIng4VWd3QRDDRdgNsB4ayaXLMe7UJGdwoucjgPX7G4Y8euTs697GdpCmMB5zQLO83Ucdp9FDdcspor1GJdYrx7Vhy3sj/nbjwM9/cEsxiy49pf75M1cejW07Jk/02tYltgM4V3ySrvfkFZfzcXasKMmJOi3kEjajxsqQP5UEMkOIaMwKOxk0+SyMymIeL/7AP+073ebMXyzh5+gzbNfCwyRp86Nx6goZ/wA0iLxHWh+iPbK/fBwyH6r9HFpxtLu6z/DmB9zhUS6Ob24+OVBEIzBG/j5YgJ2CX/Qzg3RcKnDcQYIEgNRbauh9vuHkwKz7gKu6QjnlBPd+nSaE6WI84yf6LnxXUmyVk6QKyQlp4NvzqnzAWndwF/xyETZa53SOGTSs1GBvoVvbxgm/ThpeHYbvWEVaqxO0spIta1Bx6kF+NMV2Qg8D7ZaY2kGZfMaVhKgUPOL4gw1IbMNfZ6t3TAi6CzgNYP5zLvHJkfb2uUQOMZEcnPWZ/dCMEs2CzzX9nD94vVbb+J3QxiBKoNsD
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7721bc52-5a23-45f8-4368-08df657e0530
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:33:23.9704
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8ktsrNfFaVCzSEck0n5+9KYzTYGi2PvzOrGPs+Pj64UMv9LFYiEGpDFj1KTtszN8WEh6Ak8Nkb7laV0reaPUO2sVGfdrICkm+28pQ+2hNAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR04MB10160

On Dec 24, 2026 / 10:03, Keith Busch wrote:
> On Tue, Dec 22, 2026 at 06:00:38PM +0900, Shin'ichiro Kawasaki wrote:
> > Thanks for the patch. I ran the new test case on v7.4 kernel, and confirmed the
> > null-ptr-deref was recreated. I also applied the kernel fix patch above, and
> > confirmed the null-ptr-deref goes away. Good.
> > 
> > I made two comments in line below. Other than that, the patch looks good to me.
> 
> Thanks! Your updates look good to me.
> 
> On the kernel side, I'm going to send out a series just to address fixes
> for stable separate from the rest of the feature in that set. I'm not
> sure where we're going with it though; I think my proposal handles the
> situation, but Christoph suggested we may want to prevent the user from
> submitting such a request in the first place.
> 
> In the meantime, running this test on a capable device will reliably
> crash your host, so it's a good one to run only on test machines where
> that's okay.

Thanks for the clarification. Hmm, it sound like it will take a certain amont of
time until the proper fix gets upstreamed. If we were to introduce the test
case now, it would surprise blktests users.

I guess this could be the time to introduce 'dangerous' flag, similar to the
dangrous group of fstests. We can put DANGEROUS=1 to the new test case, so that
the blktests script skip it by default. Adventurous users can specify
--run-dangerous flag to run the flagged test case.

I will wait a bit longer to see how the fix discussion goes.

