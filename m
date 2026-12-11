Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973680;
	b=Vs8u3HpsS3bxltsCfKwffdHCapIgIj/FRQrqq2lIKP+AW4abn0GWQtK/m/JrLqWcL5jp
	 EO0CxRYPeI7B+vjZJsQUQwHcVlUqTnIKCSEB2OH/XvQ4ssYM28rlWfJgfFjFX6xNSQla+
	 7hypgCr8GJ2RAaO+JhdA6AAfiwtD5Tf/klRmmFyC+yxKi0ekgPyEJ+e/jO9IeZlNBx+YM
	 i6rb0xySTtclTionBMJCLvXYyjDMZMJv2KTEvAu12YhuCQBZMyD0Zt5q/ACeQjNV9PK6E
	 wp02I0VjXLlVgbD7d1fO0pj/m2EMCjxf5bQikFZNmuu/oltoRpNQj2J7oFcfQ9is6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
	b=G2g65oQPOSCwW8Jegrw6ORc+2B0QbKvrCz76ZRQvBt7ReP9HVxz1A3P8QBp10Bgtw4zs
	 M14wFyRUVDhV6jD80YPhx5Z/y+XYzcQCDJHE5jn+gRG8CwzdqUDsainGf2zSDvEM+kj4M
	 BFR0HbWeVBRFf9pUjIFLPheHZaMol3l5EjMa5i4+zfl32GjU5d8LfgLC9CCKzDRVN+gDw
	 Vll13By66AFqehXj94DjogpQV/xctfWIhlSzRVTsYohaYSgIT76aSBF0EuHrCOXNtSLZn
	 EKSYyVTiXD4xzgPaFdLOPCU9+LfkpAYw9pab58RuLZrRQMfaIx11fnlVlsoDiZo7tng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfEpQSrx;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77ED606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfEpQSrx
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so283465b3a.3
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 23:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973679; x=1797578479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=NfEpQSrxF3Po49BvLA9T4gaun34UtNlOzWVUZsKYz5n0MrNO4gtOQDMpklq4ASffxP
         ju/+FxLwA7Z6GePMc+Bm2h7PHXWuH9QBfZ8xtZa6huVs7izxHa7Tes9FCQFztnLIPPHy
         izmCUOMEphz8e1ASzHaQGF8PDBzlNKjMFoEBWHG1ktgkrGhQU5tvZDPfMkcxqqBczFwg
         lYh71AUjfbUaMjiiit2Cj4dRrAfqhoZgIjwy49Wt5NbWotSLMwaCYGhloXNI+osEzUYc
         TdyZXoxL4MrZ0NqMwzzKVGCfU10PBks7gXEPGUPdpV6btCv4XoEuO4e0p+gqQIOJh4h8
         B1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973679; x=1797578479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=pt5OBwSOuMHjs0BKui/SpE01gPUiTSYetBiVoP2IHh5k6T7ymLOWdS+dsiRsUoawlP
         MV2Ltopj1UUezPHAmk61/uYu9DdZQ0dWsvCaydNxLFLaO35kYPVayxinGuW6r8EmmzDH
         iRaf7J+gc9SIxxN5ZnUgnevd7RPLlFIn80OBG7FMZZW3c2sTdmxoEzKSSBDaZ7y4d5Ay
         Vk+et7YSWB+q8Ic/Qv4N2vJYsHo/pDu+jUOgdfWAgkAh3gBouhKZ9xKIuGGA77iEbmL8
         hr/JEZHWg1PkicZV+wOGo3U8rKdCmOrNRy6z/+JAy/U8CO/UTpBFDAuIgByoO7aTQQcg
         lt8A==
X-Forwarded-Encrypted: i=1; AL+hErHAE4TdU50o6mIgvj07XVFx7DxW/rPvql3uim8+tt48Rilxb9zRKUPupWfaZ8OigE4SjSIPEWMymKaigQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBKSrokmbc8Zps1wAPuzgTI6nJ55XCwIA1Ut3YZJcaKVg7EaEo
	qDOBYwmB4ds49HifTecWsouitKWkcGyYyQH5zUMverdZ0I3iUQhaUday
X-Gm-Gg: AZFdTZdLd27Ek7FtK7Ml4XlVEhgbhtfJCG54EPBjjVNQgr77sIeiZw8qZNUosHxKYPe
	T+diTwB6ys1N+YVUDCFWvO/c1j3nZsJ1FYg/xeCT/fEqAu7nxn3k0xBa0FYaOFGAhoWoXkomQOw
	M13c76DLryPNCQpM79AGUTcrdHxBLagX8PX6F1i8ChUUHQNO8dMhGdLeZtrKdpDb9VdUee5DL/O
	EDW56s8aOjNcCioWhfB8DrTJo1T8Ql4CwRWbeUjwBt3KbzM8MtuNMX8Q9YlQ2z5AVOsIb/oBwAh
	/D5bQzfvr5Mvue733WJtwjGHMFIQJYjdRh58qOOo1rXVXxgjvXUbPzAmcyGW6HtXGS+4rZuPEsJ
	mJr+WhsI+jHVUwNeuTVzncy62SGzpq2oF8MMTjf9QvsMVlRYQY04HX4d/IIbvPTwig1jpjgxIav
	vzzkO2NFUtwQlR6rMgsdATx6QE8CZpD3f57EVH4IrA4b9yAyqDV9IjrmQs9nzz6KLY77Uhc2/aj
	sWdpX3AFekx0ZDAfnrbI5m2UyJXqYOWjYYG28kTm8UEosUpLy8N7u8k/E0rvGUPkObJyf9Lyiez
	nyfHHjPseKe0Ngb0dViiikEoZGHVtMVX+ZY/WRlGHD2JkB61vQ==
