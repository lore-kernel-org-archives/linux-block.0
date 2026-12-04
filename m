Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356611;
	b=l8yK6sfNfv6i4JVLYiUssauYcdKjnNOxCCRjNW4oLNuhSshKQtlaat/V+PAcUYuQALKn
	 8alIATVVyxqb0VLM7TotEPTPWR8UdqzfRMqezccve2WTOigJ1XW08aGXPgnAetijAVA9h
	 XY1sWO1hSFh4L7Iw65t7XDb1tJfSnQM2PKsp6iEm1dYai2LXUlKgmRyPU1RzQM8yrjj83
	 hyrRnvAwJV2P7ej0IhjzCX8vi+UJ+lKAVcYJ5zXSich00TD25h7GX90pSnIKsH3qD8V+I
	 W1XJzR9xfKOTiSUMKrhTXQYgTuU9rOk5HxjslyeOcgYn/8JzqWktF3QInz82uGtZasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
	b=Fpqu5madwhDvrToe/XrB75KS4Est053HVCB/8cyWFZHOVr9QLgZQJb7fpQscXefSOKNh
	 Dc86sVXCjxnzXkZdLexbEq9CzZI6qAnaYpz3pgqHtgfdjl/vSCeSgHdDQuFTAor7czrFx
	 eFEOKJc+aMethnNxQtSAhHowHMoMpl/f0lHMk4tAGFW9yw/Lr9/kBvXErPvhIsxU3eaq5
	 IMgpOsHYDqYa4EQeiV7MEKQdVrdBsiTz4W5dvoNZYLM1bFOz1CMOf1hwoi4pBZ1N9NyRQ
	 wbNtCEzXm/aJAHuyxB6Y2S50FaePdOZtFaPG4k66YZowkr64eiMy6yeq7TTIEYzqnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTF7ZkjJ;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670EA606A32C
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 03:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTF7ZkjJ
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso873646a12.1
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356610; x=1796961410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=MTF7ZkjJqSItjAqvqqM8FQ5yfCTjYlWFQGq2M6TvGKbEAJaVE0knGjqY9VzXl4Xo4p
         MZMPzRb/EWCJLTNGQFxpp4m5Xpp9GdU657sR/qy9b0dryXm4Fz6vkQyQvxzwJeGbIoQG
         ZhXsqOgvVUwDdBYzJ4z0mggoURrW1RdTyoeeOIHfDBe7sKqlF4JDMYGWqir0tZUqeu4n
         IikfmlU3z32XvseNaXRmKUsw6zMM9mFEqs7/H9mgktimI509OoX3DSymhj04iWC7oZ3G
         2DzGVElwFJkHHzLzvhm4kHLGgKf/rngZybNLN2tIngV0Jht/8PFMTROYN7cS2cUYDMdz
         qcPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356610; x=1796961410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=rQIIHa/PY/4eGQ7ubet5yVtdxiSv98KAnZrwwCpd3RlVXDn5dQwhlP1JbTI1XinIL0
         bDm+9GnRKyqT2MwXgH644sE6xHyqq3FNo2Mj1fJw9cQWGRkugZcTQ8Ef4MNWZvYKHGgV
         c6H7adna/ruhWxInAFP9H+khbjkpIGjhF1HL9BXqbWjpNPqCoysc7qrBNKYY4g/6QCQT
         rqETdVm1bUQ39bgP1bBT9dD0Kp8xn9MLCXVd0QdaxDHycXw/lws02wER/5RLNlRWsigc
         Q28rH/WicqYkYw+T7o9fkLwhMgZW1aod3ow859C4KVEqbAEHJvaehTGEHzP0fkSTrRcN
         3ncg==
