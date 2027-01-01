Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798795878;
	b=EcGty8L/lrRpHXbfUzNuAxq8YY8qfkfKd8GjyNE/X4QDWbegQ6D9Gl4F6f9Yz4dMXCJw
	 AvGo/ddjEZRVYhSQNRwBNC5cn+MPKnW7NNsQq0QqM/pzM5CY78EVN6//zxz8x++str0Cn
	 oP8FzzVA2AWNL/hB6b+TY5SnOa+ybOgoYYQsMdOfJeT/4xVJI+AhfVPKZpf0WxdQbIx++
	 U7qQBt8tomQ1Lu+gmptUonv8wNtDJ5lIxcEYhOx/kZumiHKg3ZTazWpEX0RGmnS7XnXyT
	 txK+J6IKf2ouYwf1v5pQxXzo9CgTCL4OjB6xSpAkJbGyUSwPGWBsdB3SoOwGLJ1mYmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795878;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=f0mH01Nj6jPnKb7t/6AEQC8sD9B+F3um7b6XZedMsk4=;
	b=S2Wescj+bgvreM65QAWJ0HiZ1PkTEZLqc7Zq/FJrqOs1JjBqhkFOTmw+0IX9XZ2jFDtO
	 kMLf9go/CWaB4GDuyke5GCq+8UgARr9/TTwYxkbhdxa/Q1ZQMvjn8x7qpdjeKEB6aPYEV
	 i8PSLAXhQEx+ROzs5I36h/9/3KnXhPlw6kKPUVFlcsXppe7asnVReOi2xYopYR9y2ANoT
	 w9y6zW+IPUoRySOeXAkmNt716UyiWt4Ivt+dU1DKU6iDqt9W0L2iQCK8M9XGEFk7vtt9J
	 qrmnsfLXwrrTTrqoTKrneCWlK025L68M18ilRxbqWI2st0+TklWcu3miggoADvziFUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=macqel.be;
	spf=pass smtp.mailfrom=macqel.be;
	dkim=pass header.d=macq.onmicrosoft.com header.i=@macq.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-macq-onmicrosoft-com header.b=FjeMtkpx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.117
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021117.outbound.protection.outlook.com [52.101.65.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDBD606A31F;
	Fri,  1 Jan 2027 09:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=macqel.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macqel.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=macq.onmicrosoft.com header.i=@macq.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-macq-onmicrosoft-com header.b=FjeMtkpx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jKy1MeUai4qhJ8wkwPytZwBN5ZLfIGomaOFL4YQkMAGHi85JNGH5aTNpH/oUyji8dEDvwfHpCsdFk5jrdoHpV/p4epFEOCJMk8A7COToh9in2P5Cm8wVe96yGTOJ6gR2zhsQUR7iUhmDl3Au//yWzY8WiPF9ayqZlm2tAmXIm3qPRzm88JHI8jS53q/OkgcpuXL/wZ/lLLckKhsNARyQNTF/l7yRu7ssgkYR8llRQw7Tv13m0m0TBgizd9OmEEZzwA2zYebVsdm8nCQipjqbCqGEbDfNJNcOSRnpx8FwAHmV2/clAxI6Bf+M5G6OHUin99Yll/6wW+DIvJ3wH56aZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f0mH01Nj6jPnKb7t/6AEQC8sD9B+F3um7b6XZedMsk4=;
 b=T1njOfqiy31iSxlRmTkHDfSrVKGtnw2MJmX7Eo9/9MJeOUm+2HPZSrEMcAzu53tiydL7LVP+8hEcU3TSTxTly053JpNd4n4/IKiYqOF5VTO9/g6IMOFyJ7R7EyaL2uqGOnIt4w1wYXtZrrZGWUhw7FxYO5S1/PxcvKEve3mWUrVV6hVv8mLeaTHU73aNvhy0fJWn+ZIUF4JhPX0DKmDnjk9ot1UX7e3F+tJfHZ4IVT9jNDFWY6w1YJCvWgSiiEN+lkMGklNFA23H7VgGTwbqRPYm9oA2+DN5YfU0jYrDUl/YufaBn7GZNs9j3tlOFm7QGPFRjmqT/yhvr0oeo/TXXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 91.183.173.212) smtp.rcpttodomain=canonical.com smtp.mailfrom=macqel.be;
 dmarc=none action=none header.from=macqel.be; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macq.onmicrosoft.com;
 s=selector2-macq-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f0mH01Nj6jPnKb7t/6AEQC8sD9B+F3um7b6XZedMsk4=;
 b=FjeMtkpxAomKHKR4FW4O4hVSFAAekLzi+dXpbl7yc04AB2dnGUMe87H/3Mi1vauIjeAVbHA0qGTbLn99mSUeQXeTi7rlqdXhESlE5zuT4cxvRr6O3BX9M6cRjBpUsMlwCBL8jXtHaoSU74mrBhq4dtWhmRzWOg9YFv5xY3+o+Jw=