X-Received: by 2002:a05:6a00:3c94:b0:8e1:ee85:22ed with SMTP id d2e1a72fcca58-8e7c809cb45mr1888680b3a.36.1796973679090;
        Thu, 10 Dec 2026 23:21:19 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:18 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
Date: Fri, 11 Dec 2026 15:20:45 +0800
Message-ID: <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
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

Currently, __slot_free() updates the zram statistics for every slot
it frees.  When a range of slots is freed together, the same counters
are updated over and over again.

This patch lets __slot_free() accumulate the statistics in a struct
slot_free_acct, and callers commit them with slot_free_acct_commit()
after the whole range is freed.  The statistics are then updated only
once per range rather than once per slot.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 78 ++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3413ed45fcc4..184eae3486d2 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -182,6 +182,15 @@ static void set_slot_size(struct zram *zram, unsigned long index, size_t size)
 	zram->table[index].attr.flags = (flags << ZRAM_FLAG_SHIFT) | size;
 }
 
+/* Clear the size, every flag and ac_time; only the lock bit is kept. */
+static void clear_slot_attr(struct zram *zram, unsigned long index)
+{
+	zram->table[index].__lock &= BIT(ZRAM_ENTRY_LOCK_BIT);
+#if defined(CONFIG_ZRAM_TRACK_ENTRY_ACTIME) && BITS_PER_LONG == 32
+	zram->table[index].attr.ac_time = 0;
+#endif
+}
+
 static inline bool slot_allocated(struct zram *zram, unsigned long index)
 {
 	return get_slot_size(zram, index) ||
@@ -2088,32 +2097,45 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static __always_inline struct zs_handle *
-__slot_free(struct zram *zram, unsigned long index)
+/* Statistics changes owed by slots cleared with __slot_free(). */
+struct slot_free_acct {
+	u64 bytes;		/* compr_data_size */
+	unsigned int pages;	/* pages_stored */
+	unsigned int same;	/* same_pages */
+	unsigned int huge;	/* huge_pages */
+};
+
+static __always_inline void
+slot_free_acct_commit(struct zram *zram, const struct slot_free_acct *acct)
 {
-	struct zs_handle *handle;
+	if (acct->bytes)
+		zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE, acct->bytes);
+	if (acct->pages)
+		zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, acct->pages);
+	if (acct->same)
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, acct->same);
+	if (acct->huge)
+		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, acct->huge);
+}
 
-#ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-	zram->table[index].attr.ac_time = 0;
-#endif
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index, struct slot_free_acct *acct)
+{
+	struct zs_handle *handle = &zram->table[index].handle;
+	u32 flags = zram->table[index].attr.flags;
 
-	clear_slot_flag(zram, index, ZRAM_IDLE);
-	clear_slot_flag(zram, index, ZRAM_INCOMPRESSIBLE);
-	clear_slot_flag(zram, index, ZRAM_PP_SLOT);
-	set_slot_comp_priority(zram, index, 0);
+	clear_slot_attr(zram, index);
 
-	if (test_slot_flag(zram, index, ZRAM_HUGE)) {
+	if (flags & BIT(ZRAM_HUGE)) {
 		/*
 		 * Writeback completion decrements ->huge_pages but keeps
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
-		if (!test_slot_flag(zram, index, ZRAM_WB))
-			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
-		clear_slot_flag(zram, index, ZRAM_HUGE);
+		if (!(flags & BIT(ZRAM_WB)))
+			acct->huge++;
 	}
 
-	if (test_slot_flag(zram, index, ZRAM_WB)) {
-		clear_slot_flag(zram, index, ZRAM_WB);
+	if (flags & BIT(ZRAM_WB)) {
 		zram_release_bdev_block(zram, zram->table[index].blk_idx);
 		goto out;
 	}
@@ -2122,34 +2144,32 @@ __slot_free(struct zram *zram, unsigned long index)
 	 * No memory is allocated for same element filled pages.
 	 * Simply clear same page flag.
 	 */
-	if (test_slot_flag(zram, index, ZRAM_SAME)) {
-		clear_slot_flag(zram, index, ZRAM_SAME);
-		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
+	if (flags & BIT(ZRAM_SAME)) {
+		acct->same++;
 		goto out;
 	}
 
-	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
 		return NULL;
 
-	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
-		      get_slot_size(zram, index));
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
-	set_slot_size(zram, index, 0);
+	acct->bytes += flags & (BIT(ZRAM_FLAG_SHIFT) - 1);
+	acct->pages++;
 	return handle;
 out:
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
-	set_slot_size(zram, index, 0);
+	acct->pages++;
 	return NULL;
 }
 
 static void slot_free(struct zram *zram, unsigned long index)
 {
-	struct zs_handle *handle = __slot_free(zram, index);
+	struct slot_free_acct acct = {};
+	struct zs_handle *handle;
 
+	handle = __slot_free(zram, index, &acct);
 	if (handle)
 		zs_free(zram->mem_pool, handle);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 					  unsigned long offset, unsigned int nr)
 {
 	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	struct slot_free_acct acct = {};
 	unsigned int i, n = 0;
 
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
@@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 			continue;
 		}
 
-		handle = __slot_free(zram, index);
+		handle = __slot_free(zram, index, &acct);
 		slot_unlock(zram, index);
 		if (!handle)
 			continue;
@@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 		zs_free(zram->mem_pool, handles[0]);
 	else if (n)
 		zs_free_batch(zram->mem_pool, handles, n);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static void zram_slot_free_notify(struct block_device *bdev,
-- 
2.55.0

