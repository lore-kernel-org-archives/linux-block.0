Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181429;
	b=TFdp3eHt6JDk3F1k3z4tk3lms0F6/iSjsI2YHXYOWfMFMbI1Rj7Bq+0nkwEaWgsGX8Fi
	 wD9qfAmVK0cK66HJ8CoEjEi2CZyI44QhcVs5Puq+9eTCWNzfP5/4IkrRjgxu4BsVMSQeN
	 JMcAd0sccjwrgKzUXLueHnVf7kiJypR32PRVHHrkExJx5qiOnERdOx461Hf5f35svCvu4
	 ovnPeOOZFL05IW73nCd9RXSFsaHEpIxToKOtO7BARK3zx8VWxWDtWvmFBiHgG4jnx38XK
	 cFM13wCw8OmRGFqsMEYk+7y07VFMByqrVLyoM1EasMOmK5foYGyq4WiFot5SPMSDtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
	b=E1q4W1+Y8lV+cif0KvrrBllLEgEGV3UFHN8KrSyARcpYkP6WLM2JaHluKaq4alWfn+nw
	 kDTPJYgmCykA0ipK0ZZDyGRP1IGNVqn7+mdD8B+QPy7ty0wFQD9iv9VqpbxMD+1AZtRxF
	 w8vRQh9edM3o0zaZAPuWEtPBqy2fn7XU/oc6/QJz5UrOFRFn4Ux8v7X45CaMuXr9DPznm
	 cmDQ2bGukyyfQNCZxwqqQsVZvPID3s2PPtq7o5NvHHbB9wLocnLzskRYQAf4aQRQGMthL
	 rXLAJ1zJ+2TbB9ZZ2/hEwmHwckK8bmgUpfY+Kn4stcGG659/ZQ/PTCl/6v5ou7VniBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuK5nlne;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF8B606A334
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF8B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuK5nlne
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9577016f8f.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181428; x=1796786228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
        b=HuK5nlneByxB2l9f5xzhgqVzv0cEBPqNLzfqWzZYiGXxcm9uoLIZG3oreUeaTd+rcF
         fFp5zr00EpMgNlEYzfaIYxjRuXw64vqDdBhP60mX8bZAJcOeNMfLfsEq5QDrbEeLLkFD
         FYUOu2kZnBj+HS6/hKcIuU7uCKlQiSYTtkTx3cNyrh9Z5m8UD4+zd8P/rw23h4KWQH8t
         7ZPPvaalyEV7ninsRye6YQd9D56Q5bF951Tviq/jzSzqLRj/qdEiTsdM74PsqkOS2H67
         ABQ3lN750YSWpgiRS4M7KPXtK3YzHZBrp6Va5UA7lVUJj06VnBddpCsJRAD51l3vf21n
         I3vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181428; x=1796786228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YwXq6mtpJvotgGpM+/OQ9ExIBMt2W6U07JsWhIyBIkc=;
        b=SVXdT6ZUW6fU9AG79+XzpRgW8RV9+VeIiCqrQLhabSlCLKxfqvmxeVOZjRFRMssa8m
         uWv8j7PRGn4nNJto0X8UchJ4GubcGHiSK1GrCZbqw324bLYiOTZRgm3ys2j8+9JxMLto
         L1LeQskQnI+fTwnx/xGRGPbeibzBMYgkPsMUH7NOaBfDY4vCkDP/E1lz51CQE4tcKWlf
         r5JPHyv6P0Mdggdcez3RLU76Ay7R1pUm0RemqunYNCblYUkB0z5bSbzEeUo+bhKT7OZ/
         EVJ1AZcNauBzRBO1VyYrBAGOupjkdIM0Kuq7/GSOM8HKSgGBbTTNQf9aqKwVw4p5G0hb
         ux5g==
X-Forwarded-Encrypted: i=1; AL+hErFoelLfTQbdCE8IuO1/DehkfSNSRQ8A4eZ0b9jmfSecKu/FwrikqeRVEG9s7K61ayKj3BDHYJAn5NJdng==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XDDA4r+6X8JcDk5x9xVLJ8CmJRlZjJ5aOuZZAMH+qSCSNgtnz
	lk55QPqm2zRSAsjErOQZJJSgQYj6aBJrqZnQ0lPtYNKou3c3fetPjpWt
X-Gm-Gg: AZFdTZcD0wPWQB6MRyuBUDr2ivOqwG5oonmEOOJL4j/ggIdU06Vu7nVPdpaKuINYPGE
	41IjMk4Wg9K9wzYji+UMbvdOOR7KfBN0XU3aGLY2nD9QTAN5pctThj7mQ1kzMBwXST92O3w10FE
	VzYanSvxBxN5t8wSrope0g1EOENSIYJ5+hZ7/igHJAhxpU/XSxkzwabi5Rf5lUKMSNRYBE1naiG
	yudtbxn/6oVhqCnFAP/JjT/AMmD3bxQx8RKkU4j4KUO9OQdxcUFuIi1KIYD8N1SmL5+sxBFj08x
	8iTDTrMWt3RQpADP0n+y96p4RiOJjPU7U9tBzwSuKunh52rmlgJBQ9wMPVbLq3tE5HyIrRX0Es5
	ZSaGz4yrZvKZtWmhhcr+8sNZF/yKyX9IpgUWzPmJhnsBE4tMcxJ0WH9gXUJalMJsJFVC7iEa7lP
	NnXd43Xv9ExoaIp+Pa4oejR3J2xnwzEIF0ny83odkOmZPZ08yfo+dYJk6/bNxAoslaCJfu/6KaC
	5RKeehE6cyJZXbJGXzNf+MheG6J7c/iH8b6XmP/6Ni67LaiHgPwtAOG/6s8LHl993zQ41dhnD1a
	UK/m99hJkKtbxaL2jPxzikY1LdMltChUghzKFImQoXVYyvZjCN0df1Zy70w=
