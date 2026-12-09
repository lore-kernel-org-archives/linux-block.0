Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798790;
	b=H7mdf6lrLxSCLdAeyzrtuuN0o2Ex0CQaabsO3L8eUmplFlJbP09lACBYPJu//n4cqIjZ
	 fxy+jVy8biP1k/YuUE7peYifhYLz7j8hF6ik2n2OSXdq9aWx3MRC5akRyqB4OOeahB9ZM
	 R8+w222yHqw2kakguv8OQxgy0ESy7mteOcYFagllx9Mkz3oM41PNeKZAz/DGjmpD/olU0
	 6qzOqiu5vtTYUKIFLd0+vzMGtsS63lU52GngNaRCzBSz46RQAwx20/n762s+EQio7tkZn
	 K/xJRfqYDpTPHcEWKgUTlp/5MKh3Ps9WB3nWbyoSZ5IKTh4d69Jo+T5MM24MhHYoB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
	b=a2PzmMjLyeCP0EJjF/NB8O2yfOuYtQ5dU92w8AWrtG+c1ivy7EBIe7a8CxDvob2zn2cR
	 BCq3K0Fg/BzNZGeUEyTr6/BlvXhCpvu2PjXJVAL9ePYo7QYXjG9H+y0qCnVab1H6Ig7Ur
	 Qno8E9j7Tpz/fcSfjpseDC/850416HiiD5cQkLs6eFoL2rc5SMOr6UJvsJZxsQecpM0Vc
	 WQo7vaFGN3zD1pzd1nfwLM0jX1wuKFJwVkOFYp5/iPBZ+mBMO43JhhHHckh+jfDPtHyzM
	 OypGqa4AjjIeWPQNakcNazHCpj7t0l8mkSq4egW80RqxJpMVSi3zvZYOL9IBid85aeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BkFYfIo4;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31169606A334
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31169606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BkFYfIo4
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0414c1062so4218295ad.2
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798789; x=1797403589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
        b=BkFYfIo4afGmNf90cq3map7c1xy0t24ookeOYbXejtmEf7m7HO6tmiFsvH4nHlNnJe
         5Gy/TGOXSbuQNRL1uU8enu8sYuC0aG7KSQqCtjjFbutkzS7RgNhgEe8GqJ8rhHJbTMiG
         cc6UcWPIvkPu+0jHQCGqMWKFFMwrkmfel//t8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798789; x=1797403589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
        b=KM1Rcu9pMTAW0xO4xnT5+YOWGY05mlgwWW7UEp34A259eN04zyQfmluok0SLQtztTt
         YPFD8pzdxNE7dRdH6WJrQXhIHCGqtQWgdiffMi9+NkyaaOnHHjoybq0e64D35pyh6FRC
         27j1+QG2wltp66qXTGM/RZO63ORhcB5ptr2ls+LNPGMKqJSvThKVb94ZFTtHDqWXD+Lb
         9+j2tLF/2ELjcy7wUccWl5AI4KgakXY8XBTDYfb54hnMU1Sle6Uzh+vc3NJ/NzaTdREy
         AUtTNjivxdF1UlkIVViKugk2E6sv9O6WZyKPM6P+cEdAO6WCGzsprjVv2euNkd/cNjMc
         6sQg==
X-Forwarded-Encrypted: i=1; AL+hErH/SDnPdNvYbjNNQxY7xEzGssPItvCQob2X0D6rH5Jy+hvp2hXjJgzY7TPfaDJYypU2BAjGCdybxNhLxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AEK58l/Vsxxwmi4qCk6A5B2Dvtp3+ZtlAInDyYyUN4+s/H9EO
	edeNVITmZ0JszCAF/unxKw/YmDjlS6HI7sl6yqsLBM/a9XliHuixA+NoUXtnn+4mGw==