X-Forwarded-Encrypted: i=1; AL+hErGhbsMyhv1CZzyH8xJnYm28G+yIWh5VTkFOwX8u094tTptsj6cW6GhVifV00zi2s/FKuGa2OL2MoUeYJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0WkInuB0h+7MQQTC/4xR5UOOFRclVHMAP/+sO1lnH0CK+oAcs
	M9SCYeHxEjOv5+VlfEbJb2JiorfVFr2kMvVVxq/UY7YQIYObwfd+3SGs
X-Gm-Gg: AZFdTZeCAuwuqUB4UTz6l+P2WvmKTE41qX8Uu3kyqYTorL6T3EdGq8pPgvla1aff5gz
	dFjanTLk3itvmqqmybiGXScu/vNoETMe2rWIcc1w4fnao1vLo4l92OFHxB/9cfN4Ueex9ENig2m
	JSc+CXsvgfkvHe0RnuriH9jc5iFWVVqYz+c3MS+fQ6c8rPNd8uX/6e7M65sCBsG+8FIc1CAs/Sn
	VHMWxQRUBGdBpgzSDBV1bOL+dZqc5iXYWDSK/TSBPzbaLqxzDc0nqw3lkhd5/6QsE7O/tpivX1E
	zDTRVAKc8K7rTjkgHQrDjGvMcDBIT+voMqkYxIZx/jQaVp6WftGb9UfGG2ST9MZ3uepSXxXytXZ
	Fn4L8Ea1OrKb1Gq9ymthYU7fFgEfl9eWODKr/Gbaj9pUFC1/cKLUe/UzSFxvFfsv/ZWMAi8uJUo
	EATI5Cq1GcLZelGRh2sRN+EGRTeCEL1nd7cWRGlSQ+F4898VlZkrdfos/gGPwD9nGM7lRQ678+8
	RfVWcR+1bXDZqGJtGRV5GXYSZ6TXF4sAMXo9PPRKKwZGVFEh/thhsKoPBrTWhy9HReEpDvlvCFP
	a69kOv9JChxLRxrBlLQ4Ah3LsnI/VluNTdqj7phtHiqwUbXOtA==
X-Received: by 2002:a05:6a21:3293:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4156232223cmr575690637.33.1796356610513;
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm499481a12.2.2026.12.03.19.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Barry Song <baohua@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Fri,  4 Dec 2026 11:56:39 +0800
Message-ID: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123054746.2579253-3-senozhatsky@chromium.org>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
[..]
> +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> +			  s64 amount)
> +{
> +	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> +
> +	local64_add(amount, &stats->stat[item]);
> +	put_cpu_ptr(zram->pcpu_stats);
> +}

On x86 local64_add() is an add without the LOCK prefix, but on arm64,
which has no asm/local.h, it is a full atomic64_add(), and this patch
makes munmap() slower there.

munmap() of 256MB of swapped out memory per process (ms), mm-new and
mm-new with the diff below:

                       mm-new   patched   speed-up
  RK3588 A76  1 proc    23.23     19.94     1.165x
  RK3588 A76  4 procs   40.00     37.86     1.057x
  RK3588 A55  1 proc    47.98     45.84     1.047x
  RK3588 A55  4 procs   95.97     94.73     1.013x
  i7-14700HX  1 proc    10.24     10.22     1.002x
  i7-14700HX  4 procs   30.26     29.89     1.012x

Could you fold something like this in?

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..ca4d38cadf77 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -127,7 +127,7 @@ static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		sum += READ_ONCE(stats->stat[item]);
 	}
 
 	return sum < 0 ? 0 : sum;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..fe6ab482b280 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -16,7 +16,6 @@
 #define _ZRAM_DRV_H_
 
 #include <asm/byteorder.h>
-#include <asm/local64.h>
 #include <linux/rwsem.h>
 #include <linux/zsmalloc.h>
 
@@ -110,7 +109,7 @@ enum zram_pcpu_stat {
 };
 
 struct zram_pcpu_stats {
-	local64_t stat[NR_ZRAM_PCPU_STATS];
+	s64 stat[NR_ZRAM_PCPU_STATS];
 };
 
 struct zram_stats {
