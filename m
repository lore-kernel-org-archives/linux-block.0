Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257229;
	b=C87U/QNOxJa6VsuQbgDVprcSLYngU2b+l0Ec+3jYtvpeQCgyq4oA34bqEOkw7dzXLCV9
	 u/8r5KhfD0VqfHmiLV8uFMjnfKEDpuo9HuY+DuwDOLW1ke/mjDoO3LXVHMv2vBO9T/U/r
	 aGQ39D48ypGDh7QarTq1PS6sP+zkexdSjohPZcPgVTM5nrgUr5Qh9w7Sl5jZc1RMbQvSy
	 TMp4bp7MUjwzblVO/58f9k7B/pefBRh9eFT3+7ABHpIajvOVmPPHklDzglzGpLkadbwm6
	 OJJeL6hGA5ETIbIjVS70HnflvQJhdUz09Xpnq9LCrhrFGlfzdAnKQAdkuHHTLz+lT2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
	b=sKLfuvTHmX03OGHDqHILgUCtmscHTcp1JIa6D19YpVpgQANTn9a0yo2A9gL9L8/GxLye
	 Op/RGqNb0dMKG8e5spuDK507ZWdDAEjDp7Zn2gPc8FG6OeJFTLlxkuL0N3/dh+/ioEeLp
	 CU6RYvFijthGGJa6bY06sm2ATjgNL5V/Ktb6mY8SorDtEXwoE375blMTz9UUnSR6OuRcP
	 WzSp5HwSwBDlXhnuQDUQ2qGe8xOlBb7Ha5k1nE6LSjC8XWFLW9+PjAJkRA9YtwXc4ja4J
	 X6jziQzZi2E/hkhnZ6hxfL+W2HtKozeRT10R2JkZX0GJqUkSDgQEBAzdGhpobZeBVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCLgIqtF;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3473606A327
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3473606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCLgIqtF
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d3a4c9fe6so209301b3a.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 06:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257228; x=1797862028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=JCLgIqtFd6IiGl5L4COJXisbhxrwXmERMJbj5T7+mt8KrbWPtgHjlZF9lAk6Fm6nYF
         Ql2iNE8TUXzLeP9KzV0/3m49D2G0bLFCXj/G+DcETexaFdf2ykby2yrcpON4RZ6QJnN7
         75bpp2akIoeYIhv/2uuAt6JvjloYRLRWr3nyhXNV3m2ssNfrHLoqs0WMQ9iNrqe/faYS
         QmnFXWZd2jxfxL5gy8pIlkweUh/oowYcx0o+2X05csn+jdQCvYUNk70R7OY0yILGVbbK
         UXWfD+YODsx1HLQgfvVFpvGbrav1nIaLSl8++nwTuBd7dTYIUrN5y3XwAm9vQ1iesEIJ
         KXeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257228; x=1797862028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=IYLGCa76tOJoK62cqFiC2oGrS/9Bs1QS8an+JbOkjUs17pWcy8ze2xw5/DVVWp62TK
         EKWUp6o0Nczi5hYnW91My+0N1Rz4/VcWprttzwE3dIv5jt5XittmBANSLs4GNLhvlUte
         9DiLXA4wNqQiPWjB7loOUIo0p7D3yTOwV/ZzBMM1RY4zN2jVzsujXBWf8rPmSDM292Jl
         7iAInRauSrmJHrAUQwJWz96mDqcIdVKvoOI/YLrUglsMe9VxDkNM9PAmM4yamNn8+79C
         X0lY5xIb+SFbooDlJ5E9OofALdID1icopzEEitj4jpTkN89sM38h6yctZZ1n3XTQPEB1
         tStw==
X-Forwarded-Encrypted: i=1; AL+hErFgLwiVvkOgc4/788vrZOlqFrXOQP55aZfZVj0Ppw16uZY2NCym6FkpdPymHpgsF5r1PZgY/rMELqoEhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5b1+T/uueaTXtvPf5ftPL4b65RDT+BqtS/+LfsIkiCcgVAf9H
	zNEpSpg8aLMtCxmnc4SRe0m9DJgaz96qbPpJri89K7LX9lTFdjJ4Swyd
X-Gm-Gg: AZFdTZeUulwYUpW+1RUXEcZ03G2pnKGeQCQGNguDgn4idBMfS3GNOav7ttqOdHZOuWE
	qz4BcqMyhLGW3YFN3p8vx63EhTFkRcQS/Vk930rdN70rfx4XZvK61qVwuhoCj+l23kCuPDzd/R1
	bSVK6ojaFKqQXPFUTS2H0as3o9byH+6ZBcsiABnkUDqZIRxf03khCc5UA/28BX9LkySe1QgdpN4
	4L0yoi+awFv7fcZsfnvhsUYF/YBHlvmP3hK7KicBAXHeGM4Pi3uySsMhovHZK812oehyjinmz0B
	TwGVmJcXxqzE7eCXsEnIErJeVJOcPWyT1eLObyjiTX2gCzMc6zRyaZ2dyCHmMspjtvI5zIDxXFc
	FG5+zPSjVab3wNMMO5NANV9M7Sup+I8JL4wTPDrynZ0tX+InQgOM6pyXqus/vGBnMdnSV6AT59R
	H8s9J3b3Spw4s5Nht8GyZ1eG+7Eq0frInXIc2kYBhc6rFjJVB2BRL3bWhUdLCkq1YOudysBng9Y
	4XmrtyrxBPrfky+d+GZAdOLUz8wECDhh3kHaZf8j6ofi6ikRTsa1vL+y6fXG98QPo2JBpAASW/J
	Tk55uslxZFm4Fp2a5aK/boDk1OHLfuOadXpZRjlanT6Xxx5o58wQl+FXyufFc761Im/NM4L8f6O
	S+esrS8Ub/O3tuS8R+VpsLCRxgqBgT+AuckYHRN5gP0PU1MoKSktQwfZXbehWgXE=