X-Gm-Gg: AZFdTZdI7Vnke+xukKXYTuIu0Q5qYYZgFA+2zEewU6bb+R8lTFA2wZiXsxhg2QWVjLT
	S4/RbpfEtgxlSLGwBYrS9dWA/rVM7q+jIq7AzAZVplJUBkfKCodP9DGYvX42t6Xgcx2cyb6+MA1
	dFBF2QghdsZgD/Sie+AmfmbMpXc3L+ZL99gdAIBCdH0XvHwi8r+4SSMEDuA9uzcse8EXAgFsO7i
	lOF9eGAN/MuZ5O4+itMlbf6aN+dGOOJi0EXL0UAmjTuORD8LMbTRUXe6Bfd+HhF6ZYYTAh4eWK3
	0zff0UpLnI6yOKP9RGw5rxMwWEDyXseA/s3NhGc6Y9AuWyT53Izw7K+BoGUXzsCd5prz4SEjHzs
	nIr/p5VX8IyA5x+y7p2dp3AWbU/QnydInlQGgujqTmRw/rUXDgpafe7M7Tz1mwRrwV+3NHuDqdw
	L5atgknErZASzcMQoNjyTa6KdgyD+klgTu7EYTbV3r2N+r10H7rDDQcZQJWffniIKqN53H+uOby
	c46Z3/nqMZq9c/1rDHgIqjgUyBgXT/kLZhR/Q95wqRZfQvm1+3cvtyzq6Zhl4zidAnAIdO/569p
	glEp3r55R7LBsp7qdRPR6os7s0W5yV+hL0tL/A7I/FBuQQ3Nw2dRpBnQKdmqFVMvNY7gOBMQFkv
	ksoxnfNmhzHSEbUf9
X-Received: by 2002:a17:903:4687:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f42c3f6ebbmr17629855ad.25.1796798789270;
        Tue, 08 Dec 2026 22:46:29 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:27 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Wed,  9 Dec 2026 15:45:42 +0900
Message-ID: <20261209064551.1637354-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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

With a fixed 5s delay, long stretches of below-threshold frees or
contended compactions that free no pages still wake up the compaction
worker every 5s.

Follow mm/compaction.c's defer-shift pattern: exponentially back off
(5s -> 10s -> 20s -> 40s -> 80s) when fragmentation is below threshold
or zs_compact() frees nothing (including when another compaction is
already running), resetting back to 5s once compaction makes progress,
the pool empties, or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e9ab8438835f..91d54bd08573 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4U
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -276,6 +277,7 @@ struct zs_pool {
 	struct work_struct free_work;
 #endif
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
@@ -2156,6 +2158,8 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
+	unsigned int next_shift = min(shift + 1, ZS_COMPACT_MAX_DEFER_SHIFT);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
@@ -2163,19 +2167,39 @@ static void async_compact_pool(struct work_struct *work)
 		return;
 
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
-		return;
+	if (!total_pages) {
+		next_shift = 0;
+		goto out;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto out;
+
+	if (zs_compact(pool))
+		next_shift = 0;
+
+out:
+	/*
+	 * Backoff shift is unchanged (stayed at 0 or already at max);
+	 * leave any concurrently armed timer as-is.
+	 */
+	if (next_shift == shift)
 		return;
 
-	zs_compact(pool);
+	WRITE_ONCE(pool->compact_defer_shift, next_shift);
+	/* Re-arm work queued by concurrent zs_free() with new delay */
+	if (READ_ONCE(pool->compact_threshold) &&
+	    cancel_delayed_work(&pool->compact_work))
+		queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+				   ZS_COMPACT_DELAY << next_shift);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2207,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2200,7 +2224,7 @@ static void init_deferred_compact(struct zs_pool *pool)
  *
  * Deferred compaction runs when reclaimable pages reach @threshold percent
  * of the pool's allocated pages. Setting @threshold to 0 disables deferred
- * compaction. Any pending compaction work is cancelled.
+ * compaction. Any pending compaction work is cancelled and backoff is reset.
  *
  * Context: Process context. May sleep.
  */
@@ -2210,7 +2234,9 @@ void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
-	cancel_delayed_work_sync(&pool->compact_work);
+	disable_delayed_work_sync(&pool->compact_work);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
+	enable_delayed_work(&pool->compact_work);
 }
 EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
-- 
2.56.1.987.g2ec0ab4260-goog

