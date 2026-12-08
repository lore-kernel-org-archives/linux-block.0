Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749870;
	b=GlIEz9fKBZZlqOasKKsXPdMXh22I2dAMonANsZFwbjoQX4mznzOImH7cLLJlULzX1QzW
	 0OiB73bOlyqXITUINRZdAgGUfWaage+6tUpZ4yP7Vu/XiP1x2k1FShCKQfj044Q7dpMJx
	 0NZJlCUdmEu2IoxoOUib9b2aznDYXJLtgMmKQKe21iSBir0TEywuuDIPtaMkc9nSHzewX
	 T8QmI7ML7r3ajpOsRD+9KVrDFovJQyPaddyLXNt5LMJACCrAtFB92Vf/cEn7EXjOXriQj
	 u/SuNx+1a3q9BEPWW6UsyqgHvri6lwRFy3mUE014EJWM8bd09hHT/UTrDcPTuuHXiRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749870;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HzYdPx7aEI5i5oGfuZl2ztm9++ojfwv7ZKtG+jVBu6c=;
	b=3/gyb2hMMMMa+CqrWvJdMs4JlLC3Z5Nn7jEzSZF4Tv69m3omaYxVRZMhpfdcFtiLwPc2
	 Q5Rwdk1Ls+0npo+S3G+e/xrfW1NVWEMbhMmwxsXMIO0FerTecQ7kI9sCC3wLMkW14JuhB
	 XTkXOgaDL025PvIl7bm0phN7yZxPisIIkWvSb/loW0jtkqmCAcck4zqcu3IJdzmK9a4tE
	 jfYgK5tAuPn6cGA7x+UbscnCx5q3XqL06R9fIFcgmxzFzpCPeZRxOdkbRFCguO08nozUy
	 /m27iyJ0UN9c3/D9m0eE/9LFaRlUUkLwSaxaL5gGCvYyooiPJzG9qoM08FQxhzKjKxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=vmb-tech.com;
	spf=pass smtp.mailfrom=vmb-tech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.106
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020106.outbound.protection.outlook.com [52.101.196.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F177606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 17:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vmb-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vmb-tech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VhMaVpK79fik9tX99ubzNkeHf7FPSk3MEHk9iUKaHEsZtB8adm9w77Wd4cz7B3YDgY4peIvKusAhUHTxV/Gr6/jLHI58QPQFhDS2/6yPrBO3U/x6o1rTnIKUH4oQj+BexUpzLj4TXjgceFYAq+ImR6mR48yki4jskyEEFeRb3cuwxZbHNhtlCHEVUavg0FWLthUF2bqRL8834gh9bmogHu6NmvlKf9gl2yyns51iKkXvwDXGptZM5Qw1/5za80+BIJbxtHqlEpAUGrUjCEZzqqTNeA4mX3asmdT2K2hXUK2TrA94iAP3CFlOWOxpFDVwhddheBnEA5L3UhXFIBpjPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=HzYdPx7aEI5i5oGfuZl2ztm9++ojfwv7ZKtG+jVBu6c=;
 b=qYxfmUfvxTPLjUVYghFo06il5xo0tdAKm583014GntTxN+Ea5vBawFEINQvtUIi9WjA7+3Lmq9ZJE7GS5D0zI7GMTCp/Q3+dao3x3FApsXTCqkwiaG9LfXqbEJGNwgm05EdfHQ2paPr3uRzblIwP63fg28l4zfe36XcjRgYJKB+Ecjf4UOwTGcUrdIRVNsZG6oQbkyVq0IPed/eRWWBcY0GyEN67q37g9/eKwRgE6lw5AbfmqZUgG7j4foIO9uNetYAYps0fnSJHbU4i9vhgjM8xNpfH1O3KgSc0Jii/0dIvyi/YfrppKXqWYGeoT8yBGJW/v1qsCHSb0WnQOZZLXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmb-tech.com; dmarc=pass action=none header.from=vmb-tech.com;
 dkim=pass header.d=vmb-tech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vmb-tech.com;
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:490::15)
 by LO3P123MB3306.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:106::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:11:04 +0000