X-Received: by 2002:a17:90b:1fcf:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b8dcdb783bmr9693666a91.2.1797257227792;
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
Received: from localhost.localdomain ([123.116.41.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ee3ebsm50387a91.10.2026.12.14.06.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
To: nzzhao.sigma@gmail.com
Cc: akpm@linux-foundation.org,
	axboe@kernel.dk,
	bala.seshasayee@linux.intel.com,
	baohua@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	hannes@cmpxchg.org,
	kanchana.p.sridhar@intel.com,
	kasong@tencent.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	minchan@kernel.org,
	nphamcs@gmail.com,
	ryan.roberts@arm.com,
	senozhatsky@chromium.org,
	shakeel.butt@linux.dev,
	surenb@google.com,
	terrelln@fb.com,
	usama.arif@linux.dev,
	wajdi.k.feghali@intel.com,
	yosry@kernel.org,
	zhangbo56@xiaomi.com,
	zhaonanzhe@xiaomi.com,
	zhengtangquan@oppo.com
Subject: Re: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Mon, 14 Dec 2026 22:06:56 +0800
Message-ID: <20261214140656.40383-1-caojunze424@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com> <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 07:05:47PM +0800, Nanzhe Zhao wrote:
> diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
> index 824174815ddf..63f133fcb4b3 100644
> --- a/drivers/block/zram/backend_zstd.c
> +++ b/drivers/block/zram/backend_zstd.c
> @@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  		return -ENOMEM;
>  
>  	params->drv_data = zp;
> -	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
> +	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
>  
>  	zp->custom_mem.customAlloc = zstd_custom_alloc;
>  	zp->custom_mem.customFree = zstd_custom_free;
> @@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  	if (!params->dict || !params->dict_sz)
>  		return 0;
>  
> -	prm = zstd_get_cparams(params->level, PAGE_SIZE,
> +	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
>  			       params->dict_sz);
>  	zp->cdict = zstd_create_cdict_byreference(params->dict,
>  						  params->dict_sz,

Hi Nanzhe, Barry, and all,

This is a very interesting piece of work. Nanzhe mentioned it to me a
while ago and pointed out that the current bottleneck is L1D cache
misses, mainly because zstd's match tables at 16 KiB far exceed the
L1D cache capacity. Following this direction, I found that simply
tuning zstd's parameters yields a substantial speedup. Below are my
measurements on Pixel 6 (4-app anonymous memory corpus, 795.29 MiB):

Metric       4K (13/12)      16K (15/14)     16K tuned (13/12)
-----------  --------------  --------------  -----------------------------
Pageout      3.626s (1.00x)  3.039s (1.19x)  2.577s (1.41x, -15.2% vs 16K)
Comp. Ratio  3.967           4.444           4.438 (-0.13%)

With hashLog=13 and chainLog=12, the match tables take only 48 KiB.
Since most platforms where zram is widely deployed have 32-64 KiB
L1D caches, I think this could serve as a general optimization for
16 KiB multi-page compression.

I also noticed that if the kernel sets default level=1 for multi-page
zstd under the same parameter cap (shrinking the single hash table
from 128 KiB to 32 KiB), pageout time drops to 2.385s (1.52x speedup
over 4K), with compression ratio dropping by only 0.062 (4.444 -> 4.382).

Below is a minimal diff in backend_zstd.c capping hashLog/chainLog
and defaulting multi-page zstd to level=1 (while still respecting an
explicitly configured level via algorithm_params):

--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -10,6 +10,17 @@
 
 #include "backend_zstd.h"
 
+#define ZRAM_ZSTD_MAX_HASH_LOG	13
+#define ZRAM_ZSTD_MAX_CHAIN_LOG	12
+
+static void zstd_cap_cparams(zstd_compression_parameters *cparams)
+{
+	if (cparams->hashLog > ZRAM_ZSTD_MAX_HASH_LOG)
+		cparams->hashLog = ZRAM_ZSTD_MAX_HASH_LOG;
+	if (cparams->chainLog > ZRAM_ZSTD_MAX_CHAIN_LOG)
+		cparams->chainLog = ZRAM_ZSTD_MAX_CHAIN_LOG;
+}
+
 struct zstd_ctx {
 	void *ctx;
 	void *mem;
@@ -61,7 +72,8 @@ static int zstd_setup_params(struct zcomp_params *params)
 	struct zstd_params *zp;
 
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
-		params->level = zstd_default_clevel();
+		params->level = IS_ENABLED(CONFIG_ZRAM_MULTI_PAGES) ?
+				1 : zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
@@ -74,6 +86,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
+	zstd_cap_cparams(&zp->cprm.cParams);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -83,6 +96,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
+	zstd_cap_cparams(&prm);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,

Would you consider folding this into v7 (either the 13/12 cap alone,
or together with default level=1 for multi-page)?

Best regards,
Junze Cao