Received: from AS4P189CA0007.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::18)
 by GV1PR05MB11245.eurprd05.prod.outlook.com (2603:10a6:150:166::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Fri, 1 Jan 2027
 09:31:11 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::2a) by AS4P189CA0007.outlook.office365.com
 (2603:10a6:20b:5d7::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 09:31:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 91.183.173.212) smtp.mailfrom=macqel.be; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=macqel.be;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 macqel.be discourages use of 91.183.173.212 as permitted sender)
Received: from frolo.macqel.be (91.183.173.212) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server id 15.21.804.2 via Frontend Transport; Fri, 1 Jan 2027 09:31:10
 +0000
Received: by frolo.macqel.be (Postfix, from userid 1000)
	id BB96CDF00C6; Fri,  1 Jan 2027 10:31:10 +0100 (CET)
Date: Fri, 1 Jan 2027 10:31:10 +0100
From: "phdm@macqel.be" <phdm@macqel.be>
To: NiBi <nibi8z@proton.me>
Cc: "axboe@kernel.dk" <axboe@kernel.dk>,
	"mfo@canonical.com" <mfo@canonical.com>,
	"objecting@objecting.org" <objecting@objecting.org>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] block/aix: bound %s reads of on-disk lvname.name fields
Message-ID: <20270101093110.GA569@frolo.corp.macq.eu>
References: <cY_d09jiAMqYdV_coGDeeOQLepKwzaSiVmNCLwQqVimpCq9Eqys6X7rLBgS4asNzEFlT_USPwrZvFf75g7ysTSmVYLuNYolnDlm7IvpwtyQ=@proton.me>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cY_d09jiAMqYdV_coGDeeOQLepKwzaSiVmNCLwQqVimpCq9Eqys6X7rLBgS4asNzEFlT_USPwrZvFf75g7ysTSmVYLuNYolnDlm7IvpwtyQ=@proton.me>
User-Agent: Mutt/1.5.16 (2007-06-09)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000092:EE_|GV1PR05MB11245:EE_
X-MS-Office365-Filtering-Correlation-Id: 526b02fa-803d-47a6-b86f-08df67e9f8d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|261223233116899003|82310400026|376014|18002099003|22082099003|10067099003|261028144727099003|261009223027099003|261009221227099003|261102123227099003|261021123027099003|261022075727099003|261022115727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261021135927099003|6133799003|11063799006|56012099006|14776008|75936004;
X-Microsoft-Antispam-Message-Info:
	1CLd2YNwdsVYKfH2UBu8gvMNFLQHg7UUDbIqWC0H4xP+VNsT4qtsi9M8DIzlo4RK6u96y8rpdEfXwd+V4Gegfg4iOLaAgt6eAqpAxF2Ite0b1ZUWkGxIXi4J9Jdsbicv8eBNq1s/kAwEiIxV6nvXQ0VXnekLvB0gX8CYHsqTUkvloemLShjsN76tTf6chm36tILYJLBR6NP+Af1yV0HH2L9ZsiSWpHyaGT4+eG61GVlZjXq2R8puBuS1jRQYSSCm8zlNVbRyduGGiDqe+NyefQPPjKJM0V67yE91AB0QepqiYsFcq05ORouvUKQHCZscYXO/tzNz3TYY2iJItuyBDYDeM9Dx1xUb6IJ3jzhhDsiifcrdt3OMtlKE+hz+3Gtfrj5FOUmukYNLnMbHL/iH4OgXoru/EicLMZgzCpqWocfexK8Z4l/eVqPgF/YfiNvGG395xISYYHEx5Ip284TbmlGvE7Ce66xdcTOWhkXBVwgyrcD3udG8YsYqaSErvoz3kqGrlPGV8XpeflWndqN3eS4XjvMGsrzee0UEPb+3Mphp8bmrUiBi2FrEeYbbwRvA3JUN5Rc3ryTm4KwSHPs8MqO3p35hEuKRKPciSOqRpdLQhG9V8qFF4XHLA6UbelmCYUvsRKMh3X1WZXDd3uEUl4lMEVG3e+C3t2614jktNAgowymXm6oOKeAmfpZmwwb6mZa/B75m+qavLy1jqtkzjGLjZZ/XqeDga53O2vp01vE=