X-Received: by 2002:a05:6000:298e:20b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4abb4c7ab74mr54036957f8f.47.1796181427624;
        Tue, 01 Dec 2026 19:17:07 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:06 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 05/13] zram: Remove PAGE_SIZE use in preprocessor conditionals
Date: Wed,  2 Dec 2026 03:16:26 +0000
Message-ID: <20261202031647.1690622-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE and PAGE_SHIFT are
not compile-time constants, so they cannot be used in #if or to size
arrays.

Turn the "#if PAGE_SIZE != 4096" is_partial_io() and the
ZRAM_PARTIAL_IO define into ordinary C conditions on PAGE_SIZE, and set
max_write_zeroes_sectors with a conditional expression instead of
#if. Size the pp_buckets array with a new NUM_PP_BUCKETS_MAX based on
PAGE_SIZE_MAX, and base ZRAM_FLAG_SHIFT on PAGE_SHIFT_MAX so that the
flag bits do not overlap the size bits for any page size.

The compiler still folds the conditions when the page size is fixed, so
there is no functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/zram/zram_drv.c | 20 ++++++--------------
 drivers/block/zram/zram_drv.h |  2 +-
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..11a2341a0764 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -209,18 +209,10 @@ static bool zram_can_store_page(struct zram *zram)
 	return !zram->limit_pages || alloced_pages <= zram->limit_pages;
 }
 
-#if PAGE_SIZE != 4096
 static inline bool is_partial_io(struct bio_vec *bvec)
 {
-	return bvec->bv_len != PAGE_SIZE;
+	return PAGE_SIZE != 4096 && bvec->bv_len != PAGE_SIZE;
 }
-#define ZRAM_PARTIAL_IO		1
-#else
-static inline bool is_partial_io(struct bio_vec *bvec)
-{
-	return false;
-}
-#endif
 
 #if defined CONFIG_ZRAM_WRITEBACK || defined CONFIG_ZRAM_MULTI_COMP
 struct zram_pp_slot {
@@ -234,9 +226,10 @@ struct zram_pp_slot {
  */
 #define PP_BUCKET_SIZE_RANGE	64
 #define NUM_PP_BUCKETS		((PAGE_SIZE / PP_BUCKET_SIZE_RANGE) + 1)
+#define NUM_PP_BUCKETS_MAX	((PAGE_SIZE_MAX / PP_BUCKET_SIZE_RANGE) + 1)
 
 struct zram_pp_ctl {
-	struct list_head	pp_buckets[NUM_PP_BUCKETS];
+	struct list_head	pp_buckets[NUM_PP_BUCKETS_MAX];
 };
 
 static struct zram_pp_ctl *init_pp_ctl(void)
@@ -1519,7 +1512,7 @@ static int read_from_bdev(struct zram *zram, struct page *page,
 {
 	atomic64_inc(&zram->stats.bd_reads);
 	if (!parent) {
-		if (WARN_ON_ONCE(!IS_ENABLED(ZRAM_PARTIAL_IO)))
+		if (WARN_ON_ONCE(PAGE_SIZE == 4096))
 			return -EIO;
 		return read_from_bdev_sync(zram, page, index, blk_idx);
 	}
@@ -3078,9 +3071,8 @@ static int zram_add(void)
 		 * aligned to physical block size.  So we can't ensure that all
 		 * discarded logical blocks are zeroed.
 		 */
-#if ZRAM_LOGICAL_BLOCK_SIZE == PAGE_SIZE
-		.max_write_zeroes_sectors	= UINT_MAX,
-#endif
+		.max_write_zeroes_sectors	=
+			ZRAM_LOGICAL_BLOCK_SIZE == PAGE_SIZE ? UINT_MAX : 0,
 		.features			= BLK_FEAT_STABLE_WRITES |
 						  BLK_FEAT_SYNCHRONOUS,
 	};
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 7a55d751417e..b92d81fafd3f 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -37,7 +37,7 @@
  *
  * We use BUILD_BUG_ON() to make sure that zram pageflags don't overflow.
  */
-#define ZRAM_FLAG_SHIFT (PAGE_SHIFT + 1)
+#define ZRAM_FLAG_SHIFT (PAGE_SHIFT_MAX + 1)
 
 /* Only 2 bits are allowed for comp priority index */
 #define ZRAM_COMP_PRIORITY_MASK	0x3