Received: from LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208]) by LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 ([fe80::da2d:8a3f:ff90:b208%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 17:11:04 +0000
Date: Tue, 8 Dec 2026 17:10:59 +0000
From: Ville Baillie <ville@vmb-tech.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>, 
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "hch@infradead.org" <hch@infradead.org>, 
	"christian@brauner.io" <christian@brauner.io>
Subject: Re: [PATCH v3] loop: retry short writes
Message-ID: <uuexofvt6c366m42lnxth5hjknoocy2qyf33gnt7sz3vt76rfn@ts3rhsx4g2u4>
References: <20261201204920.2835539-1-ville@vmb-tech.com>
 <23d08711-7a1b-4d69-8e4d-a438ba9b6ef9@acm.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <23d08711-7a1b-4d69-8e4d-a438ba9b6ef9@acm.org>
X-ClientProxiedBy: LO3P123CA0009.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:ba::14) To LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:490::15)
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
X-MS-TrafficTypeDiagnostic: LOBP123MB8521:EE_|LO3P123MB3306:EE_
X-MS-Office365-Filtering-Correlation-Id: df2a0c5c-b8b6-402e-97cf-08df554e3d88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261021121427099003|261026121527099003|261102123227099003|56012099006|4143699003|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	te6/WlrETMa3Xn5RUXH3h6FYiHCKp1/WSe9GXFQvkyAL6Yi8k2ItCLt63xB+t8ST/clwP4nTBNt8/asDv93R6FMJUQi22XEwklkZE1ZvKN2qOfrGiYs+kraVuH9fQmPIH5RM4i5bRyW2wwJg4LpS/fUDbAZUFRPtv6ER4PQwCGhjWeBIKZqxFWy9ctZhYnsjyJFJb+G6vVz367KweNLBfPzDTz9BRvMNl9vkq5Wuu/bV23MmcyrLcoh1zyt31jZ+DqQBI7tsRCV/eSxX8+xkA/pnkj8kBfmOv8ulK3IET74GjT/bh8I9cLSXGSkWh9weWuLYKk007M7lWoXc5u0osgUiSiBrKN2LafPCIJrIAFZMHklFPJeYmw4hE5i2rKcVQvfvg6YmWJMJJ81ilhpXW+XtiDu6P6JFbK4ivUgLYcRPyNXZbU7wBVvQvsKdkAwrO3oZOyAaJIAo/CLKtm52fgBKpaMTdwrbZKQZX65NARvcYoKFZjYVlHlRkS6WbP17cMmzHC+dLQPJHj7VW2UesrOwEMrHNCAmWFk8/i6AN0okf3+3ge84Lfrclbm77hbDnupPIrvj680+r1mQzUTh2BFKHKglOJ4Xj/QVxogXOpglBg9THXyN80SMZ846dZWEf9T4LfyXgIm0kgeYtulqndfjqTreLg85s5E2q0Y7ALk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021121427099003)(261026121527099003)(261102123227099003)(56012099006)(4143699003)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5OXpBCDklyplRUVldRe5zAIl36AHhOk0zkilYP2RAcupLPin1a59PDKXYtRI?=
 =?us-ascii?Q?kR9JyIzu/uXmNMkFt0QTDYVCtHTPvFzWu7fM5BVl/LjXU7UO9qKXxFtP0BT0?=
 =?us-ascii?Q?aCs6v7OETP8KuPB6i+jfk+f9EwOaS5SB8x7yCRj97jmHpPSR5reEpMchlS26?=
 =?us-ascii?Q?wJBcOgQZ+/1uGDVpY0lb4QGOA9Iw+EM8Jy3XaqYl1X8f6xrNjJfyeMZE0iDK?=
 =?us-ascii?Q?jh8JkXOgJB4pMLL0AMKC1XlDcWgoXPnMvp33iatyqiT1yw558HPnD/lD9All?=
 =?us-ascii?Q?8wR7YoolGqpSZXXZ8Pdk9CLA/gVxVOvmVteRfyHPY5YeZShM9RxgYh+xy5MY?=
 =?us-ascii?Q?dGfW3f7myamOZTA9o2vjmzhmMccSqJXb/s4hmmxjMFs1daIKUFNH1kP7f+x3?=
 =?us-ascii?Q?JMkK71O+wQWVKXumYHHHmqfy8+BfU5uy0b7r1HoomWGt98Nyq621ihDqL1uG?=
 =?us-ascii?Q?qqpG2houSOBEUlljsBepdRAHOrF73esTE2kUkEg2x+5aHuc+fPg64KN+zVK5?=
 =?us-ascii?Q?0GyGwU40ezOQlB+1Hyvui3A2nTRv41CBPqnXVg6zywSHwkA/0FbmbvDLUu78?=
 =?us-ascii?Q?nONUmW6lJdVcaEPdfJQu5+S8GLZExEmdxnm3V1/QRfe684C46MLvNBxD6vTg?=
 =?us-ascii?Q?c102QEIsZiaU8JDit689N5O+2C7C2SHZw9lPTCsoguh4fQkf97COiPKhBnFq?=
 =?us-ascii?Q?fhPpp4csqVFubwZjNF/Z1YltH2iucqNanHehAUq/6h39z/Fgrx2v2+apRu3p?=
 =?us-ascii?Q?YRN5mrXFH9mcWgxvIcwz6WVlMU4bs4jIGWKQ4KGRyURQkNyp4DfBbnLJs2mX?=
 =?us-ascii?Q?2+vvH9qHDzvC4N+437rAGWEYD8ISkbINI6AkUpGGQdrs9cCf/axqy5Lf/1fW?=
 =?us-ascii?Q?5lxrq4ScxznQcMmMZEQYqXy9rUgU3y/259Xnka/1b2knFp+2d+OZ66Vv1Sd1?=
 =?us-ascii?Q?W2Lzues1ixpFKMFWDzYSEvsFdV1Y76Kt1FUYPk9UsPqvBocLp+KfBjG8fQrz?=
 =?us-ascii?Q?PaZXveGv7pmDxG+/pqsLv0NMhJgOEAH5jmCQgq0QziYExcXzmPOXZFWZyN+j?=
 =?us-ascii?Q?c3JlX3EWDd+GaCafkxFArstxZilwChCOmsvsIet4t8/F6DC6TTv5JEsf/zBB?=
 =?us-ascii?Q?cs3gF31n6tNoFcTuvc2+W6mmSOj7HPKMxhyhjUgHHUyvUKStXb7QRGpuICh+?=
 =?us-ascii?Q?IpYCPrpNyzCf/qJ4bjRrnKuBBbszw+FPFUrd1LRIalxQ7s17brxLxv3cdrDC?=
 =?us-ascii?Q?DZIJb1onJ4SLec+DJMSwnX7SHX24L/yKrZ79Etwfi4mVG90bmYkmI/jk55G9?=
 =?us-ascii?Q?eByOD+r4mjHLQpGC653N1DxON3R0gABTDz8Rpl962YJuGwyKEJ1Gbbqu+a8E?=
 =?us-ascii?Q?rnF0XvOvEUl6sZRJx3Sg0w76+aWvk1TiJL9dMiYwOGXzFGzFMbTh/IsyCX4c?=
 =?us-ascii?Q?ItLGvuw51kdDb9iOObLQx49CyFAUVMR5fQOm2yEzlYnaW5zx6zuBMQnYoNzJ?=
 =?us-ascii?Q?0y0KvlDOWxNdch5UTIqaNnvyAdN+qqHsdinP4mtXwrvyU3I8IAe80iL01IaX?=
 =?us-ascii?Q?IQt8LMkeK/JHNWrDD0aLX61V7x5Vun4yT1Rl2tbQHiACT171J1JEo8niadS8?=
 =?us-ascii?Q?fbSHsDImzA9dzJFLHGbBUzerNLS1hL9JKuBwvA4lbOW7su3A/qnijmz/+ZGi?=
 =?us-ascii?Q?q9vPF651eZqwg2j6E5PtAJwfi8WdjM+9p/bzNyiSVlPECMnQlOUpXRBhu0mW?=
 =?us-ascii?Q?gyCbCmOPRw=3D=3D?=
X-OriginatorOrg: vmb-tech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df2a0c5c-b8b6-402e-97cf-08df554e3d88
X-MS-Exchange-CrossTenant-AuthSource: LOBP123MB8521.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:11:03.9184
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e8919be-361e-4fdd-b7d0-79a9f2e3ed0d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ANpH6Sq/nevDZNKuszriFWxfjcq/Gxf75nFFxvtrUCppnPwlxhNkxa2krjuIl0gYPCCrQcK1HU06Z9jRaNs6vg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO3P123MB3306

On Tue, Dec 08, 2026 at 07:40:00AM -0800, Bart Van Assche wrote:

> Please drop WARN_ON_ONCE() from the SECTOR_SIZE alignment check (keep it
> for cmd->ret > blk_rq_bytes(rq), which does indicate a bug in the
> backing filesystem).

Understood, I'll drop the WARN_ON_ONCE from the alignment check but keep
the error return.

I do wonder if we've seen unaligned short completions in a few places,
should we be supporting this explicitly in a future patch?

Thanks,
Ville