X-Forefront-Antispam-Report:
	CIP:91.183.173.212;CTRY:BE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:frolo.macqel.be;PTR:212.173-183-91.adsl-static.isp.belgacom.be;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(261223233116899003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261009223027099003)(261009221227099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021135927099003)(6133799003)(11063799006)(56012099006)(14776008)(75936004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MC3uw5dSNNbvf7pfu0Se8ScMkPFLudpVgN7lulZ+Gj2Yp4CE83A4oUw+2uySgOWNhZSXG69pe4WYtuQDvtHipav4KQ80vDqpfCPy8QCR0QEqjQW4jBZ/jfE1tJF1k4uVN31tgeEtp+fM5ec0EIz4C55TO8RhtQbKRs2WFtJWBKQa3SwTZEVeJTsE9gjTzvIcmWGNruosVmNZIjnKV/ol62QFg6dV7LE+nmCowKeIgCIbRD4MsdO9fZLDPikQn9ZN3CWaC3NQatQ7FAGf0BQi86ze2CcSwCzfF+76lJqWH0bX32qPpJtV6Duo/O34PJCWsoRcD6rhsEwzA2u62tltPmPEyIxNgA+Kb7Di+SW6NBimKMc7LJV70syr+V7HjOaLr9EEm+6ZBVVcmF7lbMiunRxxwdZYNR3htf9O8WySqP+BrmrfuJpmoxOLMgNazb4+
X-OriginatorOrg: macqel.be
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 09:31:10.9061
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 526b02fa-803d-47a6-b86f-08df67e9f8d5
X-MS-Exchange-CrossTenant-Id: 5541087b-384c-4066-992a-42aa5fe171eb
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5541087b-384c-4066-992a-42aa5fe171eb;Ip=[91.183.173.212];Helo=[frolo.macqel.be]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR05MB11245

Hello Nicolas,

thanks for your patch.

Actually, there is already a more complete patch waiting for inclusion at
https://lore.kernel.org/linux-block/20260712221946.GA28524@frolo.corp.macq.eu/

Best regards

Philippe

On Tue, Dec 29, 2026 at 11:49:43PM +0000, NiBi wrote:
> The AIX LVM partition parser reads an array of 256 logical-volume
> name records (struct lvname, 64 bytes each) directly from disk via
> alloc_lvn(), with no guarantee that any entry is NUL-terminated --
> the on-disk format reserves no terminator byte for this field.
> 
> Two call sites format an individual entry with a bare "%s" (no
> precision):
> 
>   - seq_buf_printf(&state->pp_buf, " <%s>\n", n[lv_ix].name);
>   - snprintf(tmp, sizeof(tmp), "%s", n[i].name);
> 
> In lib/vsprintf.c, string_nocheck() scans the source for a NUL byte
> regardless of the destination buffer's remaining space -- only the
> *write* is bounded by the destination, not the *read*. If the last
> lvname slot (index 255, which sits flush against the end of the
> 16384-byte kmalloc allocation) contains no NUL within its 64 bytes,
> both call sites walk past the end of the allocation looking for one.
> 
> Note that commit d43fdae7bac2 ("partitions/aix: append null character
> to print data from disk") already attempted to fix this exact problem
> for the snprintf() site, but copying through an intermediate
> NUL-sized buffer does not help: the unbounded read still happens
> during the copy itself, before truncation. The seq_buf_printf() site
> lost its own (equally ineffective, but present) protection entirely
> when converted from the original snprintf()+strlcat() pattern.
> 
> Fix both sites by giving the %s conversion an explicit precision of
> sizeof(name), which actually bounds the number of bytes
> string_nocheck() will read from the source, instead of relying on
> the destination size.
> 
> Fixes: d43fdae7bac2 ("partitions/aix: append null character to print data from disk")
> Fixes: c2d466b9fe19 ("block: partitions: Replace pp_buf with struct seq_buf")
> Signed-off-by: Nicolas BINAND <nibi8z@proton.me>
> ---
> Reproduced under CONFIG_KASAN=y: a crafted AIX-labelled image with a
> non-NUL-terminated name at logical-volume slot 255, attached via
> losetup/LOOP_CONFIGURE, makes the kernel read past the kmalloc-16384
> allocation into an adjacent freed page, reported by KASAN as a
> use-after-free in string(). The same crafted image no longer
> triggers any KASAN report after applying this fix.
> 
>  block/partitions/aix.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/block/partitions/aix.c b/block/partitions/aix.c
> index b01b2c62162d..159f98129e79 100644
> --- a/block/partitions/aix.c
> +++ b/block/partitions/aix.c
> @@ -272,7 +272,8 @@ int aix_partition(struct parsed_partitions *state)
>  				put_partition(state, lv_ix + 1,
>  				  (i + 1 - lp_ix) * pp_blocks_size + psn_part1,
>  				  lvip[lv_ix].pps_per_lv * pp_blocks_size);
> -				seq_buf_printf(&state->pp_buf, " <%s>\n",
> +				seq_buf_printf(&state->pp_buf, " <%.*s>\n",
> +					       (int)sizeof(n[lv_ix].name),
>  					       n[lv_ix].name);
>  				lvip[lv_ix].lv_is_contiguous = 1;
>  				ret = 1;
> @@ -284,7 +285,8 @@ int aix_partition(struct parsed_partitions *state)
>  			if (lvip[i].pps_found && !lvip[i].lv_is_contiguous) {
>  				char tmp[sizeof(n[i].name) + 1]; // null char
>  
> -				snprintf(tmp, sizeof(tmp), "%s", n[i].name);
> +				snprintf(tmp, sizeof(tmp), "%.*s",
> +					 (int)sizeof(n[i].name), n[i].name);
>  				pr_warn("partition %s (%u pp's found) is "
>  					"not contiguous\n",
>  					tmp, lvip[i].pps_found);
> -- 
> 2.56.1
